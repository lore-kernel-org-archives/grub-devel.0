Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciqN4-0004xP-6B
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36749)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ciqN1-0004ui-ED
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ciqN0-0004b0-Lt
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:47 -0500
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:36081)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ciqN0-0004af-F9
	for grub-devel@gnu.org; Tue, 28 Feb 2017 17:35:46 -0500
Received: by mail-wm0-x22f.google.com with SMTP id v77so96291366wmv.1
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 14:35:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=k40hvaiiAPb9KtxKtSUVxyRM1mHccocC4rK6H4oUbnw=;
	b=Kz6Guc/nWDJoDdrW3RBMdonVTUezBVaiuvWSF8aYuZBZaYjvGrOGCyCuGNF/Z0O4CR
	Fd7zOka3MPBR+Kuldsg4/qjxahK2gtuYoTgyj5SgkbY+2YvXYTYfXpuOOrm0IbZSpIJm
	zKa6gEpFyDrlHXXXC91xyrWm898/9KEvpSbnA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=k40hvaiiAPb9KtxKtSUVxyRM1mHccocC4rK6H4oUbnw=;
	b=amDXYOlzeUJG6qokunKQTPlCdqODSeXJpVtBMz7VOrk5QAvDgQlTeD+ItMOGlEOL90
	XMm4YUw5uStd5ZMNtpjATj/nJ7a09/pZ3k6aeu6CtDur+fXV9rYh+N17AH5lrcJp3W4e
	C0UnW5KWsaQESBDps49WDa+r1FGDVjTnLkaICYVp0torJmoG7UCkd3iWgUzr2tu+n7M/
	yCjaU9CvNItxBc1vEPs0AYhltgbHIorFb7sxnpVx8252kN2E7VOOfckMbWa4POAzB8Qu
	6FbPP98VREN1o+y210yvTwkMX/4ZKxjx6yj5BcK+9C6HOdiiEl/3BvXxWV9jVDlCRacC
	Vvug==
X-Gm-Message-State: AMke39k5MVwfPVhl8DOEscMx3qGfTDgaL5SDF23VQeVr/bDJBFWj1tJ8M73HUl956guIGlJM
X-Received: by 10.28.215.138 with SMTP id o132mr627316wmg.41.1488321345520;
	Tue, 28 Feb 2017 14:35:45 -0800 (PST)
Received: from mohikan.hemma.eciton.net ([2a01:348:6:8735:e23f:49ff:fe6d:9d26])
	by smtp.gmail.com with ESMTPSA id 40sm4043391wry.22.2017.02.28.14.35.44
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 28 Feb 2017 14:35:44 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Alexander Graf <agraf@suse.de>, ard.biesheuvel@linaro.org,
	Gerd Hoffmann <kraxel@redhat.com>, Laszlo Ersek <lersek@redhat.com>
Subject: [PATCH 7/7] efi: change heap allocation type to GRUB_EFI_LOADER_CODE
Date: Tue, 28 Feb 2017 22:35:37 +0000
Message-Id: <20170228223537.9685-8-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170228223537.9685-1-leif.lindholm@linaro.org>
References: <20170228223537.9685-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Tue, 28 Feb 2017 22:35:48 -0000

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


