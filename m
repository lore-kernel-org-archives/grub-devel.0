Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fXUs0-0002rl-QC
	for mharc-grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:40 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40074)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fXUry-0002pJ-KH
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fXUrw-0000Ah-Gp
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:38 -0400
Received: from mail-wr0-x22d.google.com ([2a00:1450:400c:c0c::22d]:34357)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fXUrw-0000AD-AT
	for grub-devel@gnu.org; Mon, 25 Jun 2018 13:01:36 -0400
Received: by mail-wr0-x22d.google.com with SMTP id a12-v6so14439687wro.1
	for <grub-devel@gnu.org>; Mon, 25 Jun 2018 10:01:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=m735bKUcG5yKa2w+4dppIpkX/F3vkB7bRwHZ/6lQ0Ys=;
	b=W5dvjoatC3Cv6ce0IGEkXxPLBhbg81FDglwzY2+EuNt3i+x71wM+k4s/ZVsg5mDpfI
	T1Ka4vvkaZ+VQm/zPmMm/uIe9OEar6fQP2OwhjKj+cJQ/lZW7dxLRMU+Cwk4S4dL/w/1
	6/MAYQTBK7CwYPvWyb2hST2vdDk7r0kEBK6uw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=m735bKUcG5yKa2w+4dppIpkX/F3vkB7bRwHZ/6lQ0Ys=;
	b=Yl1rP2m5YprA2BXJOVoJ1msCYWLmsh79imSNyf03gSj00Il/EYdn+2L9I/GOra6Lw5
	k8O2fByLbkWNcYFWh4FQuIbGef3h8vmkzJxfKsXWZSBEYwcZUT/yV23uplVqB53oUJgv
	tWxyi1eecTkLQGI20l0KqFNvOaQS4bBhIT6n1yx/Kwh1ernJfE75LL60lwv3NrK/i6xk
	+a6FkP2xtrAfmZbOy6UgbvMh+Kk+6lcGftnnuARQ5qeBEjqEyjZSNcHrou+2mnAsGjf5
	r5XzXvUJkFdI01dqSPIsb06dbYb2kgRUv3kZEeiJg1dXHcxJJ++7ERALYxEtShBCCJMG
	A3tw==
X-Gm-Message-State: APt69E1R5yekBbDX7E0ylUQKWbgTTeKcw2vMKEisNklirDenf0Xv1NjR
	++RmQUb9rnc2ehNqPiyCBjPOOolJRQY=
X-Google-Smtp-Source: AAOMgpe/LrusX3yORqBBCmE7S/xNc8PTzQn0Dj60OsRIEIt7b+Ag7D9jkttZlyUF06O5f1PjMuDFeA==
X-Received: by 2002:adf:f3d2:: with SMTP id
	g18-v6mr795187wrp.279.1529946094993; 
	Mon, 25 Jun 2018 10:01:34 -0700 (PDT)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id
	m58-v6sm23881459wrf.61.2018.06.25.10.01.33
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Mon, 25 Jun 2018 10:01:33 -0700 (PDT)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH 2/2] commands/file: use definitions from arm64/linux.h
Date: Mon, 25 Jun 2018 18:01:29 +0100
Message-Id: <20180625170129.23106-3-leif.lindholm@linaro.org>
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
X-List-Received-Date: Mon, 25 Jun 2018 17:01:39 -0000

Clean up code for matching IS_ARM64 slightly by making use of struct
linux_arm_kernel_header and GRUB_LINUX_ARM64_MAGIC_SIGNATURE.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/commands/file.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/grub-core/commands/file.c b/grub-core/commands/file.c
index b0fb524b3..6dbb43f0d 100644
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


