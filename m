Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fQ8h9-0002rS-9H
	for mharc-grub-devel@gnu.org; Tue, 05 Jun 2018 05:56:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38435)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=687bbb327=roger.pau@citrix.com>)
	id 1fQ8h7-0002nd-Cg
	for grub-devel@gnu.org; Tue, 05 Jun 2018 05:56:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=687bbb327=roger.pau@citrix.com>)
	id 1fQ8h3-00068Q-6n
	for grub-devel@gnu.org; Tue, 05 Jun 2018 05:56:01 -0400
Received: from smtp03.citrix.com ([162.221.156.55]:57191)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=687bbb327=roger.pau@citrix.com>)
	id 1fQ8h2-00066A-U6
	for grub-devel@gnu.org; Tue, 05 Jun 2018 05:55:57 -0400
X-IronPort-AV: E=Sophos;i="5.49,478,1520899200"; d="scan'208";a="56384730"
From: Roger Pau Monne <roger.pau@citrix.com>
To: <grub-devel@gnu.org>
CC: Roger Pau Monne <roger.pau@citrix.com>, Daniel Kiper
	<daniel.kiper@oracle.com>, <xen-devel@lists.xenproject.org>
Subject: [PATCH] multiboot2: clarify usage of the address tag
Date: Tue, 5 Jun 2018 11:55:36 +0200
Message-ID: <20180605095536.44938-1-roger.pau@citrix.com>
X-Mailer: git-send-email 2.17.0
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
X-List-Received-Date: Tue, 05 Jun 2018 09:56:02 -0000

Add a note to spell out that if the address tag is not present the
file should be loaded using the elf header.

Signed-off-by: Roger Pau Monné <roger.pau@citrix.com>
---
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Cc: xen-devel@lists.xenproject.org
---
 doc/multiboot.texi | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/doc/multiboot.texi b/doc/multiboot.texi
index 2e2d7e74a..196f9c17a 100644
--- a/doc/multiboot.texi
+++ b/doc/multiboot.texi
@@ -509,6 +509,12 @@ assumes that no bss segment is present.
 
 @end table
 
+Note: This information does not need to be provided if the kernel
+image is in elf format, but it must be provided if the image is in
+a.out format or in some other format. Compliant boot loaders must be
+able to load images that are either in elf format or contain the
+address tag embedded in the Multiboot header.
+
 @subsection The entry address tag of Multiboot2 header
 
 @example
-- 
2.17.0


