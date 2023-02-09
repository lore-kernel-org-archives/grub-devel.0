Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pQFlq-0006um-Rs
	for mharc-grub-devel@gnu.org; Thu, 09 Feb 2023 17:52:02 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pQFln-0006uW-U9
 for grub-devel@gnu.org; Thu, 09 Feb 2023 17:51:59 -0500
Received: from mail-qt1-x831.google.com ([2607:f8b0:4864:20::831])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pQFll-00071K-LM
 for grub-devel@gnu.org; Thu, 09 Feb 2023 17:51:59 -0500
Received: by mail-qt1-x831.google.com with SMTP id ch10so2864241qtb.11
 for <grub-devel@gnu.org>; Thu, 09 Feb 2023 14:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=NobvDwR8XA4/y4Uwp6vob3HrVjc3MtzMsfudaPcT5VE=;
 b=q1zjg6u/YL1zjF3sdUPYq7lc7xmw12b7T/r20n3HEAL5x5xyMUDEFmXicoFmT7X6dc
 pjN/C9YmHYgLIf6nrQWjUrT3w9aaI5owQcHf/nRPcn2DD0GsCZGv/HHt1vxJJ2Kwi2GP
 w0r0r31okYOEIYUr+U8gIIuk1mgNPARcQ4MVDwxjpIZHk6QR3582PPgDJ9hF1zgZZPlJ
 Pq0JVF7M/ZH+FZ5W6axf9HdczDvGNnDKu20xzGxGwy4dquDumeNV4vGJii2EXnJX6c6p
 p0Xatl8X2rd/nrSxW8EhJzYmDIrJCExahda586PBBTRskOP5bPWWffV6bLxfGRRrsIrR
 CVmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=NobvDwR8XA4/y4Uwp6vob3HrVjc3MtzMsfudaPcT5VE=;
 b=q4FgGfH9P8tB+PlWQ6r/i+tciQIeP5BNVZWo5ee0qIU2hZsp4juYmlTKvCX3Ubn9Xp
 YUMwYthndO/R3QEXngIgfzcuiLm9gLzIEj21Kd/arg9Ycut+04qTzB4scc6TSkPsEG+c
 NFbZPLpcDUqRJcyyD4dX1yHj9nRLGcP0fgROmswtN5qSSrIWr1NE+aJivAf6dpBzQj8M
 fpQzU7iLAvMH31qevNMMcNduxhCjy2mY4Y9NYPBlxKo1AG10YZOr1MacUezG4D2ltXL9
 Am6zbPGcOPaKtIRpJWiKJ+3JTQh9vBX5A58L05TFuZ5AgBOwZwLY7TZdbWf4/PwON4I5
 HwWg==
X-Gm-Message-State: AO0yUKUy0KcGeQt7l/pBWmeTgN6oBVzQPxk5KzRO/PgK6eCJwduo88Ct
 m3dlRUL0sEVTjukW4SWJ8g4bhXy67Z634N3p
X-Google-Smtp-Source: AK7set+1h67K8xeVSIIQZS1MN7Oxs07nXtoEJ1aPqQXOlc6kEj1ooSq4ZbIZZVTXYOgZi1GfgSwu0Q==
X-Received: by 2002:ac8:5ad5:0:b0:3b8:6824:e3ef with SMTP id
 d21-20020ac85ad5000000b003b86824e3efmr23221238qtd.48.1675983116098; 
 Thu, 09 Feb 2023 14:51:56 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 u64-20020ae9d843000000b0071b368cf074sm2210999qkf.118.2023.02.09.14.51.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Feb 2023 14:51:55 -0800 (PST)
Date: Thu, 9 Feb 2023 16:51:48 -0600
From: Glenn Washburn <development@efficientek.com>
To: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, dkiper@net-space.pl,
 avnish.chouhan@ibm.com, mamatha4@linux.vnet.ibm.com
