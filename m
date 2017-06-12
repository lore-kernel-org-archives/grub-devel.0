Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dKQl4-00010R-KO
	for mharc-grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:58 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58283)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dKQl2-0000yZ-NT
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dKQl2-0000wU-0h
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:56 -0400
Received: from mail-wr0-x231.google.com ([2a00:1450:400c:c0c::231]:34117)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dKQl1-0000w8-Kt
	for grub-devel@gnu.org; Mon, 12 Jun 2017 10:55:55 -0400
Received: by mail-wr0-x231.google.com with SMTP id g76so98960973wrd.1
	for <grub-devel@gnu.org>; Mon, 12 Jun 2017 07:55:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=k40hvaiiAPb9KtxKtSUVxyRM1mHccocC4rK6H4oUbnw=;
	b=Be0pDOLWyxaDJhqikeByrZN/OiS/thFX8N8ujt4R9hOq/CERnPzk3e4wK3YPV3/aJV
	Hr5yOZDAbBXLdBhZZ1LO6NvNHF8MQ/ALQn8uvkgP2hJAaFgfJtghZqhFVbo0ERyNTI7n
	iNwlzb94dlzFXCNDD2LZhMMGFZ8beZT0knC+I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=k40hvaiiAPb9KtxKtSUVxyRM1mHccocC4rK6H4oUbnw=;
	b=b0paLnROPUbyPl2QfAiMlFCGLB6oF1A5oWmbH9lULF/MGx1GFD4myFh8lnx7O/XafX
	TZFUViFsJZDmKuL9DPRQ6cKkExS44OrXg4PpZLeYIseIMEQF71/eOiyZvg3p10Oa9rpM
	spFX9y4EnSwl216UXQWWJWWKkinoKsBBHVjFiYOBS434/sRNVH18977rHUhSuguj36wF
	Fc32KKOmBnrTppfwOPjazVSaEXae/WJAeWCVMTBekcaa/6o6OQsyvb2PCBWvFue8ipd0
	ler0FUBjB+QuXeselrs6D/Fd11Vu8mKH+yTRswHrnkYqGOgtvi2MOQD413z2Ke7KVTNg
	oilQ==
X-Gm-Message-State: AODbwcAhsF0gJFlrx0WeE/hdnxA9+YjJzZacK5mB6U8Py1SNooLytmMA
	yOhWtIoOrzetJs8GyZfIbw==
X-Received: by 10.223.162.156 with SMTP id s28mr8613653wra.97.1497279350197;
	Mon, 12 Jun 2017 07:55:50 -0700 (PDT)
Received: from mohikan.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id s140sm7722wmd.1.2017.06.12.07.55.49
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 12 Jun 2017 07:55:49 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: agraf@suse.de, kraxel@redhat.com, lersek@redhat.com,
	ard.biesheuvel@linaro.org
Subject: [PATCH 7/7] efi: change heap allocation type to GRUB_EFI_LOADER_CODE
Date: Mon, 12 Jun 2017 15:53:41 +0100
Message-Id: <20170612145341.3351-8-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170612145341.3351-1-leif.lindholm@linaro.org>
References: <20170612145341.3351-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::231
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
X-List-Received-Date: Mon, 12 Jun 2017 14:55:57 -0000

With upcoming changes to EDK2, allocations of type EFI_LOADER_DATA may
not return regions with execute ability. Since modules are loaded onto
the heap, change the heap allocation type to GRUB_EFI_LOADER_CODE in
order to permit execution on systems with this feature enabled.

Closes: 50420

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/kern/efi/mm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/efi/mm.c b/grub-core/kern/efi/mm.c
index 7b1763bc5..f27a48e68 100644
--- a/grub-core/kern/efi/mm.c
+++ b/grub-core/kern/efi/mm.c
@@ -404,7 +404,9 @@ add_memory_regions (grub_efi_memory_descriptor_t *memory_map,
 	  pages = required_pages;
 	}
 
-      addr = grub_efi_allocate_pages (start, pages);
+      addr = grub_efi_allocate_pages_real (start, pages,
+					   GRUB_EFI_ALLOCATE_ADDRESS,
+					   GRUB_EFI_LOADER_CODE);
       if (! addr)
 	grub_fatal ("cannot allocate conventional memory %p with %u pages",
 		    (void *) ((grub_addr_t) start),
-- 
2.11.0


