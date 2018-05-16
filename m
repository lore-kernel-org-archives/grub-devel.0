Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fJ1TZ-0000CG-Hl
	for mharc-grub-devel@gnu.org; Wed, 16 May 2018 14:48:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52460)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1TT-00007h-SC
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fJ1TR-0006uC-Vz
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:31 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:53652)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fJ1TR-0006tv-PI
	for grub-devel@gnu.org; Wed, 16 May 2018 14:48:29 -0400
Received: by mail-wm0-x241.google.com with SMTP id a67-v6so3815672wmf.3
	for <grub-devel@gnu.org>; Wed, 16 May 2018 11:48:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=vDI8Af1tP9S7bXFEfkN0FF0pi2/f0K9h+AeXeVzKrq8=;
	b=I7imKrvJ+/ukkZgd0/foDdCtR2LVZzt1BcC51YEodbwMD0Yij1HDcRyIQPHpE1KFVd
	COoD/8ct+9p9BJBDux5lQIrDx0aKSbuqBDqrJ/BAVTMVSFcwCKv1EOWbux2L+ncPrZHI
	KtMXGmp2odndc6thbzAJ4HTV3K4PtHcaoNCEu2dmxuFdbn5p44uVXsMVTo51TYmAbBZc
	nk9lGNJa+jgBwSqnQqnRj4hMwovvuMa41bqlWJI3CMotawCZ8dddHXBmdpEg1yq2RKw5
	xNN/Cb2pETfVDewfC1kIfRAeVfmLvsbsQ3YUBYmczvbBiK04tWOC+vl/jDm0rnzT0UZr
	rKXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=vDI8Af1tP9S7bXFEfkN0FF0pi2/f0K9h+AeXeVzKrq8=;
	b=eRQ/zuOK3hWgWi/+oJ0IqJgZ3yB0H1AHcQEHVOBbrQxRbZ3NmlQpvBrhq0NiO2hKzf
	9W4HnVqSM6raPbTxJSVDVeD05bENhwOEor4wPffSE2cy+wcIETN4lLa0TpCIpXMOO0j3
	hem/EweYfdoNzP6q+/Cs3/LXEZtdizAr2EofT1XPMIGVHlW4YB321ZMmSpIiXhCem3Ev
	tfCgGBffKPtp+qWzykvFHv928lSuSc3p/j2Gv3WmeedOPbP1Pb88slBwK+HCLyJsBd3j
	6hKbBnjFuD0HSW7dwgCXAq0ysJv3RM8sT64xNG5xQDtqv/xveP2EKtKdvelaANDdOAXZ
	HOvw==
X-Gm-Message-State: ALKqPwd57czLgC32RnHXbQuZDAlwCsKsKlwLuSO5bd1x+FWKi6kybn1l
	nOLdjzw5eCnnD9VvxV8rcIjXAw==
X-Google-Smtp-Source: AB8JxZr8130AzcG+aGDKKb0sQR8byYQEYIjyh6Pz+4RxN3YWU66Hl1dbq8EVTZrwovaW0efYbix/iQ==
X-Received: by 2002:a1c:7f0a:: with SMTP id
	a10-v6mr1590461wmd.97.1526496508379; 
	Wed, 16 May 2018 11:48:28 -0700 (PDT)
Received: from venice.bhome (94-38-2-55.adsl-ull.clienti.tiscali.it.
	[94.38.2.55]) by smtp.gmail.com with ESMTPSA id
	d17-v6sm3797129wrc.0.2018.05.16.11.48.27
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Wed, 16 May 2018 11:48:27 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 3/9] btrfs: move the error logging from find_device() to its
	callee.
Date: Wed, 16 May 2018 20:48:13 +0200
Message-Id: <20180516184819.23736-4-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180516184819.23736-1-kreijack@inwind.it>
References: <20180516184819.23736-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Wed, 16 May 2018 18:48:33 -0000

This is a preparatory patch. The callee knows better if this
error is fatal or not, i.e. another available disk.


Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index 123bfbfc1..fd4225d11 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -604,9 +604,6 @@ find_device (struct grub_btrfs_data *data, grub_uint64_t id, int do_rescan)
     grub_device_iterate (find_device_iter, &ctx);
   if (!ctx.dev_found)
     {
-      grub_error (GRUB_ERR_BAD_FS,
-		  N_("couldn't find a necessary member device "
-		     "of multi-device filesystem"));
       return NULL;
     }
   data->n_devices_attached++;
@@ -900,6 +897,9 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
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


