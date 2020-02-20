Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1j4q7t-0001un-PG
	for mharc-grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:41 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:45716)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1j4q7q-0001sv-6X
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1j4q7p-0007CZ-2J
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:38 -0500
Received: from wout3-smtp.messagingengine.com ([64.147.123.19]:45107)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1j4q7o-0007C9-P6
 for grub-devel@gnu.org; Thu, 20 Feb 2020 13:00:37 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.west.internal (Postfix) with ESMTP id 7EA275AB;
 Thu, 20 Feb 2020 13:00:35 -0500 (EST)
Received: from mailfrontend2 ([10.202.2.163])
 by compute1.internal (MEProxy); Thu, 20 Feb 2020 13:00:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=nfON4CRyxnU17
 oKsZ7eEI9TgU5vYhTlgCNtkekRt2LU=; b=kydYF+mZ7ENKSEaNEI8QtRhG1tcso
 dTL05Vz/maiESht68MdILDX0DfpcFFZxERcUfK0godhRQ0Cyl4yyaI3PxHy/ciwD
 eQyZ/oWI7xK/FuXwW01VQZ5Acl0tpxuqNm+nHKbystWcJ9c7GLolcSZphEIZlpVE
 HlXI1qt37QhR0lnjVwrj8yNNOPy4icOKOLPHR8Bli0pyaWE6051yv99t+VmCHu01
 Khzde3YbH7vIyJvLzIWuUJ8PG3KiMBTUZ0vDHGBK3iNWgQeliLKt7YM04j+hS/A2
 dllW8miJN65cp54uvXgAVZbVgbk7CLl/6VBgXb8ZUvH3V9mCINGmOOHOg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=nfON4CRyxnU17oKsZ7eEI9TgU5vYhTlgCNtkekRt2LU=; b=OnR2kZd2
 QtqfUTHimUDywUzz/GjrtjyrndWvmrA1Tu0e+e/hE0LRSvrBWkR8RxxmzoYjm0/C
 9P8ejJNmHBLuWlz4HrD1CLovqJSA3+bRZybvu0GeuXFRUcqomnNz8jin56VSF8ru
 E2LPIWhJ+SAeH6jQazejlB0tjuepWUCLVQDinHVSjsal6lL+PI/a/S8yDadly8sm
 /AsYVw7ByrtGexY27YMnUx/G4uvrGN60Zwi9tIPfvlY8WrwGs7nGWVVse252201a
 5nUtZHhEzBgPAEW3hG24xX6aecjzkL/xtSHOGI6NDOYvnFf303/66ZtFzNUW52Y0
 1hpmwL9imuFoOA==
X-ME-Sender: <xms:Q8lOXspsYErNNkEnE8TYGu-W-iahtS7F87InIqBEIHzEGvX5owYe_w>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrkedvgddutdelucetufdoteggodetrfdotf
 fvucfrrhhofhhilhgvmecuhfgrshhtofgrihhlpdfqfgfvpdfurfetoffkrfgpnffqhgen
 uceurghilhhouhhtmecufedttdenucesvcftvggtihhpihgvnhhtshculddquddttddmne
 cujfgurhephffvufffkffojghfggfgsedtkeertdertddtnecuhfhrohhmpefrrghtrhhi
 tghkucfuthgvihhnhhgrrhguthcuoehpshesphhkshdrihhmqeenucfkphepjeekrdehhe
 drvddvrddujeenucevlhhushhtvghrufhiiigvpedtnecurfgrrhgrmhepmhgrihhlfhhr
 ohhmpehpshesphhkshdrihhm
X-ME-Proxy: <xmx:Q8lOXp0T34WalI2oX1-3EfvuFtvhQ9FTyZO7fKLIsqLNHhHUa3dB3Q>
 <xmx:Q8lOXlletU47yreKcD5CAx0cuPUUO3b7CHhIVSqauTW6vqyFjRaC8w>
 <xmx:Q8lOXsmLi7jQdSQd6f8OgN8PTjukZ3Chq8g_7NHkgZAsKN6xEcGgEg>
 <xmx:Q8lOXtZeHML7UgdPrf2dduNyWGa9Tfxi7liIWtfRErFX5uOHQUmLXQ>
Received: from vm-mail (x4e371611.dyn.telefonica.de [78.55.22.17])
 by mail.messagingengine.com (Postfix) with ESMTPA id 1658B3060FDD;
 Thu, 20 Feb 2020 13:00:33 -0500 (EST)
Received: from localhost (ncase [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 795a4791
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 20 Feb 2020 18:00:30 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>,
 gmazyland@gmail.com, leif@nuviainc.com, agraf@csgraf.de, pjones@redhat.com,
 mjg59@google.com, phcoder@gmail.com
Subject: [PATCH v2 1/6] efi: Allocate half of available memory by default
Date: Thu, 20 Feb 2020 19:00:49 +0100
Message-Id: <15bdf830ed3ae4d84acbd2f0be1168b4a3ab68d5.1582221462.git.ps@pks.im>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1582221462.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im> <cover.1582221462.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 64.147.123.19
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
X-List-Received-Date: Thu, 20 Feb 2020 18:00:39 -0000

By default, GRUB will allocate a quarter of the pages it got available
in the EFI subsystem. On many current systems, this will amount to
roughly 800MB of RAM assuming an address space of 32 bits. This is
plenty for most use cases, but it doesn't suffice when using full disk
encryption with a key derival function based on Argon2.

Besides the usual iteration count known from PBKDF2, Argon2 introduces
two additional parameters "memory" and "parallelism". While the latter
doesn't really matter to us, the memory parameter is quite interesting.
If encrypting a partition with LUKS2 using Argon2 as KDF, then
cryptsetup will default to a memory parameter of 1GB. Meaning we need to
allocate a buffer of 1GB in size in order to be able to derive the key,
which definitely won't squeeze into the limit of 800MB.

To prepare for Argon2, let's thus increase the default and make half of
memory available, instead of a quarter only. This amounts to about
1600MB on above systems, which is sufficient for Argon2.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 grub-core/kern/efi/mm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index b02fab1b1..d1f9d046b 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -599,10 +599,10 @@ grub_efi_mm_init (void)
   filtered_memory_map_end = filter_memory_map (memory_map, filtered_memory_map,
 					       desc_size, memory_map_end);
 
-  /* By default, request a quarter of the available memory.  */
+  /* By default, request half of the available memory.  */
   total_pages = get_total_pages (filtered_memory_map, desc_size,
 				 filtered_memory_map_end);
-  required_pages = (total_pages >> 2);
+  required_pages = (total_pages / 2);
   if (required_pages < BYTES_TO_PAGES (MIN_HEAP_SIZE))
     required_pages = BYTES_TO_PAGES (MIN_HEAP_SIZE);
   else if (required_pages > BYTES_TO_PAGES (MAX_HEAP_SIZE))
-- 
2.25.1


