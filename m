Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jRL79-000432-Rp
	for mharc-grub-devel@gnu.org; Wed, 22 Apr 2020 15:32:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:46544)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRL77-00041J-BW
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:32:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jRL74-0006lW-Bg
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:32:51 -0400
Received: from mailout03.mx.bawue.net ([193.7.176.64]:47320)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hun@n-dimensional.de>)
 id 1jRL73-0006gp-IS
 for grub-devel@gnu.org; Wed, 22 Apr 2020 15:32:50 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id D414B204E7;
 Wed, 22 Apr 2020 21:32:42 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>
Subject: [PATCH 1/3] docs: Add grub command documentation checks
Date: Wed, 22 Apr 2020 21:32:40 +0200
Message-Id: <20200422193241.319718-1-hun@n-dimensional.de>
X-Mailer: git-send-email 2.25.3
In-Reply-To: <20200422212913.67453657@infty.fritz.box>
References: <20200422212913.67453657@infty.fritz.box>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (8B47E652) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Received-SPF: pass client-ip=193.7.176.64; envelope-from=hun@n-dimensional.de;
 helo=mailout03.mx.bawue.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/22 15:29:18
X-ACL-Warn: Detected OS   = Linux 3.11 and newer [fuzzy]
X-Received-From: 193.7.176.64
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 22 Apr 2020 19:32:54 -0000

This adds the docs/check-commands.py script which checks whether
grub commands implemented in the git source tree are documented
in docs/grub.texi and vice versa.

During a standard "make" command, BUILT_SOURCES makes sure that
docs/undocumented-commands.texi will be created (if it does not
exist yet) or updated (if it differs from what the script would
generate) or be left alone otherwise.

If you run "make grub.info" in the docs/ subdirectory, the
BUILT_SOURCES trick to create or update undocumented-commands.texi
will not work (this is an Automake limitation). So if you want
to avoid the "all" make target, you need to explictly run
"make update-undoc" first.

The build time requirements are already required by other parts
of the grub buildsystem:

  * $(CMP)
    compare two files by content

  * $(PYTHON)
    check-commands.py has been written to run on Python 2 and 3
    (tested with Python 2.7 and Python 3.7)

The time docs/check-commands.py needs to read and basically grep
through docs/grub.texi and all *.c source files is quick enough
to not significantly slow down a "make" on the grub source tree.

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
---
 .gitignore             |   1 +
 Makefile.am            |   2 +-
 docs/Makefile.am       |  16 +++-
 docs/check-commands.py | 173 +++++++++++++++++++++++++++++++++++++++++
 docs/grub.texi         |   4 +
 5 files changed, 192 insertions(+), 4 deletions(-)
 create mode 100644 docs/check-commands.py

