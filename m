Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lc2c3-0005I8-4F
	for mharc-grub-devel@gnu.org; Thu, 29 Apr 2021 05:05:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:56800)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lc2c1-0005F3-1K
 for grub-devel@gnu.org; Thu, 29 Apr 2021 05:05:33 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124]:46728)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <cmaiolino@redhat.com>)
 id 1lc2bx-000448-QH
 for grub-devel@gnu.org; Thu, 29 Apr 2021 05:05:31 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1619687127;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=kwCd0ypE1UXhgSUeogry9ouIhWoacnK4ONIZXmAt/UI=;
 b=gi18lanj1PA/b/IlkY3I6nQasTh+/pTKAjK0izvrswTLPnCIzcej3KDzrYzNVFey6m8bz/
 qlQLlEj9F/n8cRZgwMhchVzBTSVGCsPli4Dvjp88R+TN4S/NZ+0FFTyQD8evIv7pdENXC0
 gGsfjSEYX4/mFCNE+Bzsae0j76kWxns=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) (Using TLS) by relay.mimecast.com with ESMTP id
 us-mta-296-fqj6OPc7NeiLkmkRUflfuw-1; Thu, 29 Apr 2021 05:05:25 -0400
X-MC-Unique: fqj6OPc7NeiLkmkRUflfuw-1
Received: by mail-wr1-f71.google.com with SMTP id
 o14-20020a5d474e0000b029010298882dadso23752701wrs.2
 for <grub-devel@gnu.org>; Thu, 29 Apr 2021 02:05:24 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to;
 bh=kwCd0ypE1UXhgSUeogry9ouIhWoacnK4ONIZXmAt/UI=;
 b=kZnU9Cxtir4RiBrnNSjBEmcx1ZdlVaDT9XF3IpX2KIufFSR0CCRkDbGLlXOQYaiO4U
 vR9GyHC4P+l+OS/vouc35YuQUwhZv4qiKIkGDoAB7YwyjT+/wDkytWqgU/lGHEUXaEM6
 T1dFmtZNJ8i16GBuzvJIrJjyLQ7rOn4MhtHya50Y4FnDRRNSnhzX1MInS5Mxt5rHnee1
 7hcOgkqBZZ4XUcV8kwqJhlS15/3OJrbn9rBsK43J6a5lOwh+fQYZ/mij+wCduHvN8HlL
 6oVLQFKtHVMixZL6QxBEMQvuNAzixQqrd3Mpc7SIYHyc+8mu8v5Cd82QZgJ3GnhbJ33Y
 fA0A==
X-Gm-Message-State: AOAM533pGkroywLnfrf4Rg5TB64CbrJNf10TpU2jvaVbzlNsi2vh6uQT
 u3XtabvntvrsYWDuUbZUpGma34YW2gxp16WLlg+cgP9L8xZxlA3hlflem79R0E51oQGy9n9AuTw
 JkcYa6XxiJmR/16EndzFfTe5bK+9EZyiyAPZMb4QTTNkz0b40z5C3vwYniKfktAi5
X-Received: by 2002:a5d:6544:: with SMTP id z4mr34607730wrv.246.1619687123413; 
 Thu, 29 Apr 2021 02:05:23 -0700 (PDT)
X-Google-Smtp-Source: ABdhPJwk095AeW1FiX1zlIpBwD/GUGtLRU3+Z6dWVlWYrKKk5pCczDh1m64ARTFk1kkqKKs+IIIeLA==
X-Received: by 2002:a5d:6544:: with SMTP id z4mr34607711wrv.246.1619687123165; 
 Thu, 29 Apr 2021 02:05:23 -0700 (PDT)
Received: from omega.lan (ip4-46-39-172-19.cust.nbox.cz. [46.39.172.19])
 by smtp.gmail.com with ESMTPSA id t10sm6801473wmf.16.2021.04.29.02.05.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Apr 2021 02:05:22 -0700 (PDT)
Date: Thu, 29 Apr 2021 11:05:20 +0200
From: Carlos Maiolino <cmaiolino@redhat.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH] xfs: Print a warning if the filesystem needs to be
 repaired
Message-ID: <20210429090520.zryruetjqn6yw4pz@omega.lan>
References: <20210419151650.207380-1-javierm@redhat.com>
 <CAEaD8JOmo2ncD9uguLexpxZaG83kOuj5WqVXADR3Y_8xxfbq=Q@mail.gmail.com>
 <a2f7bc9e-be97-edf0-3301-b175a17143a9@redhat.com>
MIME-Version: 1.0
In-Reply-To: <a2f7bc9e-be97-edf0-3301-b175a17143a9@redhat.com>
Authentication-Results: relay.mimecast.com;
 auth=pass smtp.auth=CUSA124A263 smtp.mailfrom=cmaiolino@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Received-SPF: pass client-ip=170.10.133.124; envelope-from=cmaiolino@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -29
X-Spam_score: -3.0
X-Spam_bar: ---
X-Spam_report: (-3.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.22,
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
X-List-Received-Date: Thu, 29 Apr 2021 09:05:33 -0000

On Thu, Apr 22, 2021 at 05:15:31PM +0200, Javier Martinez Canillas wrote:
> Hello Vladimir,
> 
> On 4/22/21 4:56 PM, Vladimir 'phcoder' Serbinenko wrote:
> > Filesystems are not mounted in GRUB. This patch will result in GRUB
> > outputting a warning on every access to any XFS that has this flag set,
> > even if it is not related to further booting. It will create an excessive
> > noise. FS drivers shouldn't print anything except dprintf's

I see. Good to know, thanks for the information.


> Do you think we should just ignore the flag then and drop this patch or it is
> worth to have some debugging printouts with grub_dprintf("xfs", ... ) ?

If I understand this correctly, grub can simply ignore the flag, which will make
it attempt to read the filesystem anyway.

Although, if it fails to read the FS for 'some reason', maybe it can print out
a debug message then saying such flag was set in the filesystem? This may give
some extra information to the user?!

Cheers.


-- 
Carlos


