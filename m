Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aauQt-0004QH-Np
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 19:14:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52579)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aauQr-0004Pb-Os
	for grub-devel@gnu.org; Tue, 01 Mar 2016 19:14:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aauQn-0001L3-UL
	for grub-devel@gnu.org; Tue, 01 Mar 2016 19:14:25 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:35362)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aauQn-0001Kd-Ny
	for grub-devel@gnu.org; Tue, 01 Mar 2016 19:14:21 -0500
Received: by mail-wm0-x22c.google.com with SMTP id l68so61762977wml.0
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 16:14:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=from:to:subject:date:message-id:in-reply-to:references;
	bh=B5gXe21tkjGDeJTvdGAUL/r7sHkYAjlj6LWQREvNvRQ=;
	b=SaQUfwhF+ZJ33ZIP6QIiSVGLA5flZ1VZbicR/9e/WsGjrhRums9wl8fuKTEw9LU6m+
	4R4XsHdVdXzhfCWK8nKA0KGluVAdqY2QcQCI+fYOKxMQT0o7mLNpNOnBeQ0L6+fZfNcx
	tD4ORreEtINgUX66R77EBwcLyq1VZj2PE+2Y8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:from:to:subject:date:message-id:in-reply-to
	:references;
	bh=B5gXe21tkjGDeJTvdGAUL/r7sHkYAjlj6LWQREvNvRQ=;
	b=IKieF9YOAlyflTOrph7xySOj/HNtJU7eozc13Yzw57dqsT5ESCCcpXnrKBlYkDHGgp
	uHum/FErTtzultfZ6kgbKhEXTOwxp43AFDZOkVTvymJVknYbQgmUkX31HvHUOWRGdUYD
	LtN1RXyQCPakluVk/cj4pyAkXYyb97mPzfiFTNpKogJujYWKm/eGsujJXqHmbQEsZArQ
	y8rsTBEMOSekAsq4EG0dUvPUjJiZlbgSb5Zdy4oZxHcIkLAxu0ArG9Zf9HMZa1YfEhQP
	bgBaFOADLxtaXVCC6PRLOaBow/bkYZ96PgygZxgtBX0FJbXvWL6WSA2GPADa8z7jKKvt
	eJWw==
X-Gm-Message-State: AD7BkJJrYYVixm22td6Ry/+O2QIVKNc6OtINKNa+Mv9Ku8lp25gdvI0n5kTeXhZe+ctFG0Fd
X-Received: by 10.28.6.139 with SMTP id 133mr1632835wmg.84.1456877661205;
	Tue, 01 Mar 2016 16:14:21 -0800 (PST)
Received: from mohikan.mushroom.smurfnet.nu
	(cpc92308-cmbg19-2-0-cust814.5-4.cable.virginm.net. [82.24.251.47])
	by smtp.gmail.com with ESMTPSA id
	ls5sm33035554wjb.33.2016.03.01.16.14.20 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-SHA bits=128/128);
	Tue, 01 Mar 2016 16:14:20 -0800 (PST)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: grub-devel@gnu.org
Subject: [PATCH v2 2/3] efidisk: implement alignment-respecting malloc function
Date: Wed,  2 Mar 2016 00:14:11 +0000
Message-Id: <1456877652-19389-3-git-send-email-leif.lindholm@linaro.org>
X-Mailer: git-send-email 2.1.4
In-Reply-To: <1456877652-19389-1-git-send-email-leif.lindholm@linaro.org>
References: <1456877652-19389-1-git-send-email-leif.lindholm@linaro.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Mar 2016 00:14:26 -0000

Implement a driver-specific malloc function that allocates a buffer
with the alignment specified by grub_efi_block_io_media structure.
---
 grub-core/disk/efi/efidisk.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
index 3b79f7b..ac99ea7 100644
--- a/grub-core/disk/efi/efidisk.c
+++ b/grub-core/disk/efi/efidisk.c
@@ -457,6 +457,13 @@ get_device (struct grub_efidisk_data *devices, int num)
   return 0;
 }
 
+static void *
+aligned_malloc (struct grub_disk *disk, grub_size_t size)
+{
+  struct grub_efidisk_data *d = disk->data;
+  return grub_memalign (d->block_io->media->io_align, size);
+}
+
 static grub_err_t
 grub_efidisk_open (const char *name, struct grub_disk *disk)
 {
@@ -512,6 +519,7 @@ grub_efidisk_open (const char *name, struct grub_disk *disk)
        (1U << disk->log_sector_size) < m->block_size;
        disk->log_sector_size++);
   disk->data = d;
+  disk->malloc = aligned_malloc;
 
   grub_dprintf ("efidisk", "opening %s succeeded\n", name);
 
-- 
2.1.4


