Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gN0r0-0000mT-Kx
	for mharc-grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41212)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qx-0000jm-Jd
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gN0qw-0004tZ-Ii
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:31 -0500
Received: from mail-wr1-x444.google.com ([2a00:1450:4864:20::444]:43895)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gN0qw-0004rw-0m
	for grub-devel@gnu.org; Wed, 14 Nov 2018 14:29:30 -0500
Received: by mail-wr1-x444.google.com with SMTP id r10so1053120wrs.10
	for <grub-devel@gnu.org>; Wed, 14 Nov 2018 11:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=a/mEJg9wqh1E6lQ7qxfFDyyCI5laFJUVbEtQyYHaFWA=;
	b=ejT082T+IZxyhJ8nV+p6uNghKgnc0wZMDy7k21XuN8v2oD2NDP88MN2Pjryh/6XxcX
	pKJhP9yU66ehDmkzUXsFMTa0dI8cA6X8NTKHTbxDqRmegVAfP9FwpqERC8RGTrl6LU9v
	vxqZtE5rSiR0op3I6ulNcxgMBkZqF1/Ug8XAY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=a/mEJg9wqh1E6lQ7qxfFDyyCI5laFJUVbEtQyYHaFWA=;
	b=nWwlkCmAe9LxXN+7PJ1j+JXJuz3AJOTGqjUHay+NSUhCk8IB5o7rJlav2mY/DjlLua
	/FGtweaUAN8L04K9oGu9V6y+m151mqj6YT3oFKWMoKhb5pccFpyh5NT3RtaVFTOM6xLa
	ZGt4Vol9uTb71aP7ZF201oalw3CfQbsF2jkSXQRFrPpMDoAOfvPjwAwXS5A2MpqYJSDb
	unz+Wgh465WWc0F828Qj0ECLsjn/uzr0EqD4mSVtpxHdoB5oAl/Ez1YFGrm5yL92R1if
	gAYkB+r7fiXH04XIekTbcKk8x1NV/Azit99QxEespRrb8ycHU5Q0wiOZTTBAUY8wL1Xz
	sFow==
X-Gm-Message-State: AGRZ1gJC/nlVvT/pxmmOqRz9lZZyYOrMi8tqOQ0vpDQVLcd84+L3C/le
	36Eg+k2BOhegV4dftT77GBJMgdxPExSGUQ==
X-Google-Smtp-Source: AJdET5d57W7veBmwxHLBNwxNaUpisph+RsRHKJpny1TC/bYuxieQFSDgKRNdwxnIXBDrSAB7J4SXew==
X-Received: by 2002:a5d:6a8d:: with SMTP id
	s13-v6mr3212227wru.179.1542223767132; 
	Wed, 14 Nov 2018 11:29:27 -0800 (PST)
Received: from vanye.hemma.eciton.net
	(cpc92302-cmbg19-2-0-cust304.5-4.cable.virginm.net. [82.1.209.49])
	by smtp.gmail.com with ESMTPSA id 127sm6260278wmb.4.2018.11.14.11.29.25
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 14 Nov 2018 11:29:25 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Cc: dkiper@net-space.pl
Subject: [PATCH 4/5] arm64/efi: fix breakage caused by verifiers
Date: Wed, 14 Nov 2018 19:29:18 +0000
Message-Id: <20181114192919.24655-5-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.11.0
In-Reply-To: <20181114192919.24655-1-leif.lindholm@linaro.org>
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::444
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

- add variable "err" (used but not defined)
- add GRUB_FILE_TYPE_LINUX_KERNEL to grub_file_open call

Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
---
 grub-core/loader/arm64/linux.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/grub-core/loader/arm64/linux.c b/grub-core/loader/arm64/linux.c
index b8315b53f..c37295c0b 100644
--- a/grub-core/loader/arm64/linux.c
+++ b/grub-core/loader/arm64/linux.c
@@ -288,6 +288,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
 {
   grub_file_t file = 0;
   struct linux_armxx_kernel_header lh;
+  grub_err_t err;
 
   grub_dl_ref (my_mod);
 
@@ -297,7 +298,7 @@ grub_cmd_linux (grub_command_t cmd __attribute__ ((unused)),
       goto fail;
     }
 
-  file = grub_file_open (argv[0]);
+  file = grub_file_open (argv[0], GRUB_FILE_TYPE_LINUX_KERNEL);
   if (!file)
     goto fail;
 
-- 
2.11.0


