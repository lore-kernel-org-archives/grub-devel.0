Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lZVWN-0008C8-A1
	for mharc-grub-devel@gnu.org; Thu, 22 Apr 2021 05:21:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:32870)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lZVWE-000856-5V
 for grub-devel@gnu.org; Thu, 22 Apr 2021 05:21:07 -0400
Received: from us-smtp-delivery-124.mimecast.com ([216.205.24.124]:27845)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lZVW5-0004Va-6j
 for grub-devel@gnu.org; Thu, 22 Apr 2021 05:21:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1619083255;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=54MYSAKtYNJr0oKP5SQbRVS9KfengF8YjVLHXnrqQlc=;
 b=D3b8N32QzK544rtDjuCcEZU60DTH24wyzvnYRx9oiDB+8EU6prN1x5UFBLjZdbbQTCurTC
 3BNz/+NkjUI6YcOsTb9KM9mZJASYdQYAaiN1JWfG5rSvDdY5G68Lb+NwEGys6N43zAUSc8
 XLg/BXzwe3Ck6GTYFZ53Io9k5QmhtzE=
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com
 [209.85.218.69]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-165-URTssDOJOteWBA8b-J8-Hw-1; Thu, 22 Apr 2021 05:20:53 -0400
X-MC-Unique: URTssDOJOteWBA8b-J8-Hw-1
Received: by mail-ej1-f69.google.com with SMTP id
 n10-20020a1709061d0ab029037caa96b8c5so7018342ejh.23
 for <grub-devel@gnu.org>; Thu, 22 Apr 2021 02:20:53 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=54MYSAKtYNJr0oKP5SQbRVS9KfengF8YjVLHXnrqQlc=;
 b=o69jSdcBHFLfsID+up9w/FFyGEOPHbe473FRcR2PKrijGcqGg08LB0tOS0nqx8cZWb
 z62Dp/XC7k4jVe5tjSf0g1TVB23BFlgbX+00zEkXlDBEzKCEAk/cyR9kdgZ+dg9TkoQN
 hOVO2rWHE1Hfv8tgfs3TmAuWH4KxjRXgj8xdV9RpKpf+N7uZ1g/7yCpP49OgZbAaNpK5
 qpY3wGcRW8VS5fSJ2EJM6jO9DYTnpoL7afWSXe0RRqXBFTBYy+0zLP+y4YIec5VIQBag
 BiHRNvBRCS5LRRFfOlKpFq5LWVYYS7ukBfzcz6vwRmymjb/6Qw2o/jqBQsXzIpjMpve+
 U3jQ==
X-Gm-Message-State: AOAM5332ysKYDemyWJPvuFsJo2Z2hp0fuOwzVyvNrq40fQwXwpym+dzg
 XJXzLIPx6pkQhfOO3dubmSymmfI7tfIDb7OKqRMfeszdy2hbZUipEV8Ig2q/UEF0E8IFzj8vZID
 WyDLC0KvJw7XQyh8CjpVNgIDoMZGhvkVeBpXZ20wp8Qy4rS5Q1nTo56LN2rYHwAK3
X-Received: by 2002:a17:906:b355:: with SMTP id
 cd21mr2294190ejb.504.1619083252350; 
 Thu, 22 Apr 2021 02:20:52 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwlMHKVqbyWcQywXEKe6bVBqwaDcm8siyWZquxCdd15GE9okvPaUquvpyQEd92UU5owc4vSbg==
X-Received: by 2002:a17:906:b355:: with SMTP id
 cd21mr2294166ejb.504.1619083252042; 
 Thu, 22 Apr 2021 02:20:52 -0700 (PDT)
Received: from omega.lan (ip4-46-39-172-19.cust.nbox.cz. [46.39.172.19])
 by smtp.gmail.com with ESMTPSA id t15sm1534223edr.55.2021.04.22.02.20.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 22 Apr 2021 02:20:51 -0700 (PDT)
Date: Thu, 22 Apr 2021 11:20:49 +0200
From: Carlos Maiolino <cmaiolino@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Javier Martinez Canillas <javierm@redhat.com>,
 Eric Sandeen <esandeen@redhat.com>
Subject: Re: [PATCH] xfs: Print a warning if the filesystem needs to be
 repaired
Message-ID: <20210422092049.36xgqj36iejw75q2@omega.lan>
References: <20210419151650.207380-1-javierm@redhat.com>
 <20210420134900.ff6p2urawxlaqimm@tomti.i.net-space.pl>
MIME-Version: 1.0
In-Reply-To: <20210420134900.ff6p2urawxlaqimm@tomti.i.net-space.pl>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=cmaiolino@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=216.205.24.124; envelope-from=cmaiolino@redhat.com;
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
X-List-Received-Date: Thu, 22 Apr 2021 09:21:07 -0000

Hi Daniel

> > --- a/grub-core/fs/xfs.c
> > +++ b/grub-core/fs/xfs.c
> > @@ -79,6 +79,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
> >  #define XFS_SB_FEAT_INCOMPAT_FTYPE      (1 << 0)        /* filetype in dirent */
> >  #define XFS_SB_FEAT_INCOMPAT_SPINODES   (1 << 1)        /* sparse inode chunks */
> >  #define XFS_SB_FEAT_INCOMPAT_META_UUID  (1 << 2)        /* metadata UUID */
> > +#define XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR (1 << 4)        /* needs xfs_repair */
> 
> s/XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR/XFS_SB_FEAT_INCOMPAT_NEEDS_REPAIR/

I believe Javier got this from kernel, I wonder if it doesn't make sense to keep
the flags names consistent with kernel?


> 
> > +          grub_cpu_to_be16_compile_time(XFS_SB_VERSION_5) &&
> 
> Hmmm... Is XFS_SB_FEAT_INCOMPAT_NEEDSREPAIR flag available for
> XFS_SB_VERSION_5 only? Should not we use ">=" instead of "=="?
> Does not older XFS versions support this flag?

No, only xfs V5 superblock supports needsrepair flag.

Hope it helps somehow.

Cheers.

-- 
Carlos


