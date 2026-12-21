"""Exercise the embedded JavaScript with a minimal document stub in Node 20+."""

import shutil
import subprocess
import unittest

import discovery_explorer as explorer


class Offline(unittest.TestCase):
    def test_checked_in(self):
        self.assertEqual(
            explorer.build(), (explorer.BASE / "explorer.html").read_text()
        )

    @unittest.skipUnless(shutil.which("node"), "requires Node")
    def test_filters(self):
        script = explorer.build().split("<script>")[1].split("</script>")[0]
        before = """
const assert = require("node:assert/strict");
const elements = {};
const document={getElementById(id) {
 return elements[id] ||= {value:"", querySelector(){return {focus(){}}}};
}};
"""
        after = """
assert.equal(rows.length,2094);
assert.ok($("stats").innerHTML.includes("2,094"));
for(const [i,k] of keys.entries()){
 const hits=rows.filter(r=>win(r.a[i]));
 assert.equal(metric(subset("","","","",""),i)[0],hits.length);
 $("none").onclick();
 $("methods").onchange({target:{dataset:{method:k},checked:true}});
 const sole=subset("","","","","sole");
 assert.equal(sole.length,hits.length);
 assert.equal(metric(sole,i)[1],hits.length);
}
$("reset").onclick();
$("next").onclick();
assert.equal(focusId,rows[40].id);
$("cases").onclick({target:{dataset:{id:rows[41].id}}});
assert.ok($("detail").innerHTML.includes(rows[41].b));
$("mode").value="head";
$("mode").oninput();
assert.equal(rows.find(r=>r.id===focusId).mode,"head");
$("search").value="no such input";
$("search").oninput();
assert.equal(focusId,"");
$("reset").onclick();
$("search").value=rows[0].id;
$("search").oninput();
assert.equal(focusId,rows[0].id);
"""
        subprocess.run(["node"], input=before + script + after, text=True, check=True)
