Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kpJnC-0000Nk-BP
	for mharc-grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:54332)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpJnA-0000Jb-F2
 for grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:40 -0500
Received: from mail-qk1-x743.google.com ([2607:f8b0:4864:20::743]:43028)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kpJn7-00012q-Ri
 for grub-devel@gnu.org; Tue, 15 Dec 2020 18:31:40 -0500
Received: by mail-qk1-x743.google.com with SMTP id 143so20945406qke.10
 for <grub-devel@gnu.org>; Tue, 15 Dec 2020 15:31:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=UKXZNMTTOI9sK/O4VUk6wPcAMmuO8fpRAGZX9nQx+Xk=;
 b=mHtN+rcidgT+dL+JheW8hPrRv/2ieKq26PPoS0JNtfVnjM93nQyt8HSc/fPdCdaA2V
 S0q/LU5PomuJUYyUDTgfevhpna4ckliCEQuFaaBYFp+csub10DhSaZIwjb6MnnIzQKoW
 cKnbbhswuh1GryRPcx6v7gsDEA12iC+HzMid+WZjkp7AwRiL4FWYebwA01jsOYLYrVpp
 zA22/5FgcJ5L1bK7lqVRg8tkABH9gQ9ZsK5i3wst9V5yQSyLOPxuIucwZH/tzMth3nL9
 lRX4upKBhIYwTViSYWb92EKYGpgUX0Ul2Nog09nl7XLsd5L9vQvsZmp3EoHdiA6RnlaS
 QPBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:from:to:cc:subject:date:message-id:mime-version
 :content-transfer-encoding;
 bh=UKXZNMTTOI9sK/O4VUk6wPcAMmuO8fpRAGZX9nQx+Xk=;
 b=W0r7dacOeI45AJw6nLNK5GKvsg6ylfRWDRnnL/EXhBLhzFt4Cj2y+8H1uy5sa4KTai
 zHLGaySW6N2tbnK5n/TM5IlvG1C6Ks7aP6oCKEbyo0hLOBUd2PlHq8XZebTzZi87pSsd
 YT9MT/LwsGP/sD4RaqvaVZmLV9+0BsUc5lGiq61+tEjJAY/Tsh+Qngk8tll7k4hfsORu
 tQJ2l+wfY/4p8zyvxpY194unrluzUXGnIFcyJI2bkcLxn5hRc5jRRChVdLzMJS3nXzAB
 Pz4Cy8Mgzq/klllNamna3uMUsODcxVmxFnSVO13y2Ldfbw3kqFUUW4XlWXodgXaiKwpI
 Rc5g==
X-Gm-Message-State: AOAM530xc/MkGSByfvavPOmfoReqYE3508PHVR6+9XZxI9xwZgYjXDT6
 ajDo4pQRBlgFMZN5Tg8XU1dx7JPIVOH4Mw==
X-Google-Smtp-Source: ABdhPJyii0eQMDWmCnwmQ67GnOnyvDy5Kk7Jw4AkX9tj1wCaDKHsqIHp0D/rMbAP4Rk6/EkmbscKyA==
X-Received: by 2002:a37:af06:: with SMTP id y6mr41548058qke.305.1608075096121; 
 Tue, 15 Dec 2020 15:31:36 -0800 (PST)
Received: from localhost.localdomain ([136.49.211.192])
 by smtp.gmail.com with ESMTPSA id x49sm45583qtx.6.2020.12.15.15.31.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2020 15:31:35 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org
Cc: Patrick Steinhardt <ps@pks.im>, Daniel Kiper <dkiper@net-space.pl>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v9 0/6] Cryptodisk fixes for v2.06 redux
Date: Tue, 15 Dec 2020 17:31:05 -0600
Message-Id: <cover.1608074336.git.development@efficientek.com>
X-Mailer: git-send-email 2.27.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::743;
 envelope-from=development@efficientek.com; helo=mail-qk1-x743.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 15 Dec 2020 23:31:41 -0000

This patch series has been rebased onto latest master. The first patch is new
and fixes issue where total_sectors was incorrectly converted from source
disk sized sectors, when it should've been converted from grub native sector
size. The second patch was separated from the previous patch 14. Patch 3 is
most of the previous patch 14 with suggestions incorporated and some minor
debug message changes.

Glenn

