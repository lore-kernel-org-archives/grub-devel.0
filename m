Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jM6Du-00018p-Lt
	for mharc-grub-devel@gnu.org; Wed, 08 Apr 2020 04:38:14 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54592)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jM6Dr-0000AM-Ir
 for grub-devel@gnu.org; Wed, 08 Apr 2020 04:38:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <pmenzel@molgen.mpg.de>) id 1jM5vq-0006Aq-Rd
 for grub-devel@gnu.org; Wed, 08 Apr 2020 04:19:36 -0400
Received: from mx3.molgen.mpg.de ([141.14.17.11]:35841 helo=mx1.molgen.mpg.de)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <pmenzel@molgen.mpg.de>)
 id 1jM5vq-0006Af-LS
 for grub-devel@gnu.org; Wed, 08 Apr 2020 04:19:34 -0400
Received: from localhost.localdomain (unknown [95.90.244.91])
 (using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
 (No client certificate requested) (Authenticated sender: pmenzel)
 by mx.molgen.mpg.de (Postfix) with ESMTPSA id 68292206442DE;
 Wed,  8 Apr 2020 10:19:33 +0200 (CEST)
From: Paul Menzel <pmenzel@molgen.mpg.de>
To: grub-devel@gnu.org
Cc: Paul Menzel <pmenzel@molgen.mpg.de>
Subject: [PATCH v2] docs/grub: Fix typo in *preferred*
Date: Wed,  8 Apr 2020 10:19:26 +0200
Message-Id: <20200408081926.10060-1-pmenzel@molgen.mpg.de>
X-Mailer: git-send-email 2.26.0
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 141.14.17.11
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
X-List-Received-Date: Wed, 08 Apr 2020 08:38:12 -0000

Signed-off-by: Paul Menzel <pmenzel@molgen.mpg.de>
---
Add Signed-off-by line.

 docs/grub.texi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/docs/grub.texi b/docs/grub.texi
index 8e6f9acec..ba1169487 100644
--- a/docs/grub.texi
+++ b/docs/grub.texi
@@ -4729,7 +4729,7 @@ be reloaded after using this command (@pxref{module=
}).
 Some kernels have known problems. You need to specify --quirk-* for thos=
e.
 --quirk-bad-kludge is a problem seen in several products that they inclu=
de
 loading kludge information with invalid data in ELF file. GRUB prior to =
0.97
-and some custom builds prefered ELF information while 0.97 and GRUB 2
+and some custom builds preferred ELF information while 0.97 and GRUB 2
 use kludge. Use this option to ignore kludge.
 Known affected systems: old Solaris, SkyOS.
=20
--=20
2.26.0