Subject: Re: [PATCH V2] grub-core: modify sector by sysfs as disk sector
Message-ID: <20230209165148.797edc2b@crass-HP-ZBook-15-G2>
In-Reply-To: <20230209073914.2388627-1-mchauras@linux.vnet.ibm.com>
References: <0230203044043.343097-1-mchauras@linux.vnet.ibm.com>
 <20230209073914.2388627-1-mchauras@linux.vnet.ibm.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::831;
 envelope-from=development@efficientek.com; helo=mail-qt1-x831.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 09 Feb 2023 22:52:00 -0000

On Thu,  9 Feb 2023 13:09:16 +0530
Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com> wrote:

> The disk sector size provided by sysfs file system considers the
> sector size of 512 irrespective of disk sector size, Thus
> causing the read by grub to an incorrect offset from what was
> originally intended.
> 
> Considering the 512 sector size of sysfs data the actual sector
> needs to be modified corresponding to disk sector size.
> 
> Signed-off-by: Mukesh Kumar Chaurasiya <mchauras@linux.vnet.ibm.com>
> ---
>  grub-core/osdep/linux/hostdisk.c | 8 +++++---
>  include/grub/disk.h              | 7 +++++++
>  2 files changed, 12 insertions(+), 3 deletions(-)
> 
> diff --git a/grub-core/osdep/linux/hostdisk.c
> b/grub-core/osdep/linux/hostdisk.c index 07058f63a..fd0769e3b 100644
> --- a/grub-core/osdep/linux/hostdisk.c
> +++ b/grub-core/osdep/linux/hostdisk.c
> @@ -198,7 +198,8 @@ have_devfs (void)
>  #pragma GCC diagnostic ignored "-Wformat-nonliteral"
>  
>  static int
> -grub_hostdisk_linux_find_partition (char *dev, grub_disk_addr_t
> sector) +grub_hostdisk_linux_find_partition (const grub_disk_t disk,
> char *dev,
> +                                    grub_disk_addr_t sector)
>  {
>    size_t len = strlen (dev);
>    const char *format;
> @@ -263,7 +264,8 @@ grub_hostdisk_linux_find_partition (char *dev,
> grub_disk_addr_t sector) if (fstat (fd, &st) < 0
>  	  || !grub_util_device_is_mapped_stat (&st)
>  	  || !grub_util_get_dm_node_linear_info (st.st_rdev, 0, 0,
> &start))
> -	start = grub_util_find_partition_start_os (real_dev);
> +        start = grub_disk_to_native_sector (disk,
> +
> grub_util_find_partition_start_os (real_dev)); /* We don't care about
> errors here.  */

There needs to be a space to tab conversion here on both lines. Perhaps
Daniel you can do this when merging.

Glenn

>    grub_errno = GRUB_ERR_NONE;
>  
> @@ -344,7 +346,7 @@ grub_util_fd_open_device (const grub_disk_t disk,
> grub_disk_addr_t sector, int f && strncmp (dev, "/dev/", 5) == 0)
>        {
>  	if (sector >= part_start)
> -	  is_partition = grub_hostdisk_linux_find_partition (dev,
> part_start);
> +	  is_partition = grub_hostdisk_linux_find_partition (disk,
> dev, part_start); else
>  	  *max = part_start - sector;
>        }
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index 25c141ea2..071b2f7df 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -208,6 +208,13 @@ grub_disk_from_native_sector (grub_disk_t disk,
> grub_disk_addr_t sector) return sector << (disk->log_sector_size -
> GRUB_DISK_SECTOR_BITS); }
>  
> +/* Convert from GRUB native disk sized sector to disk sized sector.
> */ +static inline grub_disk_addr_t
> +grub_disk_to_native_sector (grub_disk_t disk, grub_disk_addr_t
> sector) +{
> +  return sector >> (disk->log_sector_size - GRUB_DISK_SECTOR_BITS);
> +}
> +
>  /* This is called from the memory manager.  */
>  void grub_disk_cache_invalidate_all (void);
>  