Glenn Washburn (6):
  luks2: Convert to crypt sectors from grub native sectors
  luks2: Do not handle disks of size GRUB_DISK_SIZE_UNKNOWN for now
  luks2: Better error handling when setting up the cryptodisk
  mips: Enable __clzdi2()
  misc: Add grub_log2ull macro for calculating log base 2 of 64-bit
    integers
  luks2: Use grub_log2ull to calculate log_sector_size and improve
    readability

 grub-core/disk/luks2.c       | 93 ++++++++++++++++++++++++++++++++++--
 grub-core/kern/compiler-rt.c |  2 +-
 include/grub/compiler-rt.h   |  2 +-
 include/grub/disk.h          | 19 ++++++++
 include/grub/misc.h          |  3 ++
 5 files changed, 112 insertions(+), 7 deletions(-)

Range-diff against v8:
-:  --------- > 1:  2254f177d luks2: Convert to crypt sectors from grub native sectors
-:  --------- > 2:  1b52233d1 luks2: Do not handle disks of size GRUB_DISK_SIZE_UNKNOWN for now
1:  c32b542f2 ! 3:  ceaf95eb1 luks2: Better error handling when setting up the cryptodisk
    @@ Metadata
      ## Commit message ##
         luks2: Better error handling when setting up the cryptodisk
     
    -    First, check to make sure that source disk has a known size. If not, print
    -    debug message and return error. There are 4 cases where
    -    GRUB_DISK_SIZE_UNKNOWN is set (biosdisk, obdisk, ofdisk, and uboot), and in
    -    all those cases processing continues. So this is probably a bit
    -    conservative. However, 3 of the cases seem pathological, and the other,
    -    biosdisk, happens when booting from a cd. Since I doubt booting from a LUKS2
    -    volume on a cd is a big use case, we'll error until someone complains.
    -
         Do some sanity checking on data coming from the luks header. If segment.size
         is "dynamic", verify that the offset is not past the end of disk. Otherwise,
         check for errors from grub_strtoull when converting segment size from
    @@ Commit message
     
      ## grub-core/disk/luks2.c ##
     @@ grub-core/disk/luks2.c: luks2_recover_key (grub_disk_t source,
    -       goto err;
    -     }
    - 
    -+  if (source->total_sectors == GRUB_DISK_SIZE_UNKNOWN)
    -+    {
    -+      /* FIXME: Allow use of source disk, and maybe cause errors in read. */
    -+      grub_dprintf ("luks2", "Source disk %s has an unknown size, "
    -+			     "conservatively returning error\n", source->name);
    -+      ret = grub_error (GRUB_ERR_BUG, "Unknown size of luks2 source device");
    -+      goto err;
    -+    }
    -+
        /* Try all keyslot */
        for (json_idx = 0; json_idx < size; json_idx++)
          {
    @@ grub-core/disk/luks2.c: luks2_recover_key (grub_disk_t source,
            crypt->offset_sectors = grub_divmod64 (segment.offset, segment.sector_size, NULL);
            crypt->log_sector_size = sizeof (unsigned int) * 8
      		- __builtin_clz ((unsigned int) segment.sector_size) - 1;
    -+      /* Set to the source disk size, which is the maximum we allow. */
    -+      max_crypt_sectors = grub_disk_convert_sector(source,
    -+						   source->total_sectors,
    -+						   crypt->log_sector_size);
    ++      /* Set to the source disk/partition size, which is the maximum we allow. */
    ++      max_crypt_sectors = grub_disk_native_sectors(source);
    ++      max_crypt_sectors = grub_convert_sector(max_crypt_sectors,
    ++					      GRUB_DISK_SECTOR_BITS,
    ++					      crypt->log_sector_size);
     +
     +      if (max_crypt_sectors < crypt->offset_sectors)
     +	{
    @@ grub-core/disk/luks2.c: luks2_recover_key (grub_disk_t source,
     +	}
     +
            if (grub_strcmp (segment.size, "dynamic") == 0)
    --	crypt->total_sectors = (grub_disk_native_sectors (source) >> (crypt->log_sector_size - source->log_sector_size))
    +-	crypt->total_sectors = (grub_disk_native_sectors (source) >> (crypt->log_sector_size - GRUB_DISK_SECTOR_BITS))
     -			       - crypt->offset_sectors;
     +	crypt->total_sectors = max_crypt_sectors - crypt->offset_sectors;
            else
    @@ grub-core/disk/luks2.c: luks2_recover_key (grub_disk_t source,
     +	  grub_errno = GRUB_ERR_NONE;
     +	  /* Convert segment.size to sectors, rounding up to nearest sector */
     +	  crypt->total_sectors = grub_strtoull (segment.size, NULL, 10);
    -+	  crypt->total_sectors = ALIGN_UP (crypt->total_sectors,
    -+					   1 << crypt->log_sector_size);
    -+	  crypt->total_sectors >>= crypt->log_sector_size;
     +
     +	  if (grub_errno == GRUB_ERR_NONE)
    -+	    ;
    ++	    {
    ++	      crypt->total_sectors = ALIGN_UP (crypt->total_sectors,
    ++					       1 << crypt->log_sector_size);
    ++	      crypt->total_sectors >>= crypt->log_sector_size;
    ++	    }
     +	  else if (grub_errno == GRUB_ERR_BAD_NUMBER)
     +	    {
     +	      grub_dprintf ("luks2", "Segment \"%"PRIuGRUB_UINT64_T"\" size"
    -+				     " \"%s\" is not a parsable number\n",
    ++				     " \"%s\" is not a parsable number,"
    ++				     " skipping keyslot\n",
     +				     segment.idx, segment.size);
     +	      continue;
     +	    }
    @@ grub-core/disk/luks2.c: luks2_recover_key (grub_disk_t source,
     +	       * There was an overflow in parsing segment.size, so disk must
     +	       * be very large or the string is incorrect.
     +	       */
    ++	      /*
    ++	       * TODO: Allow reading of at least up max_crypt_sectors. Really,
    ++	       * its very unlikely one would be booting from such a large drive
    ++	       * anyway. Use another smaller LUKS boot device.
    ++	       */
     +	      grub_dprintf ("luks2", "Segment \"%"PRIuGRUB_UINT64_T"\" size"
     +				     " %s overflowed 64-bit unsigned integer,"
    -+				     " the end of the crypto device will be"
    -+				     " inaccessible\n",
    ++				     " skipping keyslot\n",
     +				     segment.idx, segment.size);
    -+	      if (crypt->total_sectors > max_crypt_sectors)
    -+		crypt->total_sectors = max_crypt_sectors;
    ++	      continue;
     +	    }
     +	}
     +
    @@ include/grub/disk.h: typedef struct grub_disk_memberlist *grub_disk_memberlist_t
      /* Return value of grub_disk_native_sectors() in case disk size is unknown. */
      #define GRUB_DISK_SIZE_UNKNOWN	 0xffffffffffffffffULL
      
    -+/* Convert sector number from disk sized sectors to a log-size sized sector. */
    ++/* Convert sector number from one sector size to another. */
     +static inline grub_disk_addr_t
    -+grub_disk_convert_sector (grub_disk_t disk,
    -+			  grub_disk_addr_t sector,
    -+			  grub_size_t log_sector_size)
    ++grub_convert_sector (grub_disk_addr_t sector,
    ++		     grub_size_t log_sector_size_from,
    ++		     grub_size_t log_sector_size_to)
     +{
    -+  if (disk->log_sector_size < log_sector_size)
    ++  if (log_sector_size_from == log_sector_size_to)
    ++    return sector;
    ++  else if (log_sector_size_from < log_sector_size_to)
     +    {
    -+      sector = ALIGN_UP (sector, 1 << (log_sector_size / disk->log_sector_size));
    -+      return sector >> (log_sector_size - disk->log_sector_size);
    ++      sector = ALIGN_UP (sector, 1 << (log_sector_size_to - log_sector_size_from));
    ++      return sector >> (log_sector_size_to - log_sector_size_from);
     +    }
     +  else
    -+    return sector << (disk->log_sector_size - log_sector_size);
    ++    return sector << (log_sector_size_from - log_sector_size_to);
     +}
     +
      /* Convert to GRUB native disk sized sector from disk sized sector. */
2:  f53c505fc = 4:  62d4a6c2e mips: Enable __clzdi2()
3:  9ed86739f = 5:  02c702fbf misc: Add grub_log2ull macro for calculating log base 2 of 64-bit integers
4:  626377092 ! 6:  30dfc9ee5 luks2: Use grub_log2ull to calculate log_sector_size and improve readability
    @@ grub-core/disk/luks2.c: luks2_recover_key (grub_disk_t source,
     -      crypt->log_sector_size = sizeof (unsigned int) * 8
     -		- __builtin_clz ((unsigned int) segment.sector_size) - 1;
     +      crypt->log_sector_size = grub_log2ull (segment.sector_size);
    -       /* Set to the source disk size, which is the maximum we allow. */
    -       max_crypt_sectors = grub_disk_convert_sector(source,
    - 						   source->total_sectors,
    +       /* Set to the source disk/partition size, which is the maximum we allow. */
    +       max_crypt_sectors = grub_disk_native_sectors(source);
    +       max_crypt_sectors = grub_convert_sector(max_crypt_sectors,
-- 
2.27.0


