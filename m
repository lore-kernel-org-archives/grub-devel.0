Received: from list by lists.gnu.org with archive (Exim 4.86_2)
	id 1hjimw-0006s1-3Z
	for mharc-grub-devel@gnu.org; Sat, 06 Jul 2019 07:23:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53233)
 by lists.gnu.org with esmtp (Exim 4.86_2)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjimp-0006pO-Ud
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:23:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <leif.lindholm@linaro.org>) id 1hjimo-0008OM-OJ
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:23:23 -0400
Received: from mail-wr1-x442.google.com ([2a00:1450:4864:20::442]:38419)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
 id 1hjimo-0008NN-Fs
 for grub-devel@gnu.org; Sat, 06 Jul 2019 07:23:22 -0400
Received: by mail-wr1-x442.google.com with SMTP id g17so2149149wrr.5
 for <grub-devel@gnu.org>; Sat, 06 Jul 2019 04:23:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
 h=date:from:to:cc:subject:message-id:references:mime-version
 :content-disposition:in-reply-to:user-agent;
 bh=n5Y39x0eObnghugo79zow5GqT7Q314k7OP18+2iZkcE=;
 b=Q3AfNewBtiMsJDxgpCGIlKXnMfVH2VUBKyh/mcGGINzD+SF64uWKBl8jy7hoi/VExq
 7nutk1QBWH34SIwr3U7MmB2cA2sQ469XDJpytPMHTRIxVjPAsrHxZ7iFheXq+Wg3vfP3
 ZRUQCp9LbO2UgkOypiZ+yihl3fbjUMTOxovD04LUF9yGbN2kp4TCfFdMQE70UfFuSigB
 +DjFVPI1I9NvStSU9L+Ui0qVR1cW9P8K7f7MMNcgtllJLPFckM8bFoDWKIZ5Q5vfX+zW
 PQhYG8bL1JZZghtYg9FhBBkkayzStkYKNpNUwtlDnoKCW88z8gGMCs34xXc26RygrEYS
 c9LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:references
 :mime-version:content-disposition:in-reply-to:user-agent;
 bh=n5Y39x0eObnghugo79zow5GqT7Q314k7OP18+2iZkcE=;
 b=p3gc4YeTwEay9sFRA8MUl3LlvkokEdA5MzBNs7hPTw0NPvkjVcgM2pdqEA5NSkX8gH
 c2Td1blEoX0nO2VGUqYlfZsHuIVKAVN80mE4CKFS6B2cueZbAs5ex4KiXHYFRQQp+a6F
 dwdoV/fQehQCaRoyQpXX0A0k36VkFRwUGbT/kn8IkMzqY8lRB7h5yPWVwuaVsc3bqlGp
 KeM14/0UEqOymXXLpnGvCeNCVQIIPAu74tVjGdhShbldsLXSP4MaHeLtD5jGKU38f1iV
 +06+SpbEB9oOEmWgerbuPHoDt44nifTCRy9ao2yBwEB21PXe8kSspgUS6zNA9cVnKc2g
 h81Q==
X-Gm-Message-State: APjAAAV/5Z1PH8vCgmzL+pgJAhOiWxHVdhW7pzt6HJaP5TWaL0IXbo9t
 x+1qOy29hh0rlI+5IgbaxzZ/wg==
X-Google-Smtp-Source: APXvYqxIi/eafQa4GtXmi+9Ldrh0HPxvQ+XdCA/+9VUaxeKysvInsuzd/0eiPUrjpAbDQTFWL3JDjQ==
X-Received: by 2002:adf:c613:: with SMTP id n19mr8861390wrg.109.1562412199508; 
 Sat, 06 Jul 2019 04:23:19 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
 [2a00:1098:0:86:1000:23:0:2])
 by smtp.gmail.com with ESMTPSA id v15sm11217742wru.61.2019.07.06.04.23.18
 (version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
 Sat, 06 Jul 2019 04:23:18 -0700 (PDT)
Date: Sat, 6 Jul 2019 12:23:17 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Dimitri John Ledkov <xnox@ubuntu.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, paravoid@debian.org,
 aarch64-laptops@lists.linaro.org
Subject: Re: [Aarch64-laptops] [PATCH v7 2/2] Add a module for retrieving
 SMBIOS information
Message-ID: <20190706112317.nmwg7i7cm76c4zjo@bivouac.eciton.net>
References: <87ef34zm0i.fsf@gmail.com>
 <CANBHLUjjJNVFXmPnNkTh9_p+J96_eMAtweM4O=eahj768g96HA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANBHLUjjJNVFXmPnNkTh9_p+J96_eMAtweM4O=eahj768g96HA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::442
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
X-List-Received-Date: Sat, 06 Jul 2019 11:23:25 -0000

On Fri, Jul 05, 2019 at 01:58:59PM +0100, Dimitri John Ledkov wrote:
> On Fri, 5 Jul 2019 at 13:48, David Michael <fedora.dm0@gmail.com> wrote:
> >
> > The following are two use cases from Rajat Jain <rajatjain@juniper.net>:
> >
> > 1) We have a board that boots Linux and this board itself can be
> >    plugged into one of different chassis types. We need to pass
> >    different parameters to the kernel based on the "CHASSIS_TYPE"
> >    information that is passed by the bios in the DMI / SMBIOS
> >    tables.
> >
> > 2) We may have a USB stick that can go into multiple boards, and
> >    the exact kernel to be loaded depends on the machine
> >    information (PRODUCT_NAME etc) passed via the DMI.
> >
> > Signed-off-by: David Michael <fedora.dm0@gmail.com>
> 
> Another use case is aarch64 laptops effort. We have the same kernel,
> and the same image bootable and usable across 4 different laptop
> models, with the only difference between them being the DTB to load.
> I was looking at how I can distinguish between the four models and
> automatically pick the right dtb. I did see these patches and was very
> sad when I found out that they didn't get merged.

I very much don't want us to depend on aarch64-laptops-special-sauce
though, so while I want this functionality in GRUB, I do not consider
the aarch64-laptops project an argument for that.

I am working on extending the standalone DtbLoader driver to do this
selection instead, meaning we won't need to roll special installers.
https://git.linaro.org/people/leif.lindholm/edk2.git/log/?h=dtbloader

/
    Leif

> Thank you for rebasing these on top of v2.04. I will try to cherrypick
> them on top of Debian's experimental 2.04 grub and try to build an
> installer "that just boots" without requiring users to pick a
> particular dtb menuentry by hand. There are only dtbs in these images,
> and only one right one for each model.
> 
> (Post install, we have flash-kernel mechanisms to continuously flash
> and use the right dtb, this is needed for the installer's grub to be
> able to detect models and thus boot the right dtb)
> 
> Whilst these laptops might become dtb-free in the future, I expect new
> hardware to come out which would need dtb picker based on SMBIOS info
> again.
> 
> -- 
> Regards,
> 
> Dimitri.
> _______________________________________________
> Aarch64-laptops mailing list
> Aarch64-laptops@lists.linaro.org
> https://lists.linaro.org/mailman/listinfo/aarch64-laptops

