Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jP7Ot-00036x-L7
	for mharc-grub-devel@gnu.org; Thu, 16 Apr 2020 12:30:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58299)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <hun@n-dimensional.de>) id 1jP7Op-00035a-7D
 for grub-devel@gnu.org; Thu, 16 Apr 2020 12:30:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <hun@n-dimensional.de>) id 1jP7Ol-0003uD-N7
 for grub-devel@gnu.org; Thu, 16 Apr 2020 12:29:59 -0400
Received: from mailout01.mx.bawue.net ([193.7.176.62]:59434)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <hun@n-dimensional.de>)
 id 1jP7Ol-0003tG-HQ
 for grub-devel@gnu.org; Thu, 16 Apr 2020 12:29:55 -0400
Received: from infty.fritz.box (p5B0825D9.dip0.t-ipconnect.de [91.8.37.217])
 (Authenticated sender: pdim@bawue.de)
 by smtp.bawue.net (Postfix) with ESMTPSA id 1D1CE2047E;
 Thu, 16 Apr 2020 18:29:49 +0200 (CEST)
From: Hans Ulrich Niedermann <hun@n-dimensional.de>
To: grub-devel@gnu.org
Cc: Hans Ulrich Niedermann <hun@n-dimensional.de>
Subject: [PATCH 1/2] multiboot: Allow running autogen.sh
Date: Thu, 16 Apr 2020 18:29:43 +0200
Message-Id: <20200416162944.220516-1-hun@n-dimensional.de>
X-Mailer: git-send-email 2.25.2
MIME-Version: 1.0
X-Virus-Scanner: SAV Dynamic Interface 2.6.0, Engine: 3.77.1, SAV: 5.74
 (23A484EE) on relay01.mx.bawue.net using milter-sssp 0.1.0
X-Virus-Scan: Found to be clean.
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 193.7.176.62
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
X-List-Received-Date: Thu, 16 Apr 2020 16:30:01 -0000

Current gnulib's gnulib-tool only runs if configure.ac contains
AC_PREREQ(2.63).

As Autoconf 2.63 has been released in 2008-09, this should not
affect too many systems in 2020.

Signed-off-by: Hans Ulrich Niedermann <hun@n-dimensional.de>
---
 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/configure.ac b/configure.ac
index 5482aeff8..e9a1801c0 100644
--- a/configure.ac
+++ b/configure.ac
@@ -12,7 +12,7 @@ dnl "AS IS" CONDITION.  THE FREE SOFTWARE FOUNDATION DI=
SCLAIMS ANY
 dnl LIABILITY OF ANY KIND FOR ANY DAMAGES WHATSOEVER RESULTING FROM THE
 dnl USE OF THIS SOFTWARE.
=20
-AC_PREREQ(2.59)
+AC_PREREQ(2.63)
 AC_INIT([Multiboot], [0.6.96], [bug-grub@gnu.org])
 AC_CONFIG_SRCDIR([doc/multiboot.texi])
 AC_CONFIG_HEADER([config.h])
--=20
2.25.2


