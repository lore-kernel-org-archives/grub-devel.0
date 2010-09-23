Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OylLS-0001vJ-P3
	for mharc-grub-devel@gnu.org; Thu, 23 Sep 2010 08:56:14 -0400
Received: from [140.186.70.92] (port=37136 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OylLP-0001sH-HG
	for grub-devel@gnu.org; Thu, 23 Sep 2010 08:56:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1OylLN-0006sr-N2
	for grub-devel@gnu.org; Thu, 23 Sep 2010 08:56:11 -0400
Received: from smtpout01s1.x-echo.com ([193.252.149.37]:42338)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <blusseau@zetam.org>) id 1OylLN-0006sE-Ev
	for grub-devel@gnu.org; Thu, 23 Sep 2010 08:56:09 -0400
Received: from colinux.localdomain (localhost.localdomain [127.0.0.1])
	by colinux.localdomain (SMTP Server) with ESMTP id D4DCCFE4F
	for <grub-devel@gnu.org>; Thu, 23 Sep 2010 14:56:04 +0200 (CEST)
Mime-Version: 1.0
Content-Type: multipart/mixed; boundary=MIMEBOUNDARY
To: grub-devel@gnu.org
From: Yves Blusseau <blusseau@zetam.org>
Date: Thu, 23 Sep 2010 14:56:04 +0200
Message-ID: <20100923125547.770.10656.stgit@colinux.localdomain>
User-Agent: StGit/0.15-97-g9680
X-AV-Checked: ClamAV using ClamSMTP
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: [PATCH] Add missing includes.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 23 Sep 2010 12:56:12 -0000

This is a MIME message.

--MIMEBOUNDARY
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

    * grub-core/lib/LzmaEnc.c: Likewise.
    * grub-core/script/lexer.c: Likewise.
    * grub-core/script/yylex.l: Likewise.
    * util/grub-macho2img.c: Likewise.
    * util/grub-menulst2cfg.c: Likewise.
    * util/grub-mklayout.c: Likewise.
    * util/grub-mkpasswd-pbkdf2.c
    * util/grub-mkrelpath.c: Likewise.
    * util/resolve.c: Likewise.
---
 grub-core/lib/LzFind.c      |    3 +++
 grub-core/lib/LzmaEnc.c     |    2 ++
 grub-core/script/lexer.c    |    2 ++
 grub-core/script/yylex.l    |    2 ++
 util/grub-macho2img.c       |    2 ++
 util/grub-menulst2cfg.c     |    2 ++
 util/grub-mklayout.c        |    2 ++
 util/grub-mkpasswd-pbkdf2.c |    2 ++
 util/grub-mkrelpath.c       |    2 ++
 util/resolve.c              |    2 ++
 10 files changed, 21 insertions(+), 0 deletions(-)

--MIMEBOUNDARY
Content-Disposition: attachment; filename=add-missing-includes.patch
MIME-Version: 1.0
Content-Type: text/plain; name=add-missing-includes.patch; charset="utf-8"
Content-Transfer-Encoding: 7bit

diff --git a/grub-core/lib/LzFind.c b/grub-core/lib/LzFind.c
index cd7a1cb..d2bb15c 100644
--- a/grub-core/lib/LzFind.c
+++ b/grub-core/lib/LzFind.c
@@ -24,6 +24,9 @@
  * See <http://www.7-zip.org>, for more information about LZMA.
  */
 
+
+#include <config.h>
+
 #include <string.h>
 
 #include <grub/lib/LzFind.h>
diff --git a/grub-core/lib/LzmaEnc.c b/grub-core/lib/LzmaEnc.c
index 842d43a..01ffa91 100644
--- a/grub-core/lib/LzmaEnc.c
+++ b/grub-core/lib/LzmaEnc.c
@@ -24,6 +24,8 @@
  * See <http://www.7-zip.org>, for more information about LZMA.
  */
 
+#include <config.h>
+
 #include <stdio.h>
 #include <string.h>
 
diff --git a/grub-core/script/lexer.c b/grub-core/script/lexer.c
index 8d1623f..909b515 100644
--- a/grub-core/script/lexer.c
+++ b/grub-core/script/lexer.c
@@ -17,6 +17,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
+
 #include <grub/parser.h>
 #include <grub/misc.h>
 #include <grub/mm.h>
diff --git a/grub-core/script/yylex.l b/grub-core/script/yylex.l
index 55620b6..53ae4c5 100644
--- a/grub-core/script/yylex.l
+++ b/grub-core/script/yylex.l
@@ -71,6 +71,8 @@ static void  copy_string (struct grub_parser_param *, const char *,
 
 %top{
 
+#include <config.h>
+
 #include <sys/types.h>
 
 typedef size_t yy_size_t;
diff --git a/util/grub-macho2img.c b/util/grub-macho2img.c
index 23ffafb..bce0a06 100644
--- a/util/grub-macho2img.c
+++ b/util/grub-macho2img.c
@@ -17,6 +17,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
+
 #include <grub/types.h>
 #include <grub/macho.h>
 #include <stdio.h>
diff --git a/util/grub-menulst2cfg.c b/util/grub-menulst2cfg.c
index 512239e..e29c6b1 100644
--- a/util/grub-menulst2cfg.c
+++ b/util/grub-menulst2cfg.c
@@ -16,6 +16,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
+
 #include <grub/legacy_parse.h>
 #include <stdio.h>
 #include <string.h>
diff --git a/util/grub-mklayout.c b/util/grub-mklayout.c
index ac59981..e90d955 100644
--- a/util/grub-mklayout.c
+++ b/util/grub-mklayout.c
@@ -16,6 +16,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
+
 #include <grub/util/misc.h>
 #include <grub/i18n.h>
 #include <grub/term.h>
diff --git a/util/grub-mkpasswd-pbkdf2.c b/util/grub-mkpasswd-pbkdf2.c
index d552d1a..fe1887f 100644
--- a/util/grub-mkpasswd-pbkdf2.c
+++ b/util/grub-mkpasswd-pbkdf2.c
@@ -16,6 +16,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
+
 #include <grub/types.h>
 #include <grub/crypto.h>
 #include <grub/emu/misc.h>
diff --git a/util/grub-mkrelpath.c b/util/grub-mkrelpath.c
index eccb49c..3fe3fe6 100644
--- a/util/grub-mkrelpath.c
+++ b/util/grub-mkrelpath.c
@@ -17,6 +17,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
+
 #include <stdio.h>
 #include <grub/util/misc.h>
 #include <grub/emu/misc.h>
diff --git a/util/resolve.c b/util/resolve.c
index 7eadffd..63bd7cc 100644
--- a/util/resolve.c
+++ b/util/resolve.c
@@ -16,6 +16,8 @@
  *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
  */
 
+#include <config.h>
+
 #include <stdio.h>
 #include <string.h>
 #include <stdlib.h>

--MIMEBOUNDARY--

