Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YfAu0-0007hU-Lu
	for mharc-grub-devel@gnu.org; Mon, 06 Apr 2015 13:33:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56755)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YfAtx-0007cu-Hb
	for grub-devel@gnu.org; Mon, 06 Apr 2015 13:33:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YfAtw-0002R7-JF
	for grub-devel@gnu.org; Mon, 06 Apr 2015 13:33:33 -0400
Received: from mail-lb0-x232.google.com ([2a00:1450:4010:c04::232]:33976)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sigmaepsilon92@gmail.com>) id 1YfAtw-0002Qq-B3
	for grub-devel@gnu.org; Mon, 06 Apr 2015 13:33:32 -0400
Received: by lboc7 with SMTP id c7so24546069lbo.1
	for <grub-devel@gnu.org>; Mon, 06 Apr 2015 10:33:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=eixhEtqUNnkm7lnCfwW0hpP76zYcZXX3PQ/BMGRJqQo=;
	b=MrDU/jBN/Q9OR+GJgFjGJmlSNOsvYC/Be8CkGtKqDiGvVf1uvcLNx1gcfv8Phcojkt
	0jdwETUPt8u8fipI/IcUZD4gx8M8M7u55N//yxcos0Zz4CpBQ/tntqV9Ma5xvJ+HLzdX
	5ZqpRP1UcqomqOROpeuVo0x3zfJwRUBqYK0TlaODG9PUkMw96EKU5Nj+ZWAxN/HiFr+w
	FCNMv28tZmFv9pdcFL8+VtcfR3rvKB8Xaa/y4oWOSJMkLEthShXpS3iG75DbQc4POIr0
	V3BvoGEa4/LD9oMinhI4NQpytjfRIG2zWy0g5YmHcjqqa2t/oTqUgz5iOnUWMg7X2C/i
	oY0g==
MIME-Version: 1.0
X-Received: by 10.112.48.107 with SMTP id k11mr14053525lbn.92.1428341610682;
	Mon, 06 Apr 2015 10:33:30 -0700 (PDT)
Received: by 10.114.198.165 with HTTP; Mon, 6 Apr 2015 10:33:30 -0700 (PDT)
Date: Mon, 6 Apr 2015 19:33:30 +0200
Message-ID: <CAN9vWDJZO0jx0aZCB+9RCrMdAq==jbdJeK-HXLgMokO_mJJ90A@mail.gmail.com>
Subject: [PATCH] configure.ac: support -fdiagnostics-color=always
From: Michael Zimmermann <sigmaepsilon92@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::232
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Apr 2015 17:33:34 -0000

---
 configure.ac | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/configure.ac b/configure.ac
index 891c14f..1f8cb2c 100644
--- a/configure.ac
+++ b/configure.ac
@@ -1046,6 +1046,15 @@ if test "x$grub_cv_target_cc_qn" = xyes; then
   TARGET_CFLAGS="$TARGET_CFLAGS -Qn"
 fi

+AC_CACHE_CHECK([whether option -fdiagnostics-color=always works],
grub_cv_target_cc_fdiagnostics_color, [
+  CFLAGS="$TARGET_CFLAGS -fdiagnostics-color=always -Werror"
+  AC_COMPILE_IFELSE([AC_LANG_PROGRAM([[]], [[]])],
+                   [grub_cv_target_cc_fdiagnostics_color=yes],
+                   [grub_cv_target_cc_fdiagnostics_color=no])])
+if test "x$grub_cv_target_cc_fdiagnostics_color" = xyes; then
+  TARGET_CFLAGS="$TARGET_CFLAGS -fdiagnostics-color=always"
+fi
+
 #
 # Compiler features.
 #
-- 
1.9.1

