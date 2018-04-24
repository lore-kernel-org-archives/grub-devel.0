Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fB3Nb-0001tp-R7
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:31 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54077)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3Na-0001sT-7Q
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3NZ-0005rB-EW
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:30 -0400
Received: from mail-wm0-x244.google.com ([2a00:1450:400c:c09::244]:34336)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fB3NZ-0005qq-81
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:29 -0400
Received: by mail-wm0-x244.google.com with SMTP id w2so1760069wmw.1
	for <grub-devel@gnu.org>; Tue, 24 Apr 2018 12:13:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=RNuV7taQXNZCfo11z+Wny+4uLbpW0pvKYVtTjMjA7v0=;
	b=KBXCYUbHqyZCkojDbywsSngj2hsElQ8LRuIggg4Sd+l5/RLogPr7JFyX5+pqf6vU0z
	jYMsINK+gA+3BEh5qmHvSIZXHrpwxiB4dHW89pDTyimjlE406xpj36G4tEznV9WIMGoB
	cysGDLGMp1i6cq8kQkpP8BExCPOSuDJZ3e1mNfhzYhOSLPKf6t7yqUCqFqgSs5kiNDlp
	1WAVUiJ9FeEVKS58jq5uvZA7zfUf/NM5d/z4u3SRylcPr6e8wn26divYhSfge2VXLjUW
	sesAjb5zp1y9PzacNeCK9QX4yx4jS6yKNV5wPF75/wJYjdyS08IIOJDM1IrEp/DHLlO0
	UiSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=RNuV7taQXNZCfo11z+Wny+4uLbpW0pvKYVtTjMjA7v0=;
	b=WMDxyEVr5IvK2/cZEcJTZEZ2+hz6Qf6+td7hUSZnsvw0A0YqgMzE+sWMEbWWP5dUL8
	+bYInjXt8anLhfDe9YbLx3QPG0FJy5lI3WvC1s9PeiSPhmG96HwG5I8eNXTRLaeZf+oI
	gACc/moX9tkmLF40HaLwQOTwm9nkWQvalPsYH5yYjla7dbBCZXub8m0RQd+pHR9mpN6O
	n7Hdn6Ksw7ZY7G6BuZz3MN0pXT7QjdjIT74UVrLaHdrSPJavs4GvSvroJpecdkraYn4L
	2E2H7s0Lplc64WY/xLpQSKsiWXgTVk1Cr/AajRtEEC10fhn9ob1x1K3AmEs1Jy02Ejd5
	L5Kg==
X-Gm-Message-State: ALQs6tCutbccyhgCHCgTdYv3MGh83EpKgKvZpo3KfOEJ4h0Y80MCDmvt
	WzojwfrI20GKmwmj5wefUep3+g==
X-Google-Smtp-Source: AIpwx49d3n4DUqXbykEEKu7+2WVoRBbUN/we1DMri/z26uI/BrM0FuuEf6Gj4Sw33uTDmKmoJen/0w==
X-Received: by 10.28.17.142 with SMTP id 136mr12573268wmr.38.1524597208004;
	Tue, 24 Apr 2018 12:13:28 -0700 (PDT)
Received: from venice.bhome (94-38-18-113.adsl-ull.clienti.tiscali.it.
	[94.38.18.113]) by smtp.gmail.com with ESMTPSA id
	w186sm11049733wmw.27.2018.04.24.12.13.26
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 24 Apr 2018 12:13:27 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 3/7] Move from the find_device the error logging logic to the
	callee.
Date: Tue, 24 Apr 2018 21:13:12 +0200
Message-Id: <20180424191316.11031-4-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180424191316.11031-1-kreijack@inwind.it>
References: <20180424191316.11031-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::244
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
X-List-Received-Date: Tue, 24 Apr 2018 19:13:31 -0000

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 01a1fc7a1..745bb854e 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -602,9 +602,6 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
     grub_device_iterate (find_device_iter, &ctx);
   if (!ctx.dev_found)
     {
-      grub_error (GRUB_ERR_BAD_FS,
-		  N_("couldn't find a necessary member device "
-		     "of multi-device filesystem"));
       return NULL;
     }
   data->n_devices_attached++;
@@ -862,6 +859,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 		dev = find_device (data, stripe->device_id, j);
 		if (!dev)
 		  {
+		    grub_dprintf ("btrfs",
+				  "couldn't find a necessary member device "
+				  "of multi-device filesystem\n");
 		    err = grub_errno;
 		    grub_errno = GRUB_ERR_NONE;
 		    continue;
-- 
2.17.0


