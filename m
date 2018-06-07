Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fQxKL-00024Z-EN
	for mharc-grub-devel@gnu.org; Thu, 07 Jun 2018 11:59:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42054)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=689b4a29b=roger.pau@citrix.com>)
	id 1fQxKI-000223-I8
	for grub-devel@gnu.org; Thu, 07 Jun 2018 11:59:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=689b4a29b=roger.pau@citrix.com>)
	id 1fQxKE-0000Ub-Mt
	for grub-devel@gnu.org; Thu, 07 Jun 2018 11:59:50 -0400
Received: from smtp03.citrix.com ([162.221.156.55]:52172)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=689b4a29b=roger.pau@citrix.com>)
	id 1fQxKE-0000R3-Dp
	for grub-devel@gnu.org; Thu, 07 Jun 2018 11:59:46 -0400
X-IronPort-AV: E=Sophos;i="5.49,486,1520899200"; d="scan'208";a="56657818"
From: Roger Pau Monne <roger.pau@citrix.com>
To: <grub-devel@gnu.org>
CC: Roger Pau Monne <roger.pau@citrix.com>, Daniel Kiper
	<daniel.kiper@oracle.com>, <xen-devel@lists.xenproject.org>
Subject: [PATCH v2] multiboot2: clarify usage of the address tag
Date: Thu, 7 Jun 2018 17:59:06 +0200
Message-ID: <20180607155906.14304-1-roger.pau@citrix.com>
X-Mailer: git-send-email 2.17.1
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 162.221.156.55
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 07 Jun 2018 15:59:52 -0000

Add a note to spell out that if the address tag is not present the
file should be loaded using the elf header.

Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
---
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Cc: xen-devel@lists.xenproject.org
---
Changes since v1:
 - s/elf/@sc{elf}/
 - s/Multiboot/Multiboot2/
---
 doc/multiboot.texi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/multiboot.texi b/doc/multiboot.texi
index 2e2d7e74a..3c797787c 100644
--- a/doc/multiboot.texi
+++ b/doc/multiboot.texi
@@ -509,6 +509,12 @@ assumes that no bss segment is present.
 
 @end table
 
+Note: This information does not need to be provided if the kernel image
+is in @sc{elf} format, but it must be provided if the image is in a.out
+format or in some other format. Compliant boot loaders must be able to
+load images that are either in @sc{elf} format or contain the address
+tag embedded in the Multiboot2 header.
+
 @subsection The entry address tag of Multiboot2 header
 
 @example
-- 
2.17.1


