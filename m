Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1izi7c-0005VV-7P
	for mharc-grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54299)
 by lists.gnu.org with esmtp (Exim 4.90_1) (envelope-from <ps@pks.im>)
 id 1izi7Y-0005RJ-0P
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <ps@pks.im>) id 1izi7W-0000jB-Nk
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:07 -0500
Received: from out1-smtp.messagingengine.com ([66.111.4.25]:36795)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <ps@pks.im>) id 1izi7W-0000X0-AP
 for grub-devel@gnu.org; Thu, 06 Feb 2020 09:27:06 -0500
Received: from compute1.internal (compute1.nyi.internal [10.202.2.41])
 by mailout.nyi.internal (Postfix) with ESMTP id E08612218B;
 Thu,  6 Feb 2020 09:27:04 -0500 (EST)
Received: from mailfrontend1 ([10.202.2.162])
 by compute1.internal (MEProxy); Thu, 06 Feb 2020 09:27:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=from
 :to:cc:subject:date:message-id:in-reply-to:references
 :mime-version:content-transfer-encoding; s=fm3; bh=HOUie2rxBe1dn
 6llHLdYXuDJWbxU4mUYJaKHurIvhJE=; b=e9bADTmH67J3LUAMCsvdXouD827qk
 NjqkfISlJpaPiQwQpelhIGwlexXAKPa/YtGIL5j/7eBgsm5KfY/jEF7fWO65plr/
 BrpTqzJPC2kq5xZLXYrpVdsNkJ4mhrugf8CvT54YErH2otxlOSYSuEiaRz9foCd8
 miB5cv5OkamZ5cNhZTxAdhjPKHaA3XwuApLsiHyezhYdNXbTX2DNeoDt74dOYCgU
 jpXbbvRUMRJ+ivnflGuUGuH9cb/1Hb2TEGLq4kb26dtGHnGaaPOL0O6OOK3ca4sp
 tqylvKtl0JOfHM/rhYPrHPu/ooxaAcPkPryao+UJliaMB8oNDg4SSYl6w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:content-transfer-encoding:date:from
 :in-reply-to:message-id:mime-version:references:subject:to
 :x-me-proxy:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
 fm2; bh=HOUie2rxBe1dn6llHLdYXuDJWbxU4mUYJaKHurIvhJE=; b=xMal49Xa
 swX9EuDkjygF0fNEA6CpJvDTbMKye4wl1P2v4fjCj1vz5jlBzrnwwN6PUmBYHnGx
 ASF9dKNxbEzWLAJebEyt0yNyRsYsqyc+HQpY8Lt011u3tOX0HOdnatVMbt394Xbk
 ZgaqPygXhzL8lzwOf34H9ZU2sVOSBC5T+TqxDOmhBgWzkSUtgq5+m75rTM+7X96z
 qYfo/KqitiJtQpwhQaG8fXsB+zmFZASwbnDn2KxPXObGz4unYJ/d4ccIgwqJece7
 k+s+mGOePZztS9U6AsC/IEQufOTG6b258iqKRhO0jT2qYSthReltuIoSYn2TVuZU
 eg2PICQofa5J1w==
X-ME-Sender: <xms:OCI8XjfgxIR3YQt8UmDxHlnE7-N4NmQOcxsjuBGGsDQuQZFMroDtfg>
X-ME-Proxy-Cause: gggruggvucftvghtrhhoucdtuddrgedugedrheefgdeigecutefuodetggdotefrodftvf
 curfhrohhfihhlvgemucfhrghsthforghilhdpqfgfvfdpuffrtefokffrpgfnqfghnecu
 uegrihhlohhuthemuceftddtnecusecvtfgvtghiphhivghnthhsucdlqddutddtmdenuc
 fjughrpefhvffufffkofgjfhgggfestdekredtredttdenucfhrhhomheprfgrthhrihgt
 khcuufhtvghinhhhrghrughtuceophhssehpkhhsrdhimheqnecukfhppeejjedrudekfe
 drudekfedruddvnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehmrghilhhf
 rhhomhepphhssehpkhhsrdhimh
X-ME-Proxy: <xmx:OCI8XtfWHW_QE4twwYHf9YztnPuGkX5Ful30G5XkYJ7WYhdS1Zs9xA>
 <xmx:OCI8XniQmGA9l6T74KF2RA_DAk3KY5C4SL7ELEIQSyptCNspV2Z0dg>
 <xmx:OCI8XpRcYIA6sokyc5tXWygXYKiCHHrzIOKNEK2JtN17eGunT1BbKw>
 <xmx:OCI8XuotO9efNCM0PDT-n2zi-eT5y0c47yqwTXBhLiNXD4YivUuPMg>
Received: from vm-mail (x4db7b70c.dyn.telefonica.de [77.183.183.12])
 by mail.messagingengine.com (Postfix) with ESMTPA id 65E643280063;
 Thu,  6 Feb 2020 09:27:04 -0500 (EST)
Received: from localhost (<unknown> [10.192.0.11])
 by vm-mail (OpenSMTPD) with ESMTPSA id 2a33f34f
 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO); 
 Thu, 6 Feb 2020 14:27:00 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 1/5] efi: Allocate half of available memory by default
Date: Thu,  6 Feb 2020 15:27:29 +0100
Message-Id: <53cdfdc2703c934d5f0c03130972eeae67fb4318.1580998938.git.ps@pks.im>
X-Mailer: git-send-email 2.25.0
In-Reply-To: <cover.1580998938.git.ps@pks.im>
References: <cover.1580998938.git.ps@pks.im>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
 [fuzzy]
X-Received-From: 66.111.4.25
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
X-List-Received-Date: Thu, 06 Feb 2020 14:27:10 -0000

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
2.25.0


