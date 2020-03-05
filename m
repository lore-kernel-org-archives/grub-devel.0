Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j9yQ0-0004LY-4t
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2020 16:52:36 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:58635)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <floppym@gentoo.org>) id 1j9yPx-0004JJ-Ur
 for grub-devel@gnu.org; Thu, 05 Mar 2020 16:52:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <floppym@gentoo.org>) id 1j9yPw-0004IY-AZ
 for grub-devel@gnu.org; Thu, 05 Mar 2020 16:52:33 -0500
Received: from smtp.gentoo.org ([2001:470:ea4a:1:5054:ff:fec7:86e4]:47465)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <floppym@gentoo.org>) id 1j9yPw-0003yp-5Y
 for grub-devel@gnu.org; Thu, 05 Mar 2020 16:52:32 -0500
Received: from naomi.gilbertsystems.net (d14-69-92-185.try.wideopenwest.com
 [69.14.185.92])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: floppym)
 by smtp.gentoo.org (Postfix) with ESMTPSA id 2FB9934ED86;
 Thu,  5 Mar 2020 21:52:22 +0000 (UTC)
From: Mike Gilbert <floppym@gentoo.org>
To: grub-devel@gnu.org
Cc: Mike Gilbert <floppym@gentoo.org>
Subject: [PATCH] Enable the datetime module for the emu platform
Date: Thu,  5 Mar 2020 16:52:18 -0500
Message-Id: <20200305215218.2996938-1-floppym@gentoo.org>
X-Mailer: git-send-email 2.25.1
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2001:470:ea4a:1:5054:ff:fec7:86e4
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
X-List-Received-Date: Thu, 05 Mar 2020 21:52:35 -0000

Fixes a build failure:

grub-core/commands/date.c:49: undefined reference to `grub_get_weekday_na=
me'
grub-core/commands/ls.c:155: undefined reference to `grub_unixtime2dateti=
me'

Bug: https://bugs.gentoo.org/711512
Signed-off-by: Mike Gilbert <floppym@gentoo.org>
---
 grub-core/Makefile.core.def | 1 -
 1 file changed, 1 deletion(-)

diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
index 91297e4eb..48b82e763 100644
--- a/grub-core/Makefile.core.def
+++ b/grub-core/Makefile.core.def
@@ -1700,7 +1700,6 @@ module =3D {
   i386_xen_pvh =3D lib/xen/datetime.c;
=20
   mips_arc =3D lib/arc/datetime.c;
-  enable =3D noemu;
 };
=20
 module =3D {
--=20
2.25.1


