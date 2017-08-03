Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddD1j-0000Kw-Dx
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45733)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1f-0000Fw-NT
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ddD1e-0004B3-Go
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:43 -0400
Received: from mail-wr0-x234.google.com ([2a00:1450:400c:c0c::234]:38104)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ddD1e-00049u-6n
	for grub-devel@gnu.org; Thu, 03 Aug 2017 06:06:42 -0400
Received: by mail-wr0-x234.google.com with SMTP id f21so3672497wrf.5
	for <grub-devel@gnu.org>; Thu, 03 Aug 2017 03:06:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=CR11G9RTvme4c2Zf6y1HZTKvjrS3Hybar674t0v+DX0=;
	b=cLLpde98Mv70onaA9rCCuEhSDHq6a/Hi7sUY8W4b85eIUfqqAWwohJHUwjW3wrWLst
	BOeviCU3IkF81bONl2HbnfkaJ20LfBjXDQ/Y9P7Cv5ieQmwzf9tWeR1c0DsbSQYeyRCw
	5AzAbMxaM517UpbYR8ZI+5Np8eVu884svxMow=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=CR11G9RTvme4c2Zf6y1HZTKvjrS3Hybar674t0v+DX0=;
	b=mFd23Fv/blSyU9zDvNYSuXI5V2bM0SnlBUTRzfhd/xHIYRw/ITHm/OY0J0u9gQ/D/U
	tU4kKZXykzaY7o2b+mtHstnulkskxVMEI14Y7211G6tjqZiQ7juiOTca4kkaSLV+cMR6
	+iQVs8IeqyqQ3nmWqwqE12HGx2uuD99ZUtwnPftjVsFJ77m34ubm2aL3rjCCI56nK5bB
	ZdgVh6YJMS1T6yPaIf4gCNy95LIBd2y6tmQkgM4QTPAr1JOG6VwUTPFZIKtuF96oy7xX
	xgkdrjTWOPHUlGEeZz5kWm98VBUMJtJEtk6PBn+7MJkgYKbDHum5ym9dFFcN1b6uxBZo
	TC3g==
X-Gm-Message-State: AIVw110za7bQnVFQLOfPbD+HxiPnW1ukYiqtcWsg+LW1EMPEm4EF1liX
	Wn9X7fqFFrSpeydqIUe9uA==
X-Received: by 10.223.176.247 with SMTP id j52mr859509wra.192.1501754801037;
	Thu, 03 Aug 2017 03:06:41 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id e5sm2274543wre.24.2017.08.03.03.06.40
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 03 Aug 2017 03:06:40 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: [PATCH v2 07/14] efi: Add GRUB_PE32_MAGIC definition
Date: Thu,  3 Aug 2017 11:04:25 +0100
Message-Id: <20170803100432.29913-8-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20170803100432.29913-1-leif.lindholm@linaro.org>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::234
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
X-List-Received-Date: Thu, 03 Aug 2017 10:06:44 -0000

Add a generic GRUB_PE32_MAGIC definition for the PE 'MZ' tag and delete
the existing one in arm64/linux.h.

Update arm64 Linux loader to use this new definition.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/arm64/linux.c | 2 +-
 include/grub/arm64/linux.h     | 2 --
 include/grub/efi/pe32.h        | 2 ++
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index cac94d53d..57ee43fac 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -53,7 +53,7 @@ grub_arm64_uefi_check_image (struct grub_arm64_linux_kernel_header * lh)
   if (lh->magic != GRUB_ARM64_LINUX_MAGIC)
     return grub_error(GRUB_ERR_BAD_OS, "invalid magic number");
 
-  if ((lh->code0 & 0xffff) != GRUB_EFI_PE_MAGIC)
+  if ((lh->code0 & 0xffff) != GRUB_PE32_MAGIC)
     return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
 		       N_("plain image kernel not supported - rebuild with CONFIG_(U)EFI_STUB enabled"));
 
diff --git a/include/grub/arm64/linux.h b/include/grub/arm64/linux.h
index 1ea23696e..a981df5d1 100644
--- a/include/grub/arm64/linux.h
+++ b/include/grub/arm64/linux.h
@@ -23,8 +23,6 @@
 
 #define GRUB_ARM64_LINUX_MAGIC 0x644d5241 /* 'ARM\x64' */
 
-#define GRUB_EFI_PE_MAGIC	0x5A4D
-
 /* From linux/Documentation/arm64/booting.txt */
 struct grub_arm64_linux_kernel_header
 {
diff --git a/include/grub/efi/pe32.h b/include/grub/efi/pe32.h
index f79c36c02..7d44732d2 100644
--- a/include/grub/efi/pe32.h
+++ b/include/grub/efi/pe32.h
@@ -45,6 +45,8 @@
 
 #define GRUB_PE32_MSDOS_STUB_SIZE	0x80
 
+#define GRUB_PE32_MAGIC			0x5a4d
+
 /* According to the spec, the minimal alignment is 512 bytes...
    But some examples (such as EFI drivers in the Intel
    Sample Implementation) use 32 bytes (0x20) instead, and it seems
-- 
2.11.0


