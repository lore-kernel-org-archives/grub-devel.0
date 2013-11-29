Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VmJHT-0002Xr-KK
	for mharc-grub-devel@gnu.org; Fri, 29 Nov 2013 03:18:31 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57976)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VmJHK-0002WG-So
	for grub-devel@gnu.org; Fri, 29 Nov 2013 03:18:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VmJHE-00063y-AR
	for grub-devel@gnu.org; Fri, 29 Nov 2013 03:18:22 -0500
Received: from mail-lb0-x232.google.com ([2a00:1450:4010:c04::232]:33196)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1VmJHE-00063u-2T
	for grub-devel@gnu.org; Fri, 29 Nov 2013 03:18:16 -0500
Received: by mail-lb0-f178.google.com with SMTP id c11so6929896lbj.9
	for <grub-devel@gnu.org>; Fri, 29 Nov 2013 00:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=from:to:subject:date:message-id;
	bh=raWJr9AMJI3zmWouAqIHx6Lui0PCepKeo4fKJmkuqmo=;
	b=CIHyXTAJvKQclnlBPQS26px5DfUtfUKISaRUzmviBImvNANbzIZ2FU7ZyME2zsvrb0
	sXZ8MDY5C4+58JXizvmHS6vJRhD8guNOhJU3zdNKlHoLduhRS0hbpG+gdCYUhcJFtlwP
	BGEaXkyI4fcsMeOECNubRH8fBIGSZ2DJxauZsP7xIgQ2+ly7k8CvkmwmhLS+ElwID3Kg
	qJf4hVdLDqqSlY0qrgmpBVAOd0ciogQPqTsq075KTyvriFxVFJu7c82fbGo2wGUl2sj7
	L7d+K1uKDDipevD3zL+oK9mbivMRh0QeM/GJ9/dDySHYMU337ID+naS07xEssbRGl6yO
	AHiw==
X-Received: by 10.112.210.136 with SMTP id mu8mr17794396lbc.25.1385713094962; 
	Fri, 29 Nov 2013 00:18:14 -0800 (PST)
Received: from localhost.localdomain (ppp91-76-134-134.pppoe.mtu-net.ru.
	[91.76.134.134]) by mx.google.com with ESMTPSA id
	mq10sm51121112lbb.12.2013.11.29.00.18.14 for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Fri, 29 Nov 2013 00:18:14 -0800 (PST)
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: [PATCH] fix use of grub-probe instead of ${grub_probe}
Date: Fri, 29 Nov 2013 12:18:11 +0400
Message-Id: <1385713091-32204-1-git-send-email-arvidjaar@gmail.com>
X-Mailer: git-send-email 1.8.1.4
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
X-List-Received-Date: Fri, 29 Nov 2013 08:18:29 -0000

---
 util/grub.d/30_os-prober.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
index 3d1b938..0470e66 100644
--- a/util/grub.d/30_os-prober.in
+++ b/util/grub.d/30_os-prober.in
@@ -112,7 +112,7 @@ for OS in ${OSPROBED} ; do
   LONGNAME="`echo ${OS} | cut -d ':' -f 2 | tr '^' ' '`"
   LABEL="`echo ${OS} | cut -d ':' -f 3 | tr '^' ' '`"
   BOOT="`echo ${OS} | cut -d ':' -f 4`"
-  UUID="`grub-probe --target=fs_uuid --device ${DEVICE%@*}`"
+  UUID="`${grub_probe} --target=fs_uuid --device ${DEVICE%@*}`"
   EXPUUID="$UUID"
 
   if [ x"${DEVICE#*@}" != x ] ; then
-- 
tg: (69ca97c..) u/grub-probe-in-os_prober (depends on: master)

