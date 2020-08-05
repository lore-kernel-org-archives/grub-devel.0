Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k3Aod-00069j-HC
	for mharc-grub-devel@gnu.org; Wed, 05 Aug 2020 00:14:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58386)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k3Aoc-00069a-CA
 for grub-devel@gnu.org; Wed, 05 Aug 2020 00:14:10 -0400
Received: from mail-ot1-x342.google.com ([2607:f8b0:4864:20::342]:40923)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1k3Aoa-00045S-56
 for grub-devel@gnu.org; Wed, 05 Aug 2020 00:14:10 -0400
Received: by mail-ot1-x342.google.com with SMTP id h16so12261212oti.7
 for <grub-devel@gnu.org>; Tue, 04 Aug 2020 21:14:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=UxwLKpx+eklzWi45RLev2xLyJLf/oCbW6tyvjFHeAj8=;
 b=U2Z5RZeVG+pfoBTdiAnn3AtutLBZZTCDmPFJv+eOex94NKAuemyWHP9aft/OyxiESk
 PEhKOj2GEzkqOCLmldtBru2Ssp5zPqS8RZqxl4KfNT8oSIbC/nQ0NzEKAmoPCLj0ogsT
 f7X4WOS3Ls5jbK0PF+w1pc88u1JBTOEneJwSlAiPY/gfm9dWVzfWPzHAQ0r3FLWFHzFb
 D+wYfAZisTCuYRCDQM9LXs6i4Rhil517vuT5LBw0Aszg6aIAeSCspWDf/xZMh4xjaoFB
 mtmHH+aGrwbMn2vYht2OgtFabp2QZpzNddEjMftl/XLR1kibmrAdOajpv70KDMwXX1Xs
 daoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=UxwLKpx+eklzWi45RLev2xLyJLf/oCbW6tyvjFHeAj8=;
 b=c5RcTp+XPohZXM1Hrw7r494LSKREk8Gp+7jGFW3UKdoUJNPYy5Yqm7t+bIJf38NTX8
 QXGvW6JttKftJwIt/g4WA9qx4Hav9Hwll64vtBTKW6lN/+s3R2iKe5CTtDaBXpdIPl8o
 9HjdAGTzbvRsHB5wUT9EbdUsm1W6m51YDkZ3J6vItZKhz1e7oxBOz8dfo1ebsUvVmvjN
 zHpAZ6EDV2hv9NVyTTaamKAmlLjAMRYOyyVTvA1mAPciG80SnyB2pqlbp/NsrU0Ikq0R
 FHpmAb8srLmlUQ+Ke3DvfaU/sC7uwhcsDquoIkpMCTeEJ3iUEhW1c9Cl676RmPS58rxR
 4ZDQ==
X-Gm-Message-State: AOAM533cLEbDXm6UTHlEUVGSf/y02CWFOsaU6+FZRcm9bQRAyzC2m/ei
 0rjOMdntnVyh1Ck1pyDGGxnxEA==
X-Google-Smtp-Source: ABdhPJy1pmSWeNj6a/6rVHEJT336m6u+bRNyovFMIC5ROgvXq9WvA97S+2OQXbhnY/IhKn+qrqfj0A==
X-Received: by 2002:a9d:7994:: with SMTP id h20mr1147933otm.317.1596600846010; 
 Tue, 04 Aug 2020 21:14:06 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([189.216.105.24])
 by smtp.gmail.com with ESMTPSA id q62sm195928ooa.12.2020.08.04.21.14.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 04 Aug 2020 21:14:05 -0700 (PDT)
Date: Tue, 4 Aug 2020 23:14:02 -0500
From: Glenn Washburn <development@efficientek.com>
To: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Patrick Steinhardt
 <ps@pks.im>, Daniel Kiper <daniel.kiper@oracle.com>, John Lane
 <john@lane.uk.net>
Subject: Re: [v5][ 4/6] cryptodisk: add support for LUKS1 detached headers
Message-ID: <20200804231402.45b7541b@crass-HP-ZBook-15-G2>
In-Reply-To: <20200611161807.4802-5-GNUtoo@cyberdimension.org>
References: <20200611161807.4802-1-GNUtoo@cyberdimension.org>
 <20200611161807.4802-5-GNUtoo@cyberdimension.org>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2607:f8b0:4864:20::342;
 envelope-from=development@efficientek.com; helo=mail-ot1-x342.google.com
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
X-List-Received-Date: Wed, 05 Aug 2020 04:14:10 -0000

Thanks Denis for taking the lead in trying to get these patches
included.  One issue I've found that make LUKS1 detached header support
unusable is below.

On Thu, 11 Jun 2020 18:18:05 +0200
Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org> wrote:

> From: John Lane <john@lane.uk.net>
> 
> cryptsetup supports having a detached header through the
> --header command line argument for both LUKS1 and LUKS2.
> 
> This adds support for LUKS1 detached headers.
> 
> Signed-off-by: John Lane <john@lane.uk.net>
> GNUtoo@cyberdimension.org: rebase, small fixes, commit message
> Signed-off-by: Denis 'GNUtoo' Carikli <GNUtoo@cyberdimension.org>
> Reviewed-by: Patrick Steinhardt <ps@pks.im>
> ---
> ChangeLog since v4:
> - Added Reviewed-by tag
> ---
>  grub-core/disk/luks.c | 48
> ++++++++++++++++++++++++++++++------------- 1 file changed, 34
> insertions(+), 14 deletions(-)
> 
> diff --git a/grub-core/disk/luks.c b/grub-core/disk/luks.c
> index ffeb679d1..0b20908ac 100644
> --- a/grub-core/disk/luks.c
> +++ b/grub-core/disk/luks.c

...

> @@ -240,13 +254,19 @@ luks_recover_key (grub_disk_t source,
> grub_cryptodisk_t dev, grub_file_t hdr) return grub_crypto_gcry_error
> (gcry_err); }
>  
> +      sector = grub_be_to_cpu32
> (header.keyblock[i].keyMaterialOffset); length = (keysize *
> grub_be_to_cpu32 (header.keyblock[i].stripes)); 
>        /* Read and decrypt the key material from the disk.  */
> -      err = grub_disk_read (source,
> -			    grub_be_to_cpu32 (header.keyblock
> -
> [i].keyMaterialOffset), 0,
> -			    length, split_key);
> +      if (hdr)
> +      {
> +        if (grub_file_seek (hdr, sector * 512))

The return value is properly checked for all the other seeks but this
one.  Without this fixed, cryptomount with a header file on a LUKS
device and properly entered password will exit early with grub_errno
indicating success. However the key will not be properly setup, so the
blocks will decrypt to garbage.

> +          return grub_errno;
> +        if (grub_file_read (hdr, split_key, length) !=
> (grub_ssize_t)length)
> +          return grub_errno;
> +      }
> +      else
> +        err = grub_disk_read (source, sector, 0, length, split_key);
>        if (err)
>  	{
>  	  grub_free (split_key);

