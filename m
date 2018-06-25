Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fXUry-0002pE-JU
	for mharc-grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:38 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40056)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fXUrw-0002nL-RZ
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fXUru-00009q-W9
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:36 -0400
Received: from mail-wr0-x22d.google.com ([2a00:1450:400c:c0c::22d]:41978)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fXUru-00009Q-Ok
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:34 -0400
Received: by mail-wr0-x22d.google.com with SMTP id h10-v6so14404035wrq.8
	for <grub-devel@gnu.org>; Mon, 25 Jun 2018 10:01:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=mkotTZ4KCtIRGED59CqXREq9kOxkR2zKzSgPtFOo+E4=;
	b=QdI5LoEVZUOH/qb14ErUZ+nApLrsJsaElv8j1j6QXJjXhFkUH6DccOkTZW31V9vVmA
	Lpb2hsUYm+MBP6yt2b9Xx1OJAsMRYXeuPCuep4ab61GZWsu4nsT2t9VZOI/mm2Q6oK26
	GuNhlsoQFPKDwDMv+HIh3U081cTNa4IJQKIsg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=mkotTZ4KCtIRGED59CqXREq9kOxkR2zKzSgPtFOo+E4=;
	b=BgJwLsWxoM82giFMUPscOuGXcpOpNkXchXT6MeX8biSXjYVmv7JtUg+K+W9G1ZKk0z
	pjAm/TSSFs40j7GN+PYjgrTt+X1y0PUjeACg75ZKR6LG4l+fppjfJkrZldrEE/nnC3SE
	4NOsDm44oi0r8lXyntq7wMcIlmYy5EtQBydyQQPWse44XdoMaEwqievMbEeQqXbyctAv
	i4930TmSb/SyCCZV7N4QKHbCEvtLOFr/YjOGDlmTHgRiwFseQSpL0hlNKvcpQVvt0m3j
	u6KRwrZXKi2sOjsATWeZ+QO6c8UWD2ucsewKzzqoySD8cSHIc/emOZFToK0E4i9nk6Wy
	NdBw==
X-Gm-Message-State: APt69E2Ld1weGLANSYWnUzyWgzi8+ePyzXXSRjL8aishuF6Wj0fB0i2V
	q02uniSEohuPZQ+vdYOsnvMPrjcrdDU=
X-Google-Smtp-Source: AAOMgpd8HypG+l1wn74mV/LCJ7rsNH2x2UbSzu+8YMbSj50FeuRTS0gIi0hGeAMi6meCEHRMPpTcgA==
X-Received: by 2002:adf:af27:: with SMTP id
	z36-v6mr2319288wrc.59.1529946093272; 
	Mon, 25 Jun 2018 10:01:33 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	m58-v6sm23881459wrf.61.2018.06.25.10.01.31
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 25 Jun 2018 10:01:32 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 1/2] commands/file: use definitions from arm/linux.h
Date: Mon, 25 Jun 2018 18:01:28 +0100
Message-Id: <20180625170129.23106-2-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20180625170129.23106-1-leif.lindholm@linaro.org>
References: <20180625170129.23106-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::22d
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
X-List-Received-Date: Mon, 25 Jun 2018 17:01:38 -0000

Clean up code for matching IS_ARM slightly by making use of struct
linux_arm_kernel_header and GRUB_LINUX_ARM_MAGIC_SIGNATURE.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/commands/file.c | 16 +++++++---------
 1 file changed, 7 insertions(+), 9 deletions(-)

diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
index 63c84499b..b0fb524b3 100644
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
-	/* Raspberry pi.  */
-	if (sig_pi == grub_cpu_to_le32_compile_time (0xea000006))
+	/* Short forward branch in A32 state (for Raspberry pi kernels).  */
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


