Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lYlJ8-0007Xi-3L
	for mharc-grub-devel@gnu.org; Tue, 20 Apr 2021 04:00:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42250)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lYlJ5-0007XR-Ts
 for grub-devel@gnu.org; Tue, 20 Apr 2021 04:00:28 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:53692)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lYlJ2-0003Up-I4
 for grub-devel@gnu.org; Tue, 20 Apr 2021 04:00:26 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1618905622;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=OEsSnODFN/MKR4yh1Rf8hMRT1DwGkvyNOmaP8iOjUPU=;
 b=B8RvdQtcP/3AGv+oi0Y1+GBVmzYkmyuEMWb00oviMg/QQJGjQrO7kq79vGI0EK5d+IuwhU
 i3SoK9Y++E2fV6TKy/H1uoO/uqFyPBmtUulvVt0jFZ/VdG3Db0Y0Q7NaAxpX/d094/cYjB
 HmapAd4emzjstkzr8uY+OrQkzwaudVQ=
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com
 [209.85.218.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-342-t86RXbngPgml5OYPNyQeWA-1; Tue, 20 Apr 2021 03:59:49 -0400
X-MC-Unique: t86RXbngPgml5OYPNyQeWA-1
Received: by mail-ej1-f71.google.com with SMTP id
 n10-20020a1709061d0ab029037caa96b8c5so4488224ejh.23
 for <grub-devel@gnu.org>; Tue, 20 Apr 2021 00:59:49 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=OEsSnODFN/MKR4yh1Rf8hMRT1DwGkvyNOmaP8iOjUPU=;
 b=ZOWQ9OmxLsXHbAX/FfNOm6581qRiHiu0n0ymdzAJRlfy38NMIiV7SV8l+M76R+6Vw4
 BucoGZR18MOCAMpI3EbDavPopgfJA/TUgnHXZUHjyHfjjwMm0gmhWQU2IzRcHlV6x6Pz
 Jqth2zQl7oldDhjNvjmjHeOYC475/m/SbUlpCVIVJdag9HWjb+gi2vK9eQ+FYTBGevJ7
 fRjf3DLk01DVERM8zWJn0/WHydk558wQdu/uyeKSEmZyIVDS72fPJrKxnZHlQ9U2XS+u
 52WXCDOi/fq66PfHQmQoTA/bRNS7dPy16CmXPrCv05BSjLESpzTnc/lzXSn3QLOkZREt
 msXw==
X-Gm-Message-State: AOAM533YNQyswPS27NkZ3VCJQjUWwW3/fhDaLlujpw4CiEULHmOkFsYn
 iwgUhaNHlZObbE23mnvpbuJD9poQ7OD9HkYVYgaAYp7o6J0nozGmuyxLO8KhqJwdM5ZhAAcArR3
 gCXzSBKR8r3c=
X-Received: by 2002:a17:906:c04a:: with SMTP id
 bm10mr26107165ejb.521.1618905588144; 
 Tue, 20 Apr 2021 00:59:48 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJzK8RC2Jh8eKo/wNPSkR3wKE/GZkDgE+SvlfUaijptjH5ArEBoLSiSL6BUqUVmh+dDPwQ0wOw==
X-Received: by 2002:a17:906:c04a:: with SMTP id
 bm10mr26107150ejb.521.1618905587962; 
 Tue, 20 Apr 2021 00:59:47 -0700 (PDT)
Received: from omega.lan (ip4-46-39-172-19.cust.nbox.cz. [46.39.172.19])
 by smtp.gmail.com with ESMTPSA id j7sm15293995edv.40.2021.04.20.00.59.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 20 Apr 2021 00:59:47 -0700 (PDT)
Date: Tue, 20 Apr 2021 09:59:45 +0200
From: Carlos Maiolino <cmaiolino@redhat.com>
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: grub-devel@gnu.org, Eric Sandeen <esandeen@redhat.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH] xfs: Print a warning if the filesystem needs to be
 repaired
Message-ID: <20210420075945.n7bzjfeguyssvzsk@omega.lan>
References: <20210419151650.207380-1-javierm@redhat.com>
MIME-Version: 1.0
In-Reply-To: <20210419151650.207380-1-javierm@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=cmaiolino@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=cmaiolino@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Tue, 20 Apr 2021 08:00:28 -0000

> Suggested-by: Eric Sandeen <esandeen@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
> 
>  grub-core/fs/xfs.c | 16 ++++++++++++++++
>  1 file changed, 16 insertions(+)
> 
> diff --git a/grub-core/fs/xfs.c b/grub-core/fs/xfs.c
> index 43023e03fb3..22e7e61d574 100644
> --- a/grub-core/fs/xfs.c
> +++ b/grub-core/fs/xfs.c
> @@ -79,6 +79,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 << 0)        /* filetype in dirent */
>  #define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode chunks */
>  #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
> +#define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 << 4)        /* needs xfs_repair */
>  
>  /*
>   * Directory entries with ftype are explicitly handled by GRUB code.
> @@ -300,6 +301,16 @@ static int grub_xfs_sb_valid(struct grub_xfs_data *data)
>    return 0;
>  }
>  
> +static int
> +grub_xfs_sb_needsrepair(struct grub_xfs_data *data)
> +{
> +  return ((data->sblock.version &
> +           grub_cpu_to_be16_compile_time(XFS_SB_VERSION_NUMBITS)) ==
> +          grub_cpu_to_be16_compile_time(XFS_SB_VERSION_5) &&
> +          data->sblock.sb_features_incompat &
> +          grub_cpu_to_be32_compile_time(XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR));
> +}
> +
>  /* Filetype information as used in inodes.  */
>  #define FILETYPE_INO_MASK	0170000
>  #define FILETYPE_INO_REG	0100000
> @@ -915,6 +926,11 @@ grub_xfs_mount (grub_disk_t disk)
>    if (!grub_xfs_sb_valid(data))
>      goto fail;
>  
> +  if (grub_xfs_sb_needsrepair(data))
> +    {
> +      grub_printf (N_("Filesystem needs repair. Please run a XFS repair tool"));
> +    }
> +

I'm not a grub developer, but from the XFS point of view, this looks fine.

Feel free to add my reviewed tag if it makes sense to you:

Reviewed-by: Carlos Maiolino <cmaiolino@redhat.com>


-- 
Carlos


