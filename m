Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o0w9q-0007jw-Nv
	for mharc-grub-devel@gnu.org; Mon, 13 Jun 2022 22:19:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33678)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o0w9p-0007jo-EA
 for grub-devel@gnu.org; Mon, 13 Jun 2022 22:19:53 -0400
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731]:40552)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o0w9n-0001tF-Ed
 for grub-devel@gnu.org; Mon, 13 Jun 2022 22:19:53 -0400
Received: by mail-qk1-x731.google.com with SMTP id o73so5444392qke.7
 for <grub-devel@gnu.org>; Mon, 13 Jun 2022 19:19:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=2hCUCoKLgi7RBC0XWiE7v46z5OS2d2i8fs7BlFQ15y0=;
 b=KmDq4aYXbAdRqQbI7oUVHFvTOqw+jZSvkOUw1jpP3NvsQPQerZ3jTzS1GJlxJhpbKT
 CD7PQFzStS0yNgvIcgpp4C/iF5O1/BYDcKA5+af8Mhpd+M8jFVgfNt6/o8SGhpAsCy7c
 GKvKAjIRqzNaP9urR0zVKQWO+xY4xxk/Xr13Y1bdlRed/TLPdOBMOMUkLZBMrWx0drK5
 I1Qo6wivBgGWc2NT5HI9xkuPzvWpXBvdyRnUaF7y0LlgifuqdHrGukeA/IJQXG7uS8yk
 HWug4g1F7OoZ+sT1+6sL4ZrvX6QuCKRVu7aN6zHBbB3RrkGU72/Q4UCBDrw2RL8fntNN
 2UCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=2hCUCoKLgi7RBC0XWiE7v46z5OS2d2i8fs7BlFQ15y0=;
 b=MLZXG/LQg8Ukf6BWsFHvaJMEWxSu0ZaPNTpZtPxlcTXWny18+TLmCYgVUGkRNVFt7D
 HVfYfynk+tqHuSzGnekZlboad8/ElFeEI2+BQ+rfHHhaS8odZ2d6+z4K+aHF59LyakEn
 7ixFNgu+uN8MVFtxpZLnJAxy08Ed6VkMgcG97tRle5ofJIwiVoHlgJs/WvP0uQDGmSGB
 2bz43GRd0iufWgEMxesmaqQxcgKczHvk0lQM8Mwg7HgnW4iHFZjXMlpDUAHLrxUuqCQk
 2SzmZu5pvX9Z3QMRnsCb56EdAjs2eGU1keGgIJCoVxu7cKOxKCa7XCHOCV/ZQv+NUDZ8
 fSaA==
X-Gm-Message-State: AOAM532hwqeYzFMlD4ZJqB9tBjdA/KLevTPXGTVMGQIBMKXUI1WLxzsX
 bdxkW3zQM7285yVQh4t04ligHoK0IbfbZg==
X-Google-Smtp-Source: ABdhPJxES+8ZaAuC0G7eDC2QfC0xZIHLqHVkD85ibwiHe3VoBYRFB92efoSOa6JMJwx6hi6rMAzvTQ==
X-Received: by 2002:a05:620a:142a:b0:6a6:8a05:f862 with SMTP id
 k10-20020a05620a142a00b006a68a05f862mr2380218qkj.11.1655173189727; 
 Mon, 13 Jun 2022 19:19:49 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 o7-20020ac841c7000000b0030515120916sm6071303qtm.44.2022.06.13.19.19.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 13 Jun 2022 19:19:49 -0700 (PDT)
Date: Mon, 13 Jun 2022 21:19:42 -0500
From: Glenn Washburn <development@efficientek.com>
To: Fabian Vogt <fvogt@suse.de>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>, Josselin Poiret
 <dev@jpoiret.xyz>, Patrick Steinhardt <ps@pks.im>, Michael Chang
 <mchang@suse.com>, Pierre-Louis Bonicoli
 <pierre-louis.bonicoli@libregerbil.fr>, aplanas@suse.de
Subject: Re: [PATCH v2] disk/cryptodisk: When cheatmounting, use the sector
 info  of the cheat device