diff --git a/.gitignore b/.gitignore
index 149b3713a..bdedd4e89 100644
--- a/.gitignore
+++ b/.gitignore
@@ -35,6 +35,7 @@ DISTLIST
 docs/*.info
 /docs/*.info-*
 docs/stamp-vti
+/docs/undocumented-commands.texi
 docs/version.texi
 ehci_test
 example_grub_script_test
diff --git a/Makefile.am b/Makefile.am
index bf9c1ba64..264e3f659 100644
--- a/Makefile.am
+++ b/Makefile.am
@@ -412,7 +412,7 @@ endif
 .PHONY: bootcheck-linux-i386 bootcheck-linux-x86_64 \
        bootcheck-kfreebsd-i386 bootcheck-kfreebsd-x86_64 \
        bootcheck-knetbsd-i386 bootcheck-knetbsd-x86_64 \
-	bootcheck-linux-mips FORCE
+	bootcheck-linux-mips FORCE update-undoc
 
 # Randomly generated
 SUCCESSFUL_BOOT_STRING=3e49994fd5d82b7c9298d672d774080d
diff --git a/docs/Makefile.am b/docs/Makefile.am
index 93eb39627..8e8500226 100644
--- a/docs/Makefile.am
+++ b/docs/Makefile.am
@@ -2,8 +2,18 @@ AUTOMAKE_OPTIONS = subdir-objects
 
 # AM_MAKEINFOFLAGS = --no-split --no-validate
 info_TEXINFOS = grub.texi grub-dev.texi
-grub_TEXINFOS = fdl.texi
-
-EXTRA_DIST = font_char_metrics.png font_char_metrics.txt
+grub_TEXINFOS = fdl.texi undocumented-commands.texi
 
+EXTRA_DIST = check-commands.py font_char_metrics.png font_char_metrics.txt
 
+CLEANFILES = undocumented-commands.texi
+BUILT_SOURCES = update-undoc
+update-undoc:
+	$(PYTHON) check-commands.py > undocumented-commands.texi.tmp
+	@if test -f $(srcdir)/undocumented-commands.texi && $(CMP) undocumented-commands.texi.tmp $(srcdir)/undocumented-commands.texi; then \
+		echo "Not updating undocumented-commands.texi: is up to date"; \
+		rm -f undocumented-commands.texi.tmp; \
+	else \
+		echo "Updating undocumented-commands.texi"; \
+		mv -f undocumented-commands.texi.tmp $(srcdir)/undocumented-commands.texi; \
+	fi
diff --git a/docs/check-commands.py b/docs/check-commands.py
new file mode 100644
index 000000000..3c99bfbb2
--- /dev/null
+++ b/docs/check-commands.py
@@ -0,0 +1,173 @@
+#!/usr/bin/env python
+
+from __future__ import print_function
+
+import os
+import re
+
+import sys
+
+
+class CommandChecker:
+
+    def __init__(self):
+        srcdir, self.prog = os.path.split(__file__)
+        self.top_srcdir = os.path.dirname(os.path.abspath(srcdir))
+
+    def read_texi_text_commands(self, texi_filename):
+        texi_pathname = os.path.join(self.top_srcdir, 'docs', texi_filename)
+        r = re.compile(r'@command\{([a-zA-Z0-9_-]+)\}')
+        commands = set()
+        with open(texi_pathname) as texi:
+            for line in texi.readlines():
+                for m in r.finditer(line):
+                    commands.add(m[1])
+        return commands
+
+    def read_texi_command_menu(self, texi_filename):
+        texi_pathname = os.path.join(self.top_srcdir, 'docs', texi_filename)
+        r = re.compile(r'\* ([^:]+)::')
+        n = re.compile(r'^@node .+ commands$')
+        commands = set()
+        waiting_for_node = True
+        waiting_for_menu = False
+        collecting_commands = False
+        with open(texi_pathname) as texi:
+            for line in texi.readlines():
+                line = line.strip()
+                if line.startswith('@comment'):
+                    continue
+                if waiting_for_node:
+                    if n.match(line):
+                        # print("@comment", line)
+                        waiting_for_node = False
+                        waiting_for_menu = True
+                        continue
+                if waiting_for_menu:
+                    if line == '@menu':
+                        waiting_for_menu = False
+                        collecting_commands = True
+                        continue
+                if collecting_commands:
+                    if line == '@end menu':
+                        collecting_commands = False
+                        waiting_for_node = True
+                        continue
+                    m = r.match(line)
+                    # print("@comment  ", m[1])
+                    commands.add(m.group(1))
+        return commands
+
+    def read_src_commands(self):
+        top = os.path.join(self.top_srcdir, 'grub-core')
+        r = re.compile(r'grub_register_(command|command_p1|extcmd)\s*\("([a-z0-9A-Z_\[]+)",')
+        commands = set()
+        for dirpath, dirnames, filenames in os.walk(top):
+            for fn in filenames:
+                fp = os.path.join(dirpath, fn)
+                fpe = os.path.splitext(fp)[1]
+                if fpe == '.c':
+                    with open(fp) as cfile:
+                        for line in cfile.readlines():
+                            for m in r.finditer(line):
+                                commands.add(m.group(2))
+        return commands
+
+
+def write_undocumented_commands(commands):
+    print("""\
+@node Undocumented commands
+@section The list of undocumented commands
+""")
+
+    if not commands:
+        print("""
+There appear to be no undocumented commands at this time.
+""")
+        return
+
+    print("""\
+These commands are implemented in the grub software but still need to be
+documented and sorted into categories.
+""")
+
+    maxlen_str = sorted(list(commands), key=lambda cmd: len(cmd),
+                        reverse=True)[0]
+    fmt = '* %%-%ds %%s' % (2+len(maxlen_str))
+
+    print("@menu")
+    for cmd in sorted(list(commands)):
+        print(fmt % ("%s::" % cmd, "Undocumented command"))
+    print("@end menu")
+    print()
+
+    for cmd in sorted(list(commands)):
+        print("@node %s" % cmd)
+        print("@subsection %s" % cmd)
+        print()
+        print("The grub command @command{%s} has not been documented properly yet." % cmd)
+        print()
+
+
+def print_set(st):
+    for i, item in enumerate(sorted(list(st)), start=1):
+        print("@comment", "  %d." % i, item)
+
+
+def main():
+    cc = CommandChecker()
+    print("""\
+@comment Automatically generated by %(prog)s
+@comment Do not modify this generated file.
+@comment
+@comment If you want to document some of the commands listed below, feel
+@comment free to copy over some of the @nodes and @subsections below
+@comment into the grub.texi file proper and re-generate this file.
+@comment""" % {'prog': cc.prog})
+
+    # texi_text_commands = cc.read_texi_text_commands('grub.texi')
+    # print("@comment", "Commands in grub.texi text:")
+    # print_set(texi_text_commands)
+
+    texi_menu_commands = cc.read_texi_command_menu('grub.texi')
+    # print("@comment", "Commands in grub.texi menu:")
+    # print_set(texi_menu_commands)
+
+    src_commands = cc.read_src_commands()
+    # print("@comment", "Commands in grub source:")
+    # print_set(src_commands)
+
+    doc_without_src = texi_menu_commands - src_commands
+    if doc_without_src:
+        print("@comment",
+              "Commands documented in a grub.texi menu but not registered in grub source:")
+        print_set(doc_without_src)
+    else:
+        print("@comment",
+              "There appear to be no commands documented in a grub.texi menu but not")
+        print("@comment",
+              "registered in grub source. Congratulations!")
+
+    print("@comment")
+
+    src_without_doc = src_commands - texi_menu_commands
+    if src_without_doc:
+        print("@comment",
+              "Commands registered in grub source but not documented in a grub.texi node:")
+        print_set(src_without_doc)
+
+    print()
+
+    write_undocumented_commands(src_without_doc)
+
+    # Once grub.texi actually documents all commands, we can uncomment
+    # this and actually fail if the set of implemented commands and
+    # the set of documented commands differ in any way.
+    # if ((len(doc_without_src) > 0) or (len(src_without_doc) > 0)):
+    #     sys.exit(1)
+
+    sys.exit(0)
+
+
+if __name__ == '__main__':
+    main()
diff --git a/docs/grub.texi b/docs/grub.texi
index d6408d242..0865ffa17 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -3764,6 +3764,7 @@ shell}.
 * General commands::
 * Command-line and menu entry commands::
 * Networking commands::
+* Undocumented commands::
 @end menu
 
 
@@ -5636,6 +5637,9 @@ is given, use default list of servers.
 @end deffn
 
 
+@include undocumented-commands.texi
+
+
 @node Internationalisation
 @chapter Internationalisation
 
-- 
2.25.3


