Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ehJSC-0003wY-Vl
	for mharc-grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:21 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55518)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJSA-0003tv-GK
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ehJS9-0003lM-LR
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:18 -0500
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:46581)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ehJS9-0003j9-Es
	for grub-devel@gnu.org; Thu, 01 Feb 2018 13:19:17 -0500
Received: by mail-wr0-x243.google.com with SMTP id g21so20008561wrb.13
	for <grub-devel@gnu.org>; Thu, 01 Feb 2018 10:19:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=VAgx3yqpan9OWo9pRjqLIQ66rzVYgsdPC4rUXzojcQA=;
	b=DyfkevZn2TSc1gkJ+if6V+5cFUtLbcDYjhjvqPAB9bf5t0AMP2lHAQGFMwYVVMP9os
	90k8irTMCttahjlnNIMNPz3Uu1z3BB3YNITgTwgQd43OFx66fjzYPnNeCgB8aOVqXWWv
	bTF9WnSqS06T+ACTtzXNSg8ETPW3MUMh7+MEk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=VAgx3yqpan9OWo9pRjqLIQ66rzVYgsdPC4rUXzojcQA=;
	b=LWYfjfx+UsYPldSIZaNmzxuOR5RkA1ImYKEB8gFsbkZMvNSQTFNFYeFyfGTVjZtPVY
	bpIyzU9eVQtYDdo+0gaZ7Cx5V20ZmTg6X/LnTwvIdNCt71irkCwQGuWuCMxe/oHjogWL
	LKzwYi5QNHlE2pfc4o35X+Kz6KSq9+fCp747fmtI3yZ/6CUL4qxI0DADFksAUiBN7txI
	Gfm89jDon4+67hMaLriAZcwskmw1Xufk3u4y1oR/m1byixJ6DqJ9Wb22ZsTPBf6TBOYK
	Qe3eGu1b7JBpVwrBDJJv9tnDF+jONDt5x/dUft2alvvvB47YYU9bcHdKvj6mj8m9cILF
	B/ow==
X-Gm-Message-State: AKwxytfcWx2f8agy/TLDQgRKPeNf03Q0taOv0EGWKh4CJ4RGoDLpE9SN
	pT4MSZBlyR1oUKgXuSBFdZmQ4Yb9/Y8=
X-Google-Smtp-Source: AH8x224DAjiFeYcDFWOOAokFZGQnd+9ucQuWgIRXmFEmyFrad+bCnmeEkGEpRxK/6uS+qSxhhqiy4Q==
X-Received: by 10.223.153.240 with SMTP id y103mr16515284wrb.36.1517509156252; 
	Thu, 01 Feb 2018 10:19:16 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92316-cmbg19-2-0-cust118.5-4.cable.virginm.net. [82.12.0.119])
	by smtp.gmail.com with ESMTPSA id b11sm163911wrf.23.2018.02.01.10.19.14
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Thu, 01 Feb 2018 10:19:15 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 10/10] commands/file: use definitions from arm64/linux.h
Date: Thu,  1 Feb 2018 18:18:58 +0000
Message-Id: <20180201181858.1472-11-leif.lindholm@linaro.org>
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

Clean up code for matching IS_ARM64 slightly by making use of struct
linux_arm_kernel_header and GRUB_LINUX_ARM64_MAGIC_SIGNATURE.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/commands/file.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
index fad191202..dd729a8a8 100644
--- a/grub-core/commands/file.c
+++ b/grub-core/commands/file.c
@@ -28,6 +28,7 @@
 #include <grub/xen_file.h>
 #include <grub/efi/pe32.h>
 #include <grub/arm/linux.h>
+#include <grub/arm64/linux.h>
 #include <grub/i386/linux.h>
 #include <grub/xnu.h>
 #include <grub/machoload.h>
@@ -404,13 +405,13 @@ grub_cmd_file (grub_extcmd_context_t ctxt, int argc, char **args)
       }
     case IS_ARM64_LINUX:
       {
-	grub_uint32_t sig;
+	struct linux_arm64_kernel_header lh;
 
-	if (grub_file_seek (file, 0x38) == (grub_size_t) -1)
-	  break;
-	if (grub_file_read (file, &sig, 4) != 4)
+	if (grub_file_read (file, &lh, sizeof (lh)) != sizeof (lh))
 	  break;
-	if (sig == grub_cpu_to_le32_compile_time (0x644d5241))
+
+	if (lh.magic ==
+	    grub_cpu_to_le32_compile_time (GRUB_LINUX_ARM64_MAGIC_SIGNATURE))
 	  {
 	    ret = 1;
 	    break;
-- 
2.11.0


