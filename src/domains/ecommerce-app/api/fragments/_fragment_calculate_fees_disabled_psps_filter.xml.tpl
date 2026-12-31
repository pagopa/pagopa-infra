<fragment>
    <!-- Remove bundles of disabled PSPs (comma separated idPsp list) from calculate fees response -->
    <choose>
        <when condition="@(context.Response.StatusCode == 200 && !String.IsNullOrEmpty("${join(",", disabled_psp_ids)}"))">
            <set-variable name="feesResponseBody" value="@(context.Response.Body.As<JObject>(preserveContent: true))" />
            <set-variable name="originalBundlesCount" value="@{
                JArray bundles = ((JObject)context.Variables["feesResponseBody"])["bundles"] as JArray;
                return bundles == null ? 0 : bundles.Count;
            }" />
            <set-variable name="filteredBundles" value="@{
                string[] disabledPspIds = "${join(",", disabled_psp_ids)}".Split(',');
                JArray bundles = ((JObject)context.Variables["feesResponseBody"])["bundles"] as JArray;
                JArray filtered = new JArray();
                if (bundles != null) {
                    foreach (JToken bundle in bundles) {
                        if (Array.IndexOf(disabledPspIds, (string)bundle["idPsp"]) < 0) {
                            filtered.Add(bundle);
                        }
                    }
                }
                return filtered;
            }" />
            <choose>
                <when condition="@((int)context.Variables["originalBundlesCount"] > 0 && ((JArray)context.Variables["filteredBundles"]).Count == 0)">
                    <set-status code="404" reason="Not Found" />
                    <set-header name="Content-Type" exists-action="override">
                        <value>application/json</value>
                    </set-header>
                    <set-body>{"title": "Not Found", "status": 404, "detail": "No bundle found"}</set-body>
                </when>
                <when condition="@((int)context.Variables["originalBundlesCount"] != ((JArray)context.Variables["filteredBundles"]).Count)">
                    <set-body>@{
                        JObject body = (JObject)context.Variables["feesResponseBody"];
                        body["bundles"] = (JArray)context.Variables["filteredBundles"];
                        return body.ToString();
                    }</set-body>
                </when>
            </choose>
        </when>
    </choose>
</fragment>
