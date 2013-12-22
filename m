Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VuopV-00056O-HK
	for mharc-grub-devel@gnu.org; Sun, 22 Dec 2013 14:36:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43922)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VuopN-0004w3-0s
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:36:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VuopG-000872-BQ
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:36:40 -0500
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:35437)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VuopG-00086p-3i
	for grub-devel@gnu.org; Sun, 22 Dec 2013 14:36:34 -0500
Received: by mail-lb0-f169.google.com with SMTP id u14so1934414lbd.14
	for <grub-devel@gnu.org>; Sun, 22 Dec 2013 11:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=KYCxcjbosYm3X7EfvulNaUGT1pv2VdkNe7MUYw3KbBQ=;
	b=A1N4Ligq7PUdigxQAVO9fM4zgnw0xpP0Ea7KsqTwGWLSzcCpsncbXGOI0tzVMeYWlB
	SjIUL5iHFT2mRk7vT4eJ+NC6u/3h0ezGKFYWqx4sVde+UPdWs2lCmglnKf8qSaKkSEbz
	60e+z7+VOBE5iubgJuIlavGgZgn+XcWspaFrfnl79KkiK+Obctfs2JRhGnr0ALbesX3C
	beVd8td+2SXl6chSRMhUM13/HvIYmPSmqRSt6kD8pFze2dyrWwUwFH1vjIebM2SrIbGO
	fih00138xYKWkYgu9/3EX2YsuPX35owPXpsimIgbQm+6wjtcrU6YkmFVseAYjEjKH1LA
	wF+w==
X-Received: by 10.112.141.166 with SMTP id rp6mr3742870lbb.39.1387740992981;
	Sun, 22 Dec 2013 11:36:32 -0800 (PST)
Received: from localhost.localdomain (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134])
	by mx.google.com with ESMTPSA id h11sm9877964lbg.8.2013.12.22.11.36.31
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 22 Dec 2013 11:36:32 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] grub-mkconfig: fix Xen platform conditions
Date: Sun, 22 Dec 2013 23:36:27 +0400
Message-Id: <1387740987-15647-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.4
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::229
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
X-List-Received-Date: Sun, 22 Dec 2013 19:36:47 -0000

---
 util/grub-mkconfig.in | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index fe33092..02a455e 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -284,9 +284,9 @@ for i in "${grub_mkconfig_dir}"/* ; do
 		      xx86)
 			  echo "if [ x\"\$grub_platform\" != xxen \\(  x\"\$grub_cpu\" = xi386 -o x\"\$grub_cpu\" = xx86_64 -o x\"\$grub_platform\" = x \\) ]; then" ;;
 		      xi386-xen-pae)
-			  echo "if [ x\"\$grub_cpu-\$grub_platform\" = xi386-xen -o x\"\$grub_cpu-\$grub_platform\" = x ]; then" ;;
+			  echo "if [ x\"\$grub_cpu-\$grub_platform\" = xi386-xen -o x\"\$grub_cpu-\$grub_platform\" = x- ]; then" ;;
 		      xx86_64-xen)
-			  echo "if [ x\"\$grub_cpu-\$grub_platform\" = xx86_64-xen -o x\"\$grub_cpu-\$grub_platform\" = x ]; then" ;;
+			  echo "if [ x\"\$grub_cpu-\$grub_platform\" = xx86_64-xen -o x\"\$grub_cpu-\$grub_platform\" = x- ]; then" ;;
 		      *)
 			  echo "if [ x\"\$grub_cpu\" = x$platform -o x\"\$grub_platform\" = x ]; then" ;;
 		  esac
-- 
tg: (3bf2db8..) u/grub-mkconfig-efi64-etc (depends on: master)

