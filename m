Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ehJSL-00043a-Gi
	for mharc-grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55526)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJSA-0003u4-LU
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS6-0003f0-Q9
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:18 -0500
Received: from mail-wr0-x241.google.com ([2a00:1450:400c:c0c::241]:41792)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ehJS6-0003d2-Jo
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:14 -0500
Received: by mail-wr0-x241.google.com with SMTP id v15so20022606wrb.8
	for <grub-devel@gnu.org>; Thu, 01 Feb 2018 10:19:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=qXO1p/h5ZR0VKc/lR0DYW4tPwlPdukreY46jZ9hKKEE=;
	b=DnO1Y0qhN1rp8dRgcr9SmLtL/l9rNp8YlgW7T/K5vqAYsvUCvt4unwZND/w6IS6u3u
	IXNcm6eloChKroPW4B7WX24yE+lpw/rDXAyg+owzJm+0zoZR5g7DbYe48Mn2kYXmaa36
	FUZUkIK7bo0EQFfQUmAaDis/29SFJ0g7UYPmw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=qXO1p/h5ZR0VKc/lR0DYW4tPwlPdukreY46jZ9hKKEE=;
	b=FB9zOjIGU3PvN2i9rFMGlgNssOjZHmCLfGaRNjXi9cudUSDjInCEI7zcrPlvjHLsx5
	SrRVZny13c0wm33kThXnvjcAPtCHXmEb5V2g/rIwEE4hTIi8PzEux+AZkS4puQokOmYY
	iX35X+eCoqnRtpAKP4PF38BUIpUkj1RZ7FimPmPj1m9reen8xjsNGRxA7MTcQSp1SMUZ
	K56bsynTu7i8ONjOkxbwpdCQoXBFY0t3wsXoPvaD1an4Irwhb5/JCSq3S8d54vMWY+3i
	uCBY0ugJhh0TTAroWMXMH4vs4D1v7MiB4hAYnZQIoqMPLyqAsoNbY7wpkP2MBeEwNpg8
	BFqQ==
X-Gm-Message-State: AKwxyteK0jqMy2YyHW5DxueTE9xPxpp+i1hDGKf07bbtmIZ61VD/cBnH
	VrtXrHX2kgAEaInPEyC+N4EKPV8HCso=
X-Google-Smtp-Source: AH8x2244h/3JV57Z1MTZ/dMxkCnX7tCSBKpc9qPlf/N+s5k8merjGbitugn+mxOZTM29gXGaXwCPfQ==
X-Received: by 10.223.157.200 with SMTP id q8mr7052766wre.205.1517509153357;
	Thu, 01 Feb 2018 10:19:13 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id b11sm163911wrf.23.2018.02.01.10.19.11
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 01 Feb 2018 10:19:11 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 08/10] arm: make linux.h safe to include for non-native builds
Date: Thu,  1 Feb 2018 18:18:56 +0000
Message-Id: <20180201181858.1472-9-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180201181858.1472-1-leif.lindholm@linaro.org>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::241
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
X-List-Received-Date: Thu, 01 Feb 2018 18:19:26 -0000

<grub/machine/loader.h> (for machine arm/efi) and
<grub/machine/kernel.h> (for machine arm/coreboot) will not always
resolve (and will likely not be valid to) if pulled in when building
non-native commands, such as host tools or the "file" command.
So explicitly include them with their expanded pathnames.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 include/grub/arm/linux.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
index 64dd3173c..cceb9c4a9 100644
--- a/include/grub/arm/linux.h
+++ b/include/grub/arm/linux.h
@@ -43,7 +43,7 @@ struct linux_arm_kernel_header {
 # define grub_arm_firmware_get_machine_type grub_uboot_get_machine_type
 #elif defined GRUB_MACHINE_EFI
 # include <grub/efi/efi.h>
-# include <grub/machine/loader.h>
+# include <grub/arm/efi/loader.h>
 /* On UEFI platforms - load the images at the lowest available address not
    less than *_PHYS_OFFSET from the first available memory location. */
 # define LINUX_PHYS_OFFSET        (0x00008000)
@@ -57,7 +57,7 @@ grub_arm_firmware_get_machine_type (void)
 }
 #elif defined (GRUB_MACHINE_COREBOOT)
 #include <grub/fdtbus.h>
-#include <grub/machine/kernel.h>
+#include <grub/arm/coreboot/kernel.h>
 # define LINUX_ADDRESS        (start_of_ram + 0x8000)
 # define LINUX_INITRD_ADDRESS (start_of_ram + 0x02000000)
 # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
-- 
2.11.0


