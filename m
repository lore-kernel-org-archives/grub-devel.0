Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dosTe-0004XN-Nw
	for mharc-grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60048)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dosTX-0004TS-Vj
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dosTT-0001gF-AZ
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:43 -0400
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:37084)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dosTS-0001f1-V0
	for grub-devel@gnu.org; Mon, 04 Sep 2017 10:35:39 -0400
Received: by mail-wm0-x234.google.com with SMTP id u26so4552622wma.0
	for <grub-devel@gnu.org>; Mon, 04 Sep 2017 07:35:38 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=K3v4S9DffRQpTjAhGZOJ1v73B3bobNynOmhs8t2VveE=;
	b=PZRBNfsOuYsjRQqxGE+Y/QwFrorcQ9/JMzyIiN2hf9Xge2xAs56qHuuVoD94/MhG4g
	JoQLrqZSJ+zBVfH+HiqOXEwkehDc8a07W5EJ0qN7MIVq1u5AdA/r5PW6mmllXkYyBLcY
	IkheNmbC74YlBVb23gckcgyEsYOB9t9XnVeEM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=K3v4S9DffRQpTjAhGZOJ1v73B3bobNynOmhs8t2VveE=;
	b=dZHH+0Kk9HqFMMzf5SzXHxOKgvhOf96+ySiX5F26yOsWDiMSQtQfysv8CUnm7gKhaC
	Z0UmPuDmocddxLxf+tFuFMuQlkv3z7sA2N9U3xX1ZH9/hr1nlmaFyhxm/kRWpg/3mrdG
	p0suCCSFNNer57/CoK+sxXx+YNDS/PfSRLTV8kuPft7ObabvmXW72NCKuyKkQqqgA5DV
	6liUMjciZZaRSU+z98XuWuaJZPCwa+vDnU9Q5uEzR2ah7xpvdJbegKBncFtb081S6mg4
	0RsEhiras1rreYvYPaTcc6tpoMMPn7aoWsDklfvbQmMBFnn+BPx1YinVRhqYwOtznwXu
	Xu6g==
X-Gm-Message-State: AHPjjUiwaXIG8IjwltPO3dfX4nObYf+oB/3JR8zdkbHnpyRrm4Hoqcv6
	l0fTfycMomZnhJDXAtJ7Rw==
X-Google-Smtp-Source: ADKCNb7LiHh0T4DsL95JMEQCIF95UvxMIEcnzWoTKh1ekcgLbYPo5EnH2lEaZQ/wWvF614Dy64l6+Q==
X-Received: by 10.28.11.85 with SMTP id 82mr637997wml.158.1504535737485;
	Mon, 04 Sep 2017 07:35:37 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	m136sm773056wmb.23.2017.09.04.07.35.36
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Mon, 04 Sep 2017 07:35:36 -0700 (PDT)
Date: Mon, 4 Sep 2017 15:35:35 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v2 11/14] arm/efi: switch to arm64 linux loader
Message-ID: <20170904143535.6rnp3ah7q262iqcz@bivouac.eciton.net>
References: <20170803100432.29913-1-leif.lindholm@linaro.org>
	<20170803100432.29913-12-leif.lindholm@linaro.org>
	<CAEaD8JNpsvMLGN9K2RpJ41PiaY3aMgJi4KLQbvWvQ30MV1c3AA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JNpsvMLGN9K2RpJ41PiaY3aMgJi4KLQbvWvQ30MV1c3AA@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Mon, 04 Sep 2017 14:35:48 -0000

On Mon, Aug 07, 2017 at 02:08:29PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> Le Thu, Aug 3, 2017 à 12:10 PM, Leif Lindholm <leif.lindholm@linaro.org> a
> écrit :
> 
> > Switch over to the EFI-stub aware arm64 loader for 32-bit ARM platforms.
> >
> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >  grub-core/Makefile.core.def | 6 +++---
> >  grub-core/kern/efi/mm.c     | 2 +-
> >  include/grub/efi/efi.h      | 2 --
> >  3 files changed, 4 insertions(+), 6 deletions(-)
> >
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > index a65c27f7f..87f80d316 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -229,7 +229,6 @@ kernel = {
> >    ia64_efi = kern/ia64/cache.c;
> >
> >    arm_efi = kern/arm/efi/init.c;
> > -  arm_efi = kern/arm/efi/misc.c;
> >    arm_efi = kern/efi/fdt.c;
> >
> >    arm64_efi = kern/arm64/efi/init.c;
> > @@ -1698,7 +1697,8 @@ module = {
> >    powerpc_ieee1275 = loader/powerpc/ieee1275/linux.c;
> >    sparc64_ieee1275 = loader/sparc64/ieee1275/linux.c;
> >    ia64_efi = loader/ia64/efi/linux.c;
> > -  arm = loader/arm/linux.c;
> > +  arm_uboot = loader/arm/linux.c;
> > +  arm_efi = loader/arm64/linux.c;
> >
> This misses arm-coreboot

Ah, apologies, this set predated the coreboot support being merged,
and I did not notice in the rebase.

/
    Leif

