Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ehJSD-0003xq-QS
	for mharc-grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55503)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS9-0003tH-Tv
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS8-0003ho-8I
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:17 -0500
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:39594)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ehJS8-0003gM-0r
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:16 -0500
Received: by mail-wr0-x243.google.com with SMTP id f6so18375595wra.6
	for <grub-devel@gnu.org>; Thu, 01 Feb 2018 10:19:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=mng1MPrNw+VSuh/7UrbZgcOsLSYgcISJyfq/n7NahzE=;
	b=MCjAYYf9eLSLA+cdh+GQkqkxqdagZiZApV3+WAgVDSpMV/Elikn+cm55zsFGz5JOyW
	Ns3hK7Ls67DzeW0mLzBq98QhedGSjG+sql/6SKV4pdM4+CfiPY+UVKFVN8oooPk2DDo2
	/lX8HcBpDkBDJwv4IyaKM1f+yKgqZ7YaJBKPc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=mng1MPrNw+VSuh/7UrbZgcOsLSYgcISJyfq/n7NahzE=;
	b=NR0du6i5v3w5//5KA0QsWGo6ukrj2tP+FdJBUcGVmZDFnvaOsqy3xisiZugvIYJOEd
	zM1cTQoqlZj9Mykz+nfyMv8AlffAAyzP/hESf3eK9OtyGtUk22TbKMcC/hMPf0WiIY7z
	wB8umOegEGvG8BdZnXhe8CMV7hSxrveWY8BpS9ts7On6JmN5ScZvM3M4/MwEF8UaukKa
	hchOI1swiBnGQIqSi6WoTsGIsfveG+rifLcPGz3hS8iMHIlx4W4dJvX/Hk2dH7wuTyvv
	SXOZNxWYHkaZzd6v367hob9KIPiAVB+8AnE8a6iGA5P2pm8tJfKneBRy4optj/giNOy0
	jayQ==
X-Gm-Message-State: AKwxytdk/zEUqJuivvW2mZpIMFbBmbr7yMN2/aR9dsMRp00693OrzfvI
	V1iR9vgkxuBbdZjnuXGs/Mote+sTgyM=
X-Google-Smtp-Source: AH8x225/FIT49TCxjpFXwTVpvTN40FId2vEilSZ7umVoR5+1EzpCIwu5Y1P6QEuoEf2VvG1/hpAKAw==
X-Received: by 10.223.163.195 with SMTP id m3mr11395896wrb.90.1517509154874;
	Thu, 01 Feb 2018 10:19:14 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id b11sm163911wrf.23.2018.02.01.10.19.13
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 01 Feb 2018 10:19:13 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 09/10] commands/file: use definitions from arm/linux.h
Date: Thu,  1 Feb 2018 18:18:57 +0000
Message-Id: <20180201181858.1472-10-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180201181858.1472-1-leif.lindholm@linaro.org>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::243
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
X-List-Received-Date: Thu, 01 Feb 2018 18:19:19 -0000

Clean up code for matching IS_ARM slightly by making use of struct
linux_arm_kernel_header and GRUB_LINUX_ARM_MAGIC_SIGNATURE.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/commands/file.c | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
index 63c84499b..fad191202 100644
--- a/grub-core/commands/file.c
+++ b/grub-core/commands/file.c
@@ -27,6 +27,7 @@
 #include <grub/elf.h>
 #include <grub/xen_file.h>
 #include <grub/efi/pe32.h>
+#include <grub/arm/linux.h>
 #include <grub/i386/linux.h>
 #include <grub/xnu.h>
 #include <grub/machoload.h>
@@ -383,21 +384,18 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, char **args)
       }
     case IS_ARM_LINUX:
       {
-	grub_uint32_t sig, sig_pi;
-	if (grub_file_read (file, &sig_pi, 4) != 4)
+	struct linux_arm_kernel_header lh;
+	if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
 	  break;
 	/* Raspberry pi.  */
-	if (sig_pi == grub_cpu_to_le32_compile_time (0xea000006))
+	if (lh.code0 == grub_cpu_to_le32_compile_time (0xea000006))
 	  {
 	    ret = 1;
 	    break;
 	  }
 
-	if (grub_file_seek (file, 0x24) == (grub_size_t) -1)
-	  break;
-	if (grub_file_read (file, &sig, 4) != 4)
-	  break;
-	if (sig == grub_cpu_to_le32_compile_time (0x016f2818))
+	if (lh.magic ==
+	    grub_cpu_to_le32_compile_time (GRUB_LINUX_ARM_MAGIC_SIGNATURE))
 	  {
 	    ret = 1;
 	    break;
-- 
2.11.0


