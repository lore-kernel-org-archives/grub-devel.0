Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h4HhG-0006By-CJ
	for mharc-grub-devel@gnu.org; Thu, 14 Mar 2019 00:10:22 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60581)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <marmarek@invisiblethingslab.com>) id 1h4Fcb-0008Ef-Ez
	for grub-devel@gnu.org; Wed, 13 Mar 2019 21:57:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <marmarek@invisiblethingslab.com>) id 1h4FcZ-0005fG-IS
	for grub-devel@gnu.org; Wed, 13 Mar 2019 21:57:25 -0400
Received: from out2-smtp.messagingengine.com ([66.111.4.26]:34001)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <marmarek@invisiblethingslab.com>)
	id 1h4FcX-0005e7-7y
	for grub-devel@gnu.org; Wed, 13 Mar 2019 21:57:21 -0400
Received: from compute7.internal (compute7.nyi.internal [10.202.2.47])
	by mailout.nyi.internal (Postfix) with ESMTP id 54734251DE;
	Wed, 13 Mar 2019 21:57:18 -0400 (EDT)
Received: from mailfrontend2 ([10.202.2.163])
	by compute7.internal (MEProxy); Wed, 13 Mar 2019 21:57:18 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:from:message-id:mime-version:subject:to:x-me-proxy
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm2; bh=Aul/v2
	kKJ3WiQgSpZCTcYS+pAHPjGDp9Bwq+HB7rwfY=; b=VCwvCtjDSE0H6eRsCexP6k
	IbHqd+7W34UE/gv6gStjLCBmy65u4sjb4Fxdzd+auXqSxw4v6maUi1GlnCinoIGH
	Hpk+Xi2IzT57H1/dnpqydFKexzHIYyHa9DIMcExJrOslwEdOPypDQT7V/yWOyXQ+
	8nkyRxsaANdoc822WdcNgdwV8a/sEs3GkJ0ri6hc2NCrtNlSRJndfnm0egzZ2fug
	ozBBqb2yxrGIyOT7yuiYPshaPVGrlld53OQHzFMJmVwWhH4+98cBz1utJ2RkZn4n
	yBmhp2wxniIFI3dqZPSliDq8XrTviWi+qfbegx4mjvp0jn85nPpGlc+6FVJUvdHQ
	==
X-ME-Sender: <xms:_rSJXDyMC3cex1f3PP7J_RhZqsA7_FjcprLFHKU5rm4pTnE95yU4TQ>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedutddrhedugdegtdcutefuodetggdotefrodftvf
	curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
	uegrihhlohhuthemuceftddtnecunecujfgurhephffvufffkffogggtohfgsehtkeertd
	ertdejnecuhfhrohhmpeforghrvghkucforghrtgiihihkohifshhkihdqifpkrhgvtghk
	ihcuoehmrghrmhgrrhgvkhesihhnvhhishhisghlvghthhhinhhgshhlrggsrdgtohhmqe
	enucfkphepledurdeihedrfeegrdeffeenucfrrghrrghmpehmrghilhhfrhhomhepmhgr
	rhhmrghrvghksehinhhvihhsihgslhgvthhhihhnghhslhgrsgdrtghomhenucevlhhush
	htvghrufhiiigvpedt
X-ME-Proxy: <xmx:_rSJXPiSXQBj0hf8AyJQVMH9m1T-D8ggcqB-J_OcHtE2Liw-NMkEQA>
	<xmx:_rSJXIVQLYipN7inNwySMIM7odLi5zQYvkTNYPy3tPBgkTqQqZMWdA>
	<xmx:_rSJXB3QPVHul4hT7PjaL-AScneqW8R0eJTNvFeUvOi_Ohd5Yb7t9Q>
	<xmx:_rSJXGoFmJp16fw--GOgeDIiFZ1cpK4RVKJyMty8J9C0DI1DZ_YCnA>
Received: from localhost.localdomain (ip5b412221.dynamic.kabel-deutschland.de
	[91.65.34.33])
	by mail.messagingengine.com (Postfix) with ESMTPA id 6EC02100E5;
	Wed, 13 Mar 2019 21:57:17 -0400 (EDT)
From: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?=
	<marmarek@invisiblethingslab.com>
To: grub-devel@gnu.org
Cc: =?UTF-8?q?Marek=20Marczykowski-G=C3=B3recki?=
	<marmarek@invisiblethingslab.com>
Subject: [PATCH] xen: look for Xen notes in section headers too
Date: Thu, 14 Mar 2019 02:57:08 +0100
Message-Id: <20190314015708.6744-1-marmarek@invisiblethingslab.com>
X-Mailer: git-send-email 2.17.2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Invisible Things Lab
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 66.111.4.26
X-Mailman-Approved-At: Thu, 14 Mar 2019 00:10:20 -0400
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
X-List-Received-Date: Thu, 14 Mar 2019 01:57:26 -0000

Mirror behaviour of elf loader in libxc: first look for Xen notes in
PT_NOTE segment, then in SHT_NOTE section and only then fallback to
a section with __xen_guest name.
This fixes loading PV kernels that Xen note have outside of PT_NOTE.
While this may be result of a buggy linker script, loading such kernel
directly works fine, so make it work with grub too.
Specifically, this applies to binaries built from Unikraft.

Signed-off-by: Marek Marczykowski-Górecki <marmarek@invisiblethingslab.com>
---
 grub-core/loader/i386/xen_fileXX.c | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/grub-core/loader/i386/xen_fileXX.c b/grub-core/loader/i386/xen_fileXX.c
index fb66e66fe..6af6cc0da 100644
--- a/grub-core/loader/i386/xen_fileXX.c
+++ b/grub-core/loader/i386/xen_fileXX.c
@@ -344,6 +344,21 @@ grub_xen_get_infoXX (grub_elf_t elf, struct grub_xen_file_info *xi)
   s = (Elf_Shdr *) ((char *) s0 + elf->ehdr.ehdrXX.e_shstrndx * shentsize);
   stroff = s->sh_offset;
 
+  for (s = s0; s < (Elf_Shdr *) ((char *) s0 + shnum * shentsize);
+       s = (Elf_Shdr *) ((char *) s + shentsize))
+    {
+      if (s->sh_type == SHT_NOTE) {
+	err = parse_note (elf, xi, s->sh_offset, s->sh_size);
+	if (err)
+	  goto cleanup;
+      }
+    }
+
+  if (xi->has_note) {
+    err = GRUB_ERR_NONE;
+    goto cleanup;
+  }
+
   for (s = s0; s < (Elf_Shdr *) ((char *) s0 + shnum * shentsize);
        s = (Elf_Shdr *) ((char *) s + shentsize))
     {
-- 
2.17.2


