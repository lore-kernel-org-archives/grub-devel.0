Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN0r0-0000m8-DP
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41197)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qx-0000jd-4R
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qw-0004t2-2E
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:30 -0500
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:51675)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gN0qu-0004rX-5v
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:29 -0500
Received: by mail-wm1-x342.google.com with SMTP id w7-v6so16560078wmc.1
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 11:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=AhOBDkzr+kKrHwpbikobvBmHmhSF7Xc/JeJYP1+vQkU=;
	b=NNC3MIC4UdIk/FP1P9ma7Qv2ez6Biqo6eBylQwnaSPb+1FzKLYXDuE1HscaBvoRnEV
	VLkjqYseFD4ftzly+nbipcwYI3MEiwxBEYXrQKNg4YI9YEuwqFvYynCH0k6i22O0IIbm
	E5vJmhEsjk8CiuQClew0Vz9fZuqTghtWXLujk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=AhOBDkzr+kKrHwpbikobvBmHmhSF7Xc/JeJYP1+vQkU=;
	b=g+tERaoyv2ATerlNCZ4CbWIpNuR5rN4PQhtcLaJrxlXdFg70wni1CdE25uB4jPiqBR
	UxhApu1DixBgGXfTT/KNGzj9Hin1apNldCKrM0QpMG6IB1T8XhtPRIPzvc3aAUGn9rpj
	WL8vS6FSRuliz1AVXDRjEdrARQ+xyuZ23Yn9Lls80D7AHrL7vTJln72lVy+3ryj48/nT
	Su3UXQctQVchfe3fk71sQLGzcNGrr3fdYfoKIX2CPCJywAG4Bm/bNWAhjBMzDEGqpNfV
	t23Enp1iH1ct72FVdM+jLgc6kPMzv2o0pxDIZpKebTU7z6Ti81tiSU6F5SgGk4YZZhlb
	ZAfQ==
X-Gm-Message-State: AGRZ1gLTzSAsDfcE4TmnPvUBTVkqAjInX3Qh+/iw5w+VrAtP1GggRgWI
	rmjoRGFF8XJlW5uVPGGjt5Y/I6qHQy1vYQ==
X-Google-Smtp-Source: AJdET5cgk28bsP+FgyqUpCBUzrpyVSUmOkeEw4f+ueWsO9uBM4wtu8NQYqZnEa9HiFZWJao0gjrMCA==
X-Received: by 2002:a7b:ca53:: with SMTP id
	m19-v6mr2940371wml.47.1542223765737; 
	Wed, 14 Nov 2018 11:29:25 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id 127sm6260278wmb.4.2018.11.14.11.29.24
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 14 Nov 2018 11:29:24 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: [PATCH 3/5] loader/efi/fdt.c: fixup grub_file_open call
Date: Wed, 14 Nov 2018 19:29:17 +0000
Message-Id: <20181114192919.24655-4-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20181114192919.24655-1-leif.lindholm@linaro.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Wed, 14 Nov 2018 19:29:31 -0000

The verifiers framework changed the api of grub_file_open, but did not
fix up all users. Add the file type GRUB_FILE_TYPE_DEVICE_TREE_IMAGE
to the "devicetree" command handler call.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/efi/fdt.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/grub-core/loader/efi/fdt.c b/grub-core/loader/efi/fdt.c
index a4c6e8036..a18ca8ccb 100644
--- a/grub-core/loader/efi/fdt.c
+++ b/grub-core/loader/efi/fdt.c
@@ -123,7 +123,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__ ((unused)),
       return GRUB_ERR_NONE;
     }
 
-  dtb = grub_file_open (argv[0]);
+  dtb = grub_file_open (argv[0], GRUB_FILE_TYPE_DEVICE_TREE_IMAGE);
   if (!dtb)
     goto out;
 
-- 
2.11.0


