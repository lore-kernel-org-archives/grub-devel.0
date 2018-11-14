Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN0r0-0000ld-25
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41215)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qx-0000jn-LT
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qw-0004tj-JN
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:31 -0500
Received: from mail-wm1-x343.google.com ([2a00:1450:4864:20::343]:54416)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gN0qw-0004sW-1F
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:30 -0500
Received: by mail-wm1-x343.google.com with SMTP id r63-v6so16650944wma.4
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 11:29:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=nQ0RyAh6reTTfG8KaLQwP+s/j4BfTHpNGJi34ZJAQpA=;
	b=Akc8iwKuoZmTMCjKKKuOwEKWXTS3tdLHoiTI8SHOm6Eg/Xa5KW8xOMY686TXzex5qw
	u+CNg61zdEBc8mORhH/Y4Ph86il2mQ2JT/BM4r3OsK/jrDygq+aAhJFV+bpPitOXOsHL
	YeeWK2GQ5V5k9Zj24A+BwskRHobccbH6uuXGI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=nQ0RyAh6reTTfG8KaLQwP+s/j4BfTHpNGJi34ZJAQpA=;
	b=tIb73vqamWeRlg8RRS4Am4iqXGUgeME/BLR59mY2F+GE1HBI3x/Im4ca0//1awkuXe
	o1NBLEI7QG/5mOKAJ5CzTNx6gU+UITJcb5WOR3XpAC2T3caCBxC9sgCVSl+JZIbLSfu8
	a82TKV/P9cTnvvTFptn7Z/IQM22gNz/yxifBxqLksPWzmAWeEWLU4AlF7Ab/PI4/Ezcj
	yTKX5vJJPfeT713E0a56K1Mj5kmsZ45CD96WsF2BmWVg6pkyiyV+b+Zg7qYwxvc3mZqv
	LyQ518JtxnsHmB34Tk4nU2faq+55qfvDQLfqulhtL09mA6CqlvSRprBzk81MHjgibGzG
	Qnqw==
X-Gm-Message-State: AGRZ1gLinyl3eXsuPZc0L3Gv+AkAnNxLljYas5iPh8VMqacKZo/7dp2B
	yhahJn6IPN+mne9Ivq/NZJ4CVTKuBfuWIw==
X-Google-Smtp-Source: AJdET5dM01lCkYk0I72thiDPBuGf3vAps8vK4jHL4eX/InKf61TAPueCcP/Vctk4ks5aOzzzaDl26g==
X-Received: by 2002:a1c:9b4b:: with SMTP id
	d72-v6mr2946787wme.72.1542223768476; 
	Wed, 14 Nov 2018 11:29:28 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id 127sm6260278wmb.4.2018.11.14.11.29.27
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 14 Nov 2018 11:29:27 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: [PATCH 5/5] arm-uboot, ia64, sparc64: fix up grub_file_open calls
Date: Wed, 14 Nov 2018 19:29:19 +0000
Message-Id: <20181114192919.24655-6-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20181114192919.24655-1-leif.lindholm@linaro.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::343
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
X-List-Received-Date: Wed, 14 Nov 2018 19:29:32 -0000

The verifiers framework changed the grub_file_open interface,
breaking all non-x86 linux loaders.
Add file types to the grub_file_open calls to make them build
again.

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---

Bundling these changes together in a single patch, since I
haven't actually tested these.

 grub-core/loader/arm/linux.c              | 6 +++---
 grub-core/loader/ia64/efi/linux.c         | 2 +-
 grub-core/loader/sparc64/ieee1275/linux.c | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/grub-core/loader/arm/linux.c b/grub-core/loader/arm/linux.c
index 80293fb1f..67ed79359 100644
--- a/grub-core/loader/arm/linux.c
+++ b/grub-core/loader/arm/linux.c
@@ -363,7 +363,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
   if (argc == 0)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
 
-  file = grub_file_open (argv[0]);
+  file = grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
   if (!file)
     goto fail;
 
@@ -408,7 +408,7 @@ grub_cmd_initrd (grub_command_t cmd __attribute__ ((unused)),
   if (argc == 0)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
 
-  file = grub_file_open (argv[0]);
+  file = grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_INITRD);
   if (!file)
     return grub_errno;
 
@@ -471,7 +471,7 @@ grub_cmd_devicetree (grub_command_t cmd __attribute__ ((unused)),
   if (argc != 1)
     return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
 
-  dtb = grub_file_open (argv[0]);
+  dtb = grub_file_open (argv[0], GRUB_FILE_TYPE_DEVICE_TREE_IMAGE);
   if (!dtb)
     return grub_errno;
 
diff --git a/grub-core/loader/ia64/efi/linux.c b/grub-core/loader/ia64/efi/linux.c
index 6477d70f0..639a1f379 100644
--- a/grub-core/loader/ia64/efi/linux.c
+++ b/grub-core/loader/ia64/efi/linux.c
@@ -460,7 +460,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
       goto fail;
     }
 
-  file = grub_file_open (argv[0]);
+  file = grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
   if (! file)
     goto fail;
 
diff --git a/grub-core/loader/sparc64/ieee1275/linux.c b/grub-core/loader/sparc64/ieee1275/linux.c
index abe46faa0..bb47ee0cc 100644
--- a/grub-core/loader/sparc64/ieee1275/linux.c
+++ b/grub-core/loader/sparc64/ieee1275/linux.c
@@ -306,7 +306,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
       goto out;
     }
 
-  file = grub_file_open (argv[0]);
+  file = grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
   if (!file)
     goto out;
 
-- 
2.11.0