Message-ID: <20220613211942.76d843f7@crass-HP-ZBook-15-G2>
In-Reply-To: <8075647.T7Z3S40VBb@linux-e202.suse.de>
References: <cover.1590840835.git.ps@pks.im> <877da6rf6s.fsf@jpoiret.xyz>
 <20220520191353.2d55b59a@crass-HP-ZBook-15-G2>
 <8075647.T7Z3S40VBb@linux-e202.suse.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::731;
 envelope-from=development@efficientek.com; helo=mail-qk1-x731.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 14 Jun 2022 02:19:53 -0000

On Mon, 13 Jun 2022 16:29:48 +0200
Fabian Vogt <fvogt@suse.de> wrote:

> When using grub-probe with cryptodisk, the mapped block device from the host
> is used directly instead of decrypting the source device in GRUB code.
> In that case, the sector size and count of the host device needs to be used.
> This is especially important when using luks2, which does not assign
> total_sectors and log_sector_size when scanning, but only later when the
> segments in the JSON area are evaluated. With an unset log_sector_size,
> grub_open_device complains.
> 
> This fixes grub-probe failing with
> "error: sector sizes of 1 bytes aren't supported yet."
> 
> Signed-off-by: Fabian Vogt <fvogt@suse.de>
> ---
> v2: Moved new code from grub_cryptodisk_cheat_mount to grub_cryptodisk_open,
>     which allowed to simplify the code a bit. Also improved error handling.

Yes, I like this patch even better.

> 
>  grub-core/disk/cryptodisk.c | 22 ++++++++++++++++++++--
>  1 file changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index c80cf9907..14e105b84 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -686,6 +686,11 @@ static grub_err_t
>  grub_cryptodisk_open (const char *name, grub_disk_t disk)
>  {
>    grub_cryptodisk_t dev;
> +#ifdef GRUB_UTIL
> +  grub_uint64_t cheat_dev_size;
> +  unsigned int cheat_log_sector_size;
> +  const char *errmsg;
> +#endif

I think these variable declarations would be better put ...

>  
>    if (grub_memcmp (name, "crypto", sizeof ("crypto") - 1) != 0)
>      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "No such device");
> @@ -709,8 +714,6 @@ grub_cryptodisk_open (const char *name, grub_disk_t disk)
>    if (!dev)
>      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "No such device");
>  
> -  disk->log_sector_size = dev->log_sector_size;
> -
>  #ifdef GRUB_UTIL
>    if (dev->cheat)
>      {

... here.

> @@ -719,6 +722,20 @@ grub_cryptodisk_open (const char *name, grub_disk_t disk)
>        if (!GRUB_UTIL_FD_IS_VALID (dev->cheat_fd))
>  	return grub_error (GRUB_ERR_IO, N_("cannot open `%s': %s"),
>  			   dev->cheat, grub_util_fd_strerror ());
> +
> +      /* Use the sector size and count of the cheat device */
> +      cheat_dev_size = grub_util_get_fd_size (dev->cheat_fd, dev->cheat, &cheat_log_sector_size);
> +      if (cheat_dev_size == -1)
> +        {
> +          errmsg = grub_util_fd_strerror ();
> +          grub_util_fd_close (dev->cheat_fd);
> +          dev->cheat_fd = GRUB_UTIL_FD_INVALID;
> +          return grub_error (GRUB_ERR_IO, N_("failed to query size of device `%s': %s"),
> +                             dev->cheat, errmsg);
> +        }
> +
> +      dev->log_sector_size = cheat_log_sector_size;
> +      dev->total_sectors = cheat_dev_size >> dev->log_sector_size;

Small nit, I think it reads better to have "cheat_dev_size >>
cheat_log_sector_size".

>      }
>  #endif
>  
> @@ -732,6 +749,7 @@ grub_cryptodisk_open (const char *name, grub_disk_t disk)
>      }
>  
>    disk->data = dev;
> +  disk->log_sector_size = dev->log_sector_size;
>    disk->total_sectors = dev->total_sectors;
>    disk->max_agglomerate = GRUB_DISK_MAX_MAX_AGGLOMERATE;
>    disk->id = dev->id;

Regardless whether the suggestions above are made:
Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

