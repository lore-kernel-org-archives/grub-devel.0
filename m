Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f8Wjg-0003by-Cn
	for mharc-grub-devel@gnu.org; Tue, 17 Apr 2018 15:57:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57807)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1f8Wjd-0003aC-VU
	for Grub-devel@gnu.org; Tue, 17 Apr 2018 15:57:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <kreijack@gmail.com>) id 1f8WjZ-0003si-29
	for Grub-devel@gnu.org; Tue, 17 Apr 2018 15:57:50 -0400
Received: from mail-wr0-x231.google.com ([2a00:1450:400c:c0c::231]:44293)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <kreijack@gmail.com>) id 1f8WjY-0003m6-Ou
	for Grub-devel@gnu.org; Tue, 17 Apr 2018 15:57:44 -0400
Received: by mail-wr0-x231.google.com with SMTP id o15so7753583wro.11
	for <Grub-devel@gnu.org>; Tue, 17 Apr 2018 12:57:44 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=to:reply-to:from:subject:cc:message-id:date:user-agent:mime-version
	:content-language:content-transfer-encoding;
	bh=k1/wvcirrp9IE1S3M/ld79JrxkLBEiBsHgtaILHLAuw=;
	b=iT193jib61xaOJKL4sQhqbWXcXIN1pEDGr4aPanqUq+yN8ZXVJLYQhAAPyDrBPHsXX
	M6FWTEp2PszDPceilvpckZf1JFYSDLcLoOkA3CGjK/NxOQlSHPe2Q+DROMi7JN/wK9OG
	V1yikCfrO9yQ084Qrg55H+9tRdkqWqu/rMRjxPAw1+LuYnTNyZja938Fghhk3hPhBWym
	dPyuNxVgmq27+9i0zx0qOcs1c91x/Sawliwv6QRZbh7u3F6M33pz4YR/jKbCjUT1BTjP
	j+mzZ/SXjiwXUkDQC7s1tm/3ZTaS8faPlwlrB+s/9i6K0iSCI8YY+VKzrfBktlGjTVM7
	Iv4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:to:reply-to:from:subject:cc:message-id:date
	:user-agent:mime-version:content-language:content-transfer-encoding;
	bh=k1/wvcirrp9IE1S3M/ld79JrxkLBEiBsHgtaILHLAuw=;
	b=Mq3pPDBJqLFVqVHrxVwCm3DLU2a1pQT2fWJW6xtqnm9hU4peIHXkxzd98bR2WimRkG
	kpCIX98tT07yrUDEmEN3PEP4aNWsd20kiBX1dN6MwdQd7W93bqpEAohsGLTz207I5TyR
	qG23CQ15Yxm8yrR2eQbBrVuKfj6gnU9ESuprG6/bdJSMEZLKP1VhNlbtljVCoGxdgsdV
	SCur+qUBkxmNDyWvSR4s0o0p4xrURB0CM21cycNZLBJwQfMPlwbfbXc0PffGdI/qKnJc
	ePYxveKaODzCw3DheT9Toxy27e4vOfIwiEQWahLLlGdMk2N1w5Dtf8G7/WFPYY1Jen7Q
	FVIg==
X-Gm-Message-State: ALQs6tB9QOz0tpLtRBoSGuztwW+jVwkr2lB7f2KhNm39PcwjTxDdDU5N
	9NH7I/evwhjueI1dM4CKV9f3Ug==
X-Google-Smtp-Source: AIpwx4/tJwgkKlUFnfvkycug8TAvKOTkV9376/clJkTcs8tcHSsDXlGz5I1HSAz4XUp6YHwHz0BIDw==
X-Received: by 10.223.152.83 with SMTP id v77mr2580141wrb.225.1523995063158;
	Tue, 17 Apr 2018 12:57:43 -0700 (PDT)
Received: from venice.bhome (94-38-4-71.adsl-ull.clienti.tiscali.it.
	[94.38.4.71]) by smtp.googlemail.com with ESMTPSA id
	y51sm13737278wrc.38.2018.04.17.12.57.42
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 17 Apr 2018 12:57:42 -0700 (PDT)
To: Grub-devel@gnu.org
Reply-To: kreijack@inwind.it
From: Goffredo Baroncelli <kreijack@gmail.com>
Subject: [RFC] Add support for BTRFS raid5/6 to GRUB
Cc: linux-btrfs <linux-btrfs@vger.kernel.org>
Message-ID: <2708f56e-1dac-481e-af8a-d81066df8b42@gmail.com>
Date: Tue, 17 Apr 2018 21:57:40 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:52.0) Gecko/20100101
	Thunderbird/52.7.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::231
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
X-List-Received-Date: Tue, 17 Apr 2018 19:57:51 -0000

Hi All,

Below you can find a patch to add support for accessing files from grub in a RAID5/6 btrfs filesystem. This is a RFC because it is missing the support for recovery (i.e. if some devices are missed). In the next days (weeks ?) I will extend this patch to support also this case.

Comments are welcome.

BR
G.Baroncelli


---

commit 8c80a1b7c913faf50f95c5c76b4666ed17685666
Author: Goffredo Baroncelli <kreijack@inwind.it>
Date:   Tue Apr 17 21:40:31 2018 +0200

    Add initial support for btrfs raid5/6 chunk

diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
index be195448d..4c5632acb 100644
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
@@ -764,6 +766,39 @@ grub_btrfs_read_logical (struct grub_btrfs_data *data, grub_disk_addr_t addr,
 	      stripe_offset = low + chunk_stripe_length
 		* high;
 	      csize = chunk_stripe_length - low;
+	      break;
+	    }
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID5:
+	  case GRUB_BTRFS_CHUNK_TYPE_RAID6:
+	    {
+	      grub_uint64_t nparities;
+	      grub_uint64_t parity_pos;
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
+	      grub_divmod64 (high+nstripes-nparities, nstripes, &parity_pos);
+	      grub_divmod64 (parity_pos+nparities+stripen, nstripes, &stripen);
+
+	      stripe_offset = low + chunk_stripe_length * high;
+	      csize = chunk_stripe_length - low;
+
 	      break;
 	    }
 	  default:


-- 
gpg @keyserver.linux.it: Goffredo Baroncelli <kreijackATinwind.it>
Key fingerprint BBF5 1610 0B64 DAC6 5F7D  17B2 0EDA 9B37 8B82 E0B5

