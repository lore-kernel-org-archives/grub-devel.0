Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jGRr8-0004du-MJ
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2020 14:31:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:35177)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <julian.klode@canonical.com>) id 1jGRr6-0004c5-Eq
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:31:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <julian.klode@canonical.com>) id 1jGRr5-0002tl-9g
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:31:20 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:50190)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <julian.klode@canonical.com>)
 id 1jGRr5-0002sa-48
 for grub-devel@gnu.org; Mon, 23 Mar 2020 14:31:19 -0400
Received: from mail-wr1-f69.google.com ([209.85.221.69])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <julian.klode@canonical.com>) id 1jGRr2-00088a-TV
 for grub-devel@gnu.org; Mon, 23 Mar 2020 18:31:16 +0000
Received: by mail-wr1-f69.google.com with SMTP id v6so7704846wrg.22
 for <grub-devel@gnu.org>; Mon, 23 Mar 2020 11:31:16 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id
 :accept-language:references:mime-version:content-disposition
 :in-reply-to;
 bh=Svf+hATIWiZhy3kQfea55ZBjLjl8bmz8qcfULFjE58s=;
 b=TsWwOKU0/+uI/fMU93iIcL7xsqG94/xSExICQCfmWWm2GH1xaP4YrCwE3QHDCFPl8E
 fXrpzK7YtSo7J3sonew4CoMgnADMj7jycoO/z4TPkGiUAM5K1BUY+rNT8CzcoFcyJUTR
 esnkB2Z1AGwyMNgX9/tf+PjCWiAErawXa1roAhVZxmHXCn5Xm2zLaGxylmvzGlIK2HvJ
 8OBnwXHfVGftm+rxJ/5UZZE6FIhP4P9o05pBixueJG1TbCG/j9lQx+GeknxwsNHhgpOz
 zI/1882zkJ6sLVFz6Sg+xwCI6zcXzU7ZA256kVPNGALdW35l7eQt3xZlO7DoJv5nFzqK
 IwNw==
X-Gm-Message-State: ANhLgQ2k1UqbyVY8GFrX8sNv5GSEIoDbAjNiaPLfJHNhuFB5F+gHtutU
 B6nrD6UALT780t5OhXkwI7eghPcknoBGls5vuoSiA+EiSv8HVb/r667+1yr8BtFHwxbsb8ZGWUN
 9JORqSqD5z7JoNprzaL5DBDl01f3+
X-Received: by 2002:adf:a490:: with SMTP id g16mr31374079wrb.42.1584988275953; 
 Mon, 23 Mar 2020 11:31:15 -0700 (PDT)
X-Google-Smtp-Source: ADFU+vtU/rpShgEhEvCgynPg1rYa7+QUqKmSRSkWil3FDbGPcfM0E0HnXv8GJZe9OmFW7cEsZ9DOjg==
X-Received: by 2002:adf:a490:: with SMTP id g16mr31374058wrb.42.1584988275643; 
 Mon, 23 Mar 2020 11:31:15 -0700 (PDT)
Received: from jak-t480s (dslb-188-107-024-243.188.107.pools.vodafone-ip.de.
 [188.107.24.243])
 by smtp.gmail.com with ESMTPSA id a192sm590764wme.5.2020.03.23.11.31.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 23 Mar 2020 11:31:14 -0700 (PDT)
Date: Mon, 23 Mar 2020 19:31:12 +0100
From: Julian Andres Klode <julian.klode@canonical.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Tianjia Zhang <tianjia.zhang@linux.alibaba.com>
Subject: Re: [PATCH] grub.d: Use linuxefi and initrdefi commands if platform
 is efi
Message-ID: <20200323183112.qkk6ilppt5iwz6fv@jak-t480s>
Accept-Language: de-DE, de, en-GB, en-US, en
References: <20200323115315.5941-1-tianjia.zhang@linux.alibaba.com>
 <e9266352-2dd1-5093-3cec-aa08d4c82079@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <e9266352-2dd1-5093-3cec-aa08d4c82079@redhat.com>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Mon, 23 Mar 2020 18:31:21 -0000

On Mon, Mar 23, 2020 at 07:26:59PM +0100, Javier Martinez Canillas wrote:
> On 3/23/20 12:53 PM, Tianjia Zhang wrote:
> > When the platform is EFI platform, use 'linuxefi' and 'initrdefi'
> > commands instead of 'linux' and 'initrd'.
> >
> 
> These two commands are added by most distros as a part of their Secure Boot
> patch-set, but aren't present in upstream GRUB so this patch doesn't apply.

I was about to say that at least in Ubuntu, linux automatically loads
via EFI and then falls back to native grub kernel loading if that
does not work (and it's not on secure boot). Which IMO is the right
thing to do.

Also the other point is that this actually breaks stuff if you install
both MBR and EFI bootloaders. Which is something you actually should
be doing because you still want to be able to boot even if user switches
their BIOS from UEFI to BIOS or vice versa or other shenanigans.

-- 
debian developer - deb.li/jak | jak-linux.org - free software dev
ubuntu core developer                              i speak de, en

