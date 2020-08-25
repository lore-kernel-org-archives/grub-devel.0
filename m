Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kAOP9-0002TY-85
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2020 22:09:43 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42008)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kAOP8-0002TQ-DM
 for grub-devel@gnu.org; Mon, 24 Aug 2020 22:09:42 -0400
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429]:42347)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kAOP6-0002De-4k
 for grub-devel@gnu.org; Mon, 24 Aug 2020 22:09:42 -0400
Received: by mail-pf1-x429.google.com with SMTP id 17so6089312pfw.9
 for <grub-devel@gnu.org>; Mon, 24 Aug 2020 19:09:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=CwxNAWOpnstvu4af+hRzMABZiBSjQJJHUfNQqtvXkdc=;
 b=X850YI55AGQnxlkd1KTyxMElGtmDLXhKxPy5i7mxjDIrDPSBjc7gdqlx6hvnZgkuho
 g2JBGH6Fyrc4miljwsnMCrVVkoIdK3FNGwSTrXWdAKbtTe0OoCGyS8zogp6iqVEXT+CJ
 8g/DfmNGQjvf0LT/JTHVxmMKOyrb+c2EMmmOIkoHvd40Rfm0bs5RmumiJ3A7YTY1LOyj
 P576u6p4ny9uieMetXvg/BycWO5TWvWGvDF9UJD9xvC42MIsGkVNW4DHGI9moEZwcRar
 07InU77h3IANImLJrp0q+ZmWtQaUwUZJFVhosSWl1pam0zak3oPvsdI+yBnVJq5QqWSw
 BMBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=CwxNAWOpnstvu4af+hRzMABZiBSjQJJHUfNQqtvXkdc=;
 b=HLUmmZmQJbatKhbmd+7vsMc2hJvZuHrXCA3wdfaXZId3Wi6VcxDoN7/ocaxKMyJbRj
 bYG79DgokykODjWkAuIADIYv9yqPuy89udMSVUJ+X4hH14XP3tGbvolmF4vE5PVo9h/2
 XEua1y4kNWyhL2Vi6oIbPV6R46URIDv+GKycwnJPpZEFs9yucc/ZjEScRXoa9SHkVKmb
 3wzHI0647CwdSG3c1iQyWMEYmuXjC8UjQm72vM5isElrMD445GRsCHkGib4CfCyqfxFQ
 iWUosQ8CO/dqijKIHc2U9fZ6qVl4INvT2hP5m1T6AlvGnrwdEckZwGMn+SqhpvIo6akf
 uzVA==
X-Gm-Message-State: AOAM530Bhoe8eAdARQjFB6HuZLDz1Ma7cbSvz/81vJC5pcpJInqeY83C
 nA2PjSDIDc1oOfYQLGjvW1Z3QA==
X-Google-Smtp-Source: ABdhPJzo2CEH/5HdR+j5oCNxOFK+82LJiYVu38MwDsmXJ1da463w5yb1K3K0AR5P9vwA8FVLQUHDKQ==
X-Received: by 2002:a17:902:7245:: with SMTP id
 c5mr5758009pll.317.1598321378412; 
 Mon, 24 Aug 2020 19:09:38 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aaec:9b00:5122:8a61:cec2:28f4])
 by smtp.gmail.com with ESMTPSA id f13sm12549537pfd.215.2020.08.24.19.09.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 24 Aug 2020 19:09:38 -0700 (PDT)
Date: Mon, 24 Aug 2020 21:09:30 -0500
From: Glenn Washburn <development@efficientek.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, grub-devel@gnu.org
Subject: Re: [CRYPTO-LUKS v2 03/19] cryptodisk: Incorrect calculation of
 sector in grub_cryptodisk_read/write.
Message-ID: <20200824210930.0074a708@crass-HP-ZBook-15-G2>
In-Reply-To: <20200824234230.1738014-1-development@efficientek.com>
References: <20200824051051.GA953@tanuki.pks.im>
 <20200824234230.1738014-1-development@efficientek.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::429;
 envelope-from=development@efficientek.com; helo=mail-pf1-x429.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Tue, 25 Aug 2020 02:09:42 -0000

Ignore this patch, I neglected to run my test until after I had sent
the patch.  My tests immediately found an error. Please see version v3.

On Mon, 24 Aug 2020 18:42:30 -0500
Glenn Washburn <development@efficientek.com> wrote:

> Here dev is a grub_cryptodisk_t and dev->offset is offset in sectors
> of size native to the cryptodisk device. The sector is correctly
> transformed into native grub sector size, but then added to
> dev->offset which is not transformed. Create function
> grub_disk_from_native_sector to do the native disk sector to grub
> sector size conversion.
> 
> Signed-off-by: Glenn Washburn <development@efficientek.com>
> ---
>  grub-core/disk/cryptodisk.c | 12 +++++-------
>  include/grub/disk.h         |  7 +++++++
>  2 files changed, 12 insertions(+), 7 deletions(-)
> 
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index b87925ad3..b3610a1b6 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -761,10 +761,10 @@ grub_cryptodisk_read (grub_disk_t disk,
> grub_disk_addr_t sector, PRIxGRUB_UINT64_T " with offset of %"
> PRIuGRUB_UINT64_T "\n", size, sector, dev->offset);
>  
> +  sector = sector + dev->offset;
>    err = grub_disk_read (dev->source_disk,
> -			(sector << (disk->log_sector_size
> -				   - GRUB_DISK_SECTOR_BITS)) +
> dev->offset, 0,
> -			size << disk->log_sector_size, buf);
> +			grub_disk_from_native_sector (disk, sector),
> +			0, size << disk->log_sector_size, buf);
>    if (err)
>      {
>        grub_dprintf ("cryptodisk", "grub_disk_read failed with error
> %d\n", err); @@ -821,12 +821,10 @@ grub_cryptodisk_write (grub_disk_t
> disk, grub_disk_addr_t sector, }
>  
>    /* Since ->write was called so disk.mod is loaded but be paranoid
> */
> -  
> +  sector = sector + dev->offset;
>    if (grub_disk_write_weak)
>      err = grub_disk_write_weak (dev->source_disk,
> -				(sector << (disk->log_sector_size
> -					    - GRUB_DISK_SECTOR_BITS))
> -				+ dev->offset,
> +				grub_disk_from_native_sector (disk,
> sector), 0, size << disk->log_sector_size, tmp);
>    else
>      err = grub_error (GRUB_ERR_BUG, "disk.mod not loaded");
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index 316659fee..af9f886d3 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -174,6 +174,13 @@ typedef struct grub_disk_memberlist
> *grub_disk_memberlist_t; /* Return value of grub_disk_get_size() in
> case disk size is unknown. */ #define GRUB_DISK_SIZE_UNKNOWN
> 0xffffffffffffffffULL 
> +/* Convert to grub native disk sized sector from disk sized sector */
> +static inline grub_disk_addr_t
> +grub_disk_from_native_sector (grub_disk_t disk, grub_disk_addr_t
> sector) +{
> +  return sector << (disk->log_sector_size - GRUB_DISK_SECTOR_BITS);
> +}
> +
>  /* This is called from the memory manager.  */
>  void grub_disk_cache_invalidate_all (void);
>  

