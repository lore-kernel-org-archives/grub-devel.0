Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oMCpW-0006GM-ST
	for mharc-grub-devel@gnu.org; Thu, 11 Aug 2022 14:22:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55294)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMCpV-0006ER-Mu
 for grub-devel@gnu.org; Thu, 11 Aug 2022 14:22:49 -0400
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829]:43837)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oMCpU-0002cG-1V
 for grub-devel@gnu.org; Thu, 11 Aug 2022 14:22:49 -0400
Received: by mail-qt1-x829.google.com with SMTP id a4so9437313qto.10
 for <grub-devel@gnu.org>; Thu, 11 Aug 2022 11:22:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=UoXctOe6mQ34m1UeI8rQcuLAayaJyMdieyW+3BiL/xQ=;
 b=JOb0B92J6CvOteoAJyXQWB10YY9hjswa/3DgNTquCZY5qDM8qqc/7oRc+c1tzve+ff
 LCphWIA0tCjGR1PJ8A54F4fJTrRCCSewi0euw2/ycKrxHk7gMHsl70HvoQ43v6p7Dlou
 iUD6X6fKRakUTydm59+5Wjnu4eDlU+YebPdp2UhI+RB+BTq+bfpgtaqjfgrwKY2+kNXt
 Iqag5DYnSfoMfaZyf9PnvuhwSmTcO8Wd4xiGMnwXrwsVOFX9fxOQOmUPCf+IJYCYkOa8
 w2gNkjy9Vau3+EMGEZGwEQfMSCoVKNbZlHdFnJ3l5q34YH7Fz+j1D94SnT2vZ0Rvp9Or
 f27Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=UoXctOe6mQ34m1UeI8rQcuLAayaJyMdieyW+3BiL/xQ=;
 b=owJmMi1qpn+OkBTckNWp4JjQkjA/cnKg2zmTKV0i0H6uSyme9wxXBJ2qzQhoGpdxFs
 0EOvK6IInLk1Ctp7vl6GUBA75+Lqzkdm10dwFo9oS1abmB2U4Gk0zYmU/c8XOrUtkM4Y
 4l2hY2y1KfjB7vSer71qaC2hQI7sI6MVdAPbMVZrAKALljxScfsu85mFtvJVHLKQf+nH
 VwGyH5KPUKLTKdtK/3xve+9oBYOVbVda1c/mfBinzsva42pS0U3Vv/Uk7XoovU6YtYU7
 io9jOxXD7re5DsyvGjNoRYgTX6pojsCn4k2yqfpcr6CduQP546+6GoqILwW5zExTaCpy
 dDqg==
X-Gm-Message-State: ACgBeo05xQt06LQunY1UJW0Rs+X1uVNjqhyJ8NTVCzqjQTQxA3lp0SVH
 Zwp4pKzxovNECXYvnX0D238EhQ==
X-Google-Smtp-Source: AA6agR675yWTOb62aZITy4WHtQ+6txjQzEYgCOkWRP8geEg/6Oft0oJjIUSwbiZqJC87sv1elZhRzw==
X-Received: by 2002:a05:622a:180f:b0:343:70b0:66a8 with SMTP id
 t15-20020a05622a180f00b0034370b066a8mr140826qtc.574.1660242166362; 
 Thu, 11 Aug 2022 11:22:46 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 i21-20020a05620a249500b006b9122642f5sm2625002qkn.75.2022.08.11.11.22.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 11 Aug 2022 11:22:46 -0700 (PDT)
Date: Thu, 11 Aug 2022 13:22:41 -0500
From: Glenn Washburn <development@efficientek.com>
To: Fabian Vogt <fvogt@suse.de>, Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Josselin Poiret <dev@jpoiret.xyz>, Patrick
 Steinhardt <ps@pks.im>, Michael Chang <mchang@suse.com>, Pierre-Louis
 Bonicoli <pierre-louis.bonicoli@libregerbil.fr>, aplanas@suse.de
Subject: Re: [PATCH v3] disk/cryptodisk: When cheatmounting, use the sector
 info of the cheat device
Message-ID: <20220811132241.51cdca8b@crass-HP-ZBook-15-G2>
In-Reply-To: <2848907.e9J7NaK4W3@linux-e202.suse.de>
References: <cover.1590840835.git.ps@pks.im>
 <8075647.T7Z3S40VBb@linux-e202.suse.de>
 <20220613211942.76d843f7@crass-HP-ZBook-15-G2>
 <2848907.e9J7NaK4W3@linux-e202.suse.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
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
X-List-Received-Date: Thu, 11 Aug 2022 18:22:49 -0000

Adding Daniel to this email.

Glenn

On Tue, 14 Jun 2022 15:55:21 +0200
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
> v3: More liberal placement of variable declarations.
> 
>  grub-core/disk/cryptodisk.c | 20 ++++++++++++++++++--
>  1 file changed, 18 insertions(+), 2 deletions(-)
> 
> diff --git a/grub-core/disk/cryptodisk.c b/grub-core/disk/cryptodisk.c
> index c80cf9907..b3c76ef57 100644
> --- a/grub-core/disk/cryptodisk.c
> +++ b/grub-core/disk/cryptodisk.c
> @@ -709,16 +709,31 @@ grub_cryptodisk_open (const char *name, grub_disk_t disk)
>    if (!dev)
>      return grub_error (GRUB_ERR_UNKNOWN_DEVICE, "No such device");
>  
> -  disk->log_sector_size = dev->log_sector_size;
> -
>  #ifdef GRUB_UTIL
>    if (dev->cheat)
>      {
> +      grub_uint64_t cheat_dev_size;
> +      unsigned int cheat_log_sector_size;
> +
>        if (!GRUB_UTIL_FD_IS_VALID (dev->cheat_fd))
>  	dev->cheat_fd = grub_util_fd_open (dev->cheat, GRUB_UTIL_FD_O_RDONLY);
>        if (!GRUB_UTIL_FD_IS_VALID (dev->cheat_fd))
>  	return grub_error (GRUB_ERR_IO, N_("cannot open `%s': %s"),
>  			   dev->cheat, grub_util_fd_strerror ());
> +
> +      /* Use the sector size and count of the cheat device */
> +      cheat_dev_size = grub_util_get_fd_size (dev->cheat_fd, dev->cheat, &cheat_log_sector_size);
> +      if (cheat_dev_size == -1)
> +        {
> +          const char *errmsg = grub_util_fd_strerror ();
> +          grub_util_fd_close (dev->cheat_fd);
> +          dev->cheat_fd = GRUB_UTIL_FD_INVALID;
> +          return grub_error (GRUB_ERR_IO, N_("failed to query size of device `%s': %s"),
> +                             dev->cheat, errmsg);
> +        }
> +
> +      dev->log_sector_size = cheat_log_sector_size;
> +      dev->total_sectors = cheat_dev_size >> cheat_log_sector_size;
>      }
>  #endif
>  
> @@ -732,6 +747,7 @@ grub_cryptodisk_open (const char *name, grub_disk_t disk)
>      }
>  
>    disk->data = dev;
> +  disk->log_sector_size = dev->log_sector_size;
>    disk->total_sectors = dev->total_sectors;
>    disk->max_agglomerate = GRUB_DISK_MAX_MAX_AGGLOMERATE;
>    disk->id = dev->id;

