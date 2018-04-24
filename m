Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fB3NZ-0001rK-0q
	for mharc-grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54040)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3NW-0001qs-N1
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fB3NV-0005pW-CI
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:26 -0400
Received: from mail-wr0-x243.google.com ([2a00:1450:400c:c0c::243]:46106)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fB3NV-0005pG-5Z
	for grub-devel@gnu.org; Tue, 24 Apr 2018 15:13:25 -0400
Received: by mail-wr0-x243.google.com with SMTP id d1-v6so50988059wrj.13
	for <grub-devel@gnu.org>; Tue, 24 Apr 2018 12:13:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=ip0HphDGHUZGJ5rhapmreTmwFkolaACpHPth6cPa5NM=;
	b=kUiWPbvbVmF4EkSlhS0iwjWXP3ZyIWmXCNFD8jqMNP9JkiDV/LrUv6WVHZd2wz5Dmg
	1B4qwgmHAZt2GW2u7rUu26mJ2xhFxOA72VgGduoGv7fnCStNibS333AfW0SHnxw4gE2I
	6TJSKogjPD11E1VhNZK2vt1mGs4YJlyg4rsWvsAqju/p99c05E9KmUYG21Z/7ObZLDKQ
	DimKCcA/8Qt6Wkub9ZNi26CpjRGhy1zveLWJodc9PvWAy6cKgIO7Za07VCOjkMqA75OA
	0kAlB5xUcsqMqYYo9u6YdrogDwlO0QGs6/El0r7YeqjBl+Gjx+wZKU6SIT29+HxHEDyW
	TKnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=ip0HphDGHUZGJ5rhapmreTmwFkolaACpHPth6cPa5NM=;
	b=DRzlJnrhxXUCdRu4oervvAER9KIav9l6TkkAp/acVvBtilt9Iaaxl3lMg8t1TMHw93
	pyTkWiLzta/8SaGLSWFoCN1myt9ffLj17f2n4fOx0cUkp6+jAxqdSzcVPsLPUNiHfMcs
	QtSRnOft7CCj/Q+fJ95fXHxBuc5qiUexkDtmyCZyOzH2gINoS66fjKsBRbmiHv3vr7EA
	txCx584FJKNMSx+/gcOCa6OnKiEkQsp8wCLZpPiEwhgwpPAR7X4Pe+/tjNQyuptDTCZY
	A6Cv9YBCej3nNx2X/cdmriKUnZOTcDlr0amNjdgidT0iecbiwhXgaH3xT2d75YDgyPxh
	XcrQ==
X-Gm-Message-State: ALQs6tChkg/u+biDfUyJF2DkNLiUvJx5MaR9sZU9ERSAmQ1v1YvdIyUt
	v/qI6onzC45TQkGRAY+655Jf2Q==
X-Google-Smtp-Source: AIpwx49rC/Sa2AETqnUilp6RKrZ+MlspJmiVrTyZxx7OLmBszUBOR5B2Wsf+YAYPbvrQ1XnEDzHxeg==
X-Received: by 2002:adf:ea4f:: with SMTP id
	j15-v6mr18917073wrn.4.1524597203930; 
	Tue, 24 Apr 2018 12:13:23 -0700 (PDT)
Received: from venice.bhome (94-38-18-113.adsl-ull.clienti.tiscali.it.
	[94.38.18.113]) by smtp.gmail.com with ESMTPSA id
	w186sm11049733wmw.27.2018.04.24.12.13.21
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 24 Apr 2018 12:13:23 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 1/7] Add support for reading a filesystem with a raid5 or
	raid6 profile.
Date: Tue, 24 Apr 2018 21:13:10 +0200
Message-Id: <20180424191316.11031-2-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.0
In-Reply-To: <20180424191316.11031-1-kreijack@inwind.it>
References: <20180424191316.11031-1-kreijack@inwind.it>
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
X-List-Received-Date: Tue, 24 Apr 2018 19:13:27 -0000

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index be195448d..b0032ea46 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -119,6 +119,8 @@ struct grub_btrfs_chunk_item
 #define GRUB_BTRFS_CHUNK_TYPE_RAID1         0x10
 #define GRUB_BTRFS_CHUNK_TYPE_DUPLICATED    0x20
 #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
+#define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
+#define GRUB_BTRFS_CHUNK_TYPE_RAID6        0x100
   grub_uint8_t dummy2[0xc];
   grub_uint16_t nstripes;
   grub_uint16_t nsubstripes;
@@ -764,6 +766,36 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	      stripe_offset = low + chunk_stripe_length
 		* high;
 	      csize = chunk_stripe_length - low;
+	      break;
+	    }
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID6:
+	    {
+	      grub_uint64_t nparities;
+	      grub_uint64_t stripe_nr, high;
+	      grub_uint64_t low;
+
+	      redundancy = 1;	/* no redundancy for now */
+
+	      if (grub_le_to_cpu64 (chunk->type) & GRUB_BTRFS_CHUNK_TYPE_RAID5)
+		{
+		  grub_dprintf ("btrfs", "RAID5\n");
+		  nparities = 1;
+		}
+	      else
+		{
+		  grub_dprintf ("btrfs", "RAID6\n");
+		  nparities = 2;
+		}
+
+	      stripe_nr = grub_divmod64 (off, chunk_stripe_length, &low);
+
+	      high = grub_divmod64 (stripe_nr, nstripes - nparities, &stripen);
+	      grub_divmod64 (high + stripen, nstripes, &stripen);
+
+	      stripe_offset = low + chunk_stripe_length * high;
+	      csize = chunk_stripe_length - low;
+
 	      break;
 	    }
 	  default:
-- 
2.17.0


