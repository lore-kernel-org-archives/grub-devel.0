Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1B7J-0002QJ-NC
	for mharc-grub-devel@gnu.org; Tue, 14 Jun 2022 14:18:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39928)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1B7H-0002Q9-IG
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:18:15 -0400
Received: from mail-qt1-x82b.google.com ([2607:f8b0:4864:20::82b]:39872)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1o1B7F-0007Wg-G0
 for grub-devel@gnu.org; Tue, 14 Jun 2022 14:18:15 -0400
Received: by mail-qt1-x82b.google.com with SMTP id w13so5853581qts.6
 for <grub-devel@gnu.org>; Tue, 14 Jun 2022 11:18:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=xq5kK0jVINrw3HRWG/9UmHW26gheQFxPCNVIpdKF1x8=;
 b=vSSOpO0EXq+ONnuN1D+TsW+Zpg4nLL3cEWE39OeadRnCussyg1S1PNu57pBt5PiwVN
 PKAAT3lE49FgdqBlV13CfoaXtVDIQYCC2YkHaxmPAoDjXwa2nOBn0avk+8XwFK1EecaW
 Xgn09+9w6nFaRnbwP7RZ6rclcVBWDyxUSf1Tvv3KC9KXFRJtgv456wk0VoAFBUi3opZd
 J5oxnfETc9+mYyez4SQGPxx08QNM7khjACatIzy3Sz3qzHTSWCiinOXlQu3W3yb7hHTw
 5AAbYPM1kVz0xuoa4FGyGi8YDWzoH7FepaLfFi/JZ50LoKloXWsYdmqMXj1WObR8mf3E
 mysg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=xq5kK0jVINrw3HRWG/9UmHW26gheQFxPCNVIpdKF1x8=;
 b=eDMOUEjvMtyx5WrfCm1psmnssu8GNumyMiVRYCQJxX/01SR8ySA12sZmLHPRB3gPR1
 U32/FU7cD8/Z9yZRw3g08TeCPi9bPbVF/csmnWw7WIQSr5QfmW+36AGX7CnzmuSeHgPx
 t2ss1YIGpF5LstOjd1qLliShD6O0RyuByJIFUHhTtGh2fbIKyqoQIDt1QpnSFgqxJbhw
 xIhys5ILa9hHnnuR2S/2q6dUZjNPqDPjl0vXH+KVZRD4HoOdnDzt8B5x3VG89TjS24DH
 qDqojFy9LbtkM30qahXFobW8qqyKEIJnX14vwLiXa9QXtZNH9l7tXmV3PVSPZcp84UEd
 ycww==
X-Gm-Message-State: AOAM530p2lywLoNjSraXfVEDIkoXKPl2OJA3cAkoaCANMMOTZJRjWd5u
 VG4Ulbb9HdB3jHQcKFVI/Ah9Nw==
X-Google-Smtp-Source: ABdhPJwsta+rrZL9gUXPaPSMOmbYq1B4Naf/X9XYEac60SCvO733K6tKtv6EesWONuzJ9X0JVmc+VQ==
X-Received: by 2002:a05:622a:34e:b0:305:2f9:9ce1 with SMTP id
 r14-20020a05622a034e00b0030502f99ce1mr5433925qtw.458.1655230692273; 
 Tue, 14 Jun 2022 11:18:12 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 j13-20020ac84c8d000000b00304f55e56e4sm7111248qtv.40.2022.06.14.11.18.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 14 Jun 2022 11:18:11 -0700 (PDT)
Date: Tue, 14 Jun 2022 13:18:01 -0500
From: Glenn Washburn <development@efficientek.com>
To: Fabian Vogt <fvogt@suse.de>
Cc: grub-devel@gnu.org, Josselin Poiret <dev@jpoiret.xyz>, Patrick
 Steinhardt <ps@pks.im>, Michael Chang <mchang@suse.com>, Pierre-Louis
 Bonicoli <pierre-louis.bonicoli@libregerbil.fr>, aplanas@suse.de, Daniel
 Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3] disk/cryptodisk: When cheatmounting, use the sector
 info of the cheat device
Message-ID: <20220614131801.2ecc82d3@crass-HP-ZBook-15-G2>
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
Received-SPF: pass client-ip=2607:f8b0:4864:20::82b;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82b.google.com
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
X-List-Received-Date: Tue, 14 Jun 2022 18:18:16 -0000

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

Reviewed-by: Glenn Washburn <development@efficientek.com>

Glenn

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

