Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fPY8e-0004Bo-GK
	for mharc-grub-devel@gnu.org; Sun, 03 Jun 2018 14:54:00 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35191)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fPY8c-0004AU-7C
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:53:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1fPY8Y-0008Tb-Uq
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:53:58 -0400
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:51285)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1fPY8Y-0008T0-OZ
	for grub-devel@gnu.org; Sun, 03 Jun 2018 14:53:54 -0400
Received: by mail-wm0-x243.google.com with SMTP id r15-v6so11434668wmc.1
	for <grub-devel@gnu.org>; Sun, 03 Jun 2018 11:53:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=from:to:cc:subject:date:message-id:in-reply-to:references;
	bh=+dABGy39YEWMMHyamEVrm38doUvaQoY9e3F2Jbx3rDs=;
	b=ntT9SMeOOhu/Gbqyp0OjtVeI0bluyHIs9iTG14Gr84LawKmY8oZkzMZcUWFUWyBllQ
	nFep3V2KAQJzV9GO09F7DFnb5HrfTdf9BVktwnmhLSd5UP0F1o2laz2LnRCN7N9DCkRj
	03oYOkKEtpbUErSSNWjizRSFSKJ7B5EUy2/ofNjzl0OxVTICe9NvAapR3TXrO/J7GJb+
	OrLW26aFYucYqhpK0gCj25PgKm7FnO7yypqrApD1gxc0O0Iz2SK4fvzj5KJwlSfChUwO
	n6PhkQHpHDWgboa1726A4C5NhPU8yVawPUFh2U3STV0IQCR9/MGPBcuSet4eU/fNUtc/
	Ls/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:from:to:cc:subject:date:message-id:in-reply-to
	:references;
	bh=+dABGy39YEWMMHyamEVrm38doUvaQoY9e3F2Jbx3rDs=;
	b=uVaxyA1XGQS/nD6W/I6cAIwU6O8cGNy3ZhS2/HbaBVIUc5j+XMHinGeJwbKpctW3HP
	6zBZbTSAr1YapYfkhiNpPEtZjQ4g3h7iu6KHAZPwhozqw3bTmmz1QViwwmsTwniSTp0k
	todOZuIa+NWGHcVIlPRu0FWNSYJpEWZu44f2UOdVt4IrF+AjBJnLRIUBP96VxdZhQuOV
	+UHx7kp0BM1a0u+eKPl325I2Qp5JDypdnXVKeF6p8nNLTGiMXEJgfKUghCI6h78ZzcLM
	xlsY09S0jflCjNhY2vpyQCjcmXvZb6cZcF260GeATEiav6iTndAu3IPxdkzNLHEE/oar
	oKLw==
X-Gm-Message-State: APt69E1mwsRxmb02zg58/f/EJhSNeYId8H2TZ8aCA6gq3nFIeJkyi9zc
	iCrwazJw9raVZ772no9IjsxNDg==
X-Google-Smtp-Source: ADUXVKLQLWt6G90UJn2JR55b3rH6r3gJ9lKQXi8JmHQ8ldJNabAbaXYAGuLNSXVjpbGgNi1rmxTCzA==
X-Received: by 2002:a1c:78b:: with SMTP id 133-v6mr3868708wmh.59.1528052033374;
	Sun, 03 Jun 2018 11:53:53 -0700 (PDT)
Received: from venice.bhome (84-223-211-96.adsl-wholesale.clienti.tiscali.it.
	[84.223.211.96]) by smtp.gmail.com with ESMTPSA id
	b124-v6sm1279940wmf.11.2018.06.03.11.53.52
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 03 Jun 2018 11:53:52 -0700 (PDT)
From: Goffredo Baroncelli <kreijack@gmail.com>
X-Google-Original-From: Goffredo Baroncelli <kreijack@inwind.it>
To: grub-devel@gnu.org
Cc: Goffredo Baroncelli <kreijack@inwind.it>
Subject: [PATCH 1/9] btrfs: Add support for reading a filesystem with a RAID 5
	or RAID 6 profile.
