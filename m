Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gpWrB-0004Ij-Di
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2019 06:19:37 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48094)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gpWr9-0004HK-CJ
	for grub-devel@gnu.org; Fri, 01 Feb 2019 06:19:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1gpWr8-0004C5-DQ
	for grub-devel@gnu.org; Fri, 01 Feb 2019 06:19:35 -0500
Received: from mail-wm1-x341.google.com ([2a00:1450:4864:20::341]:36571)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1gpWr8-0004AW-4N
	for grub-devel@gnu.org; Fri, 01 Feb 2019 06:19:34 -0500
Received: by mail-wm1-x341.google.com with SMTP id p6so5795001wmc.1
	for <grub-devel@gnu.org>; Fri, 01 Feb 2019 03:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=2dEKUqJRQiovVWTXzilJQbdUopnT+sD8n9hxU2iPP6U=;
	b=KphGxLMBBWnMW4Qiyfay3k0nvuOCM3d1DR0bLPANF3RHkFlDgSe1sgANTZVm0Xarl+
	Se1cdDXuKTzjXG3JXeDnNa3VPjCWLDNttFcWWBvGGHoTSJ0G91kQb1PNqfE0MBgep6Ey
	6H877I0V3f/uqyCtMZN5DEzFHYw5kMvz6kHtU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=2dEKUqJRQiovVWTXzilJQbdUopnT+sD8n9hxU2iPP6U=;
	b=g9D4I2gFPFINYDKQF9SFUzK8Vki8NJnRbFXwg5y/o/r1xVRl/uCq2QXjCaz7xVTUDc
	qiENLVUyCk3l8S/vu7myQHYOtsHc+7jLxkGSyJxVJGCPhbWfisAociityjJr0Cul96fZ
	SGqv3qEtGsuG7le/UodLYHd5/b/4Acok95AcNlQY8aNAF9RyRppmW9kjPmpifJpv/e7c
	f6S4uqRl2/PYwqH1SgLdThnTDM5dE6JHLuuWxrGe/C7htWbCemWLPe0++89dRiMMvqpa
	oNeTXJHC9/jqIa2Dqhh6fT2Y87feN6L/3JRgUNyo8MdGoUNv9i9BnFgugFeAKq/XcnSw
	KD4A==
X-Gm-Message-State: AHQUAuYN7dklqPq0KXLti8U52xA7+Im7MMjLvOL8q9WDS1H4br2gotR2
	leCt5lrEnvSXgNVe4Iswt9z79w==
X-Google-Smtp-Source: AHgI3IYmKQdTNnc8AFWyUglLppaUpXHhNLCkd1TGvAtizom+WOftM59RcEsL1w4RfqxmaqLDxJMtBg==
X-Received: by 2002:a1c:7719:: with SMTP id t25mr2105788wmi.7.1549019970317;
	Fri, 01 Feb 2019 03:19:30 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	c202sm2985369wmd.40.2019.02.01.03.19.29
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 01 Feb 2019 03:19:29 -0800 (PST)
Date: Fri, 1 Feb 2019 11:19:27 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Guillaume GARDET <guillaume.gardet@free.fr>, grub-devel@gnu.org,
	agraf@suse.de
Subject: Re: [PATCH] arm: Move initrd upper to leave more space for kernel
Message-ID: <20190201111927.wdudyoucdo6sskrn@bivouac.eciton.net>
References: <20190129080945.3403-1-guillaume.gardet@free.fr>
	<20190201104614.coyvv5imlcwbffwc@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190201104614.coyvv5imlcwbffwc@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::341
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 01 Feb 2019 11:19:36 -0000

On Fri, Feb 01, 2019 at 11:46:14AM +0100, Daniel Kiper wrote:
> > diff --git a/include/grub/arm/linux.h b/include/grub/arm/linux.h
> > index 712ba17b9..d0b24d474 100644
> > --- a/include/grub/arm/linux.h
> > +++ b/include/grub/arm/linux.h
> > @@ -42,7 +42,7 @@ struct linux_arm_kernel_header {
> >  #if defined GRUB_MACHINE_UBOOT
> >  # include <grub/uboot/uboot.h>
> >  # define LINUX_ADDRESS        (start_of_ram + 0x8000)
> > -# define LINUX_INITRD_ADDRESS (start_of_ram + 0x02000000)
> > +# define LINUX_INITRD_ADDRESS (start_of_ram + 0x03000000)
> >  # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
> >  # define grub_arm_firmware_get_boot_data grub_uboot_get_boot_data
> >  # define grub_arm_firmware_get_machine_type grub_uboot_get_machine_type
> > @@ -50,7 +50,7 @@ struct linux_arm_kernel_header {
> >  #include <grub/fdtbus.h>
> >  #include <grub/arm/coreboot/kernel.h>
> >  # define LINUX_ADDRESS        (start_of_ram + 0x8000)
> > -# define LINUX_INITRD_ADDRESS (start_of_ram + 0x02000000)
> > +# define LINUX_INITRD_ADDRESS (start_of_ram + 0x03000000)
> >  # define LINUX_FDT_ADDRESS    (LINUX_INITRD_ADDRESS - 0x10000)
> >  static inline const void *
> >  grub_arm_firmware_get_boot_data (void)
> 
> LGTM, however, I would like to hear Alex's and/or Leif's (CC-ed) opinion
> about theses changes.

I don't see an issue with it. (Only platforms likely to be affected
would be ones with very little RAM and large initrds.)

However, I would like to point out that U-Boot builds with the UEFI
interface enabled can use the arm-efi platform instead, and would then
not be suffering from this issue to start with.

/
    Leif