Date: Sun,  3 Jun 2018 20:53:40 +0200
Message-Id: <20180603185348.1780-2-kreijack@inwind.it>
X-Mailer: git-send-email 2.17.1
In-Reply-To: <20180603185348.1780-1-kreijack@inwind.it>
References: <20180603185348.1780-1-kreijack@inwind.it>
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::243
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
X-List-Received-Date: Sun, 03 Jun 2018 18:53:59 -0000

Signed-off-by: Goffredo Baroncelli <kreijack@inwind.it>
---
 grub-core/fs/btrfs.c | 70 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 70 insertions(+)

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index be195448d..4d418859b 100644
--- a/grub-core/fs/btrfs.c
+++ b/grub-core/fs/btrfs.c
@@ -119,6 +119,8 @@ struct grub_btrfs_chunk_item
 #define GRUB_BTRFS_CHUNK_TYPE_RAID1         0x10
 #define GRUB_BTRFS_CHUNK_TYPE_DUPLICATED    0x20
 #define GRUB_BTRFS_CHUNK_TYPE_RAID10        0x40
+#define GRUB_BTRFS_CHUNK_TYPE_RAID5         0x80
+#define GRUB_BTRFS_CHUNK_TYPE_RAID6         0x100
   grub_uint8_t dummy2[0xc];
   grub_uint16_t nstripes;
   grub_uint16_t nsubstripes;
@@ -764,6 +766,74 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	      stripe_offset = low + chunk_stripe_length
 		* high;
 	      csize = chunk_stripe_length - low;
+	      break;
+	    }
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID6:
+	    {
+	      grub_uint64_t nparities, stripe_nr, high, low;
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
+	      /*
+	       * Below is an example of a RAID 6 layout and the meaning of the
+	       * variables. The same applies to RAID 5. The only differences is
+	       * that there is only one parity disk instead of two.
+	       *
+	       * A RAID 6 layout consists of several stripes spread
+	       * on the disks, following a layout like the one below
+	       *
+	       *   Disk1  Disk2  Disk3  Ddisk4
+	       *
+	       *    A1     B1     P1     Q1
+	       *    Q2     A2     B2     P2  
+	       *    P3     Q3     A3     B3
+	       *  [...]
+	       *
+	       *  Note that the placement of the parities depends on row index.
+	       *  In the code below:
+	       *  - stripe_nr is the stripe number not considering the parities
+	       *    (A1=0, B1=1, A2 = 2, B2 = 3, ...),
+	       *  - high is the row number (0 for A1...Q1, 1 for Q2..P2, ...),
+	       *  - stripen is the column number (or disk number),
+	       *  - off is the logical address to read (from the beginning of
+	       *    the chunk space),
+	       *  - chunk_stripe_length is the size of a stripe (typically 64k),
+	       *  - nstripes is the number of disks,
+	       *  - low is the offset of the data inside a stripe,
+	       *  - stripe_offset is the offset from the beginning of the chunk
+	       *    disks physical address,
+	       *  - csize is the "potential" data to read. It will be reduced to
+	       *    size if the latter is smaller.
+	       */
+	      stripe_nr = grub_divmod64 (off, chunk_stripe_length, &low);
+
+	      /*
+	       * stripen is evaluated without considering
+	       * the parities (0 for A1, A2, A3... 1 for B1, B2...).
+	       */
+	      high = grub_divmod64 (stripe_nr, nstripes - nparities, &stripen);
+
+	      /*
+	       * stripen now considers also the parities (0 for A1, 1 for A2,
+	       * 2 for A3....). The math is performed modulo number of disks.
+	       */
+	      grub_divmod64 (high + stripen, nstripes, &stripen);
+
+	      stripe_offset = low + chunk_stripe_length * high;
+	      csize = chunk_stripe_length - low;
+
 	      break;
 	    }
 	  default:
-- 
2.17.1


