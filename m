Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fda9Z-00088Q-5R
	for mharc-grub-devel@gnu.org; Thu, 12 Jul 2018 07:52:57 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57865)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fda9X-00087i-0i
	for grub-devel@gnu.org; Thu, 12 Jul 2018 07:52:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fda9W-0000We-2B
	for grub-devel@gnu.org; Thu, 12 Jul 2018 07:52:55 -0400
Received: from mail-wm0-x241.google.com ([2a00:1450:400c:c09::241]:35371)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fda9V-0000WH-Pu
	for grub-devel@gnu.org; Thu, 12 Jul 2018 07:52:53 -0400
Received: by mail-wm0-x241.google.com with SMTP id v3-v6so5755144wmh.0
	for <grub-devel@gnu.org>; Thu, 12 Jul 2018 04:52:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=2vyyzYYh/HdikmTuDev+HJbY+4Q85GlVII65P9xUJdw=;
	b=QkN6s7U3f/MN+inlcEcab9WImYHp6iuUzmEybNaCXkiDxHgmW3tbUITWjULWuhOMlc
	NiDKVkAq1IFL8DdREs1yBu8WDecyErE2c/Hl+311E4JPSEHD2nBJ/BksB/TEKaPlZOUy
	wvwCeNGPdzrbrLMqtkBHruq4MyzoPtw+PMn80=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=2vyyzYYh/HdikmTuDev+HJbY+4Q85GlVII65P9xUJdw=;
	b=Q6RBvwxGiIy1K2UnjELTXMk/WPQ5Taie9rOEAAGYuqzhZcjIy4odb1dktUlE4JhCuy
	8lZzKPRLui2DwMITX+egQSeIqToMY8Og83yUJIHBMv64L/E7eQItIK4g248RGyKuuEpx
	omJ0Qso2S0370PVnfPtiqSmBD8qYy7jOO4bWTjptIPLetQ3yu0/yHxykUxX35G3DkMd0
	UFo3MUQJ3rgzEcOkFbmaKYYjlFtpHUCMsPAPTB5nCs5500ZqjKk3+h2upQzrEOTuavYi
	0qnp8yEQAsRMqdVCRyMSBxQjvniH5G5N69xHULfOqV8i/26Srek02EpO7bkQIIiwIVg4
	Cl4Q==
X-Gm-Message-State: AOUpUlG0Bq7AGs9JbiStxOHe+mFeiBZ2GKvK/XKO2IPyH9yuqwa0Ru4z
	92zr2kRq3MuUds1tgwJJHraHDA==
X-Google-Smtp-Source: AAOMgpcBubLPRWTCo7QZx0dT+Cu6GXC1ePTirOL/NTLoB3dyLcAeq88/FfN4WzzWeqYTC7oeJAxvog==
X-Received: by 2002:a1c:c14:: with SMTP id 20-v6mr1264863wmm.117.1531396372537;
	Thu, 12 Jul 2018 04:52:52 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	a184-v6sm3337670wmf.30.2018.07.12.04.52.51
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 12 Jul 2018 04:52:51 -0700 (PDT)
Date: Thu, 12 Jul 2018 12:52:49 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180712115249.4pm6m2orcyv4htcg@bivouac.eciton.net>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
	<20180711110312.GG26572@olila.local.net-space.pl>
	<20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
	<20180712114436.GU26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180712114436.GU26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::241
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
X-List-Received-Date: Thu, 12 Jul 2018 11:52:56 -0000

On Thu, Jul 12, 2018 at 01:44:36PM +0200, Daniel Kiper wrote:
> On Wed, Jul 11, 2018 at 12:53:01PM +0100, Leif Lindholm wrote:
> > On Wed, Jul 11, 2018 at 01:03:12PM +0200, Daniel Kiper wrote:
> > > On Mon, Jul 09, 2018 at 07:49:06PM +0100, Leif Lindholm wrote:
> > > > Commit 0ba90a7f0178 ("efi: Move grub_reboot() into kernel") broke
> > > > the build on i386-efi - genmoddep.awk bails out with message
> > > >   grub_reboot in reboot is duplicated in kernel
> > > > This is because both lib/i386/reset.c and kern/efi/efi.c now provide
> > > > this function.
> > > >
> > > > Rather than explicitly list each i386 platform variant in
> > > > Makefile.core.def, include the contents of lib/i386/reset.c only when
> > > > GRUB_MACHINE_EFI is not set.
> > >
> > > Could you try the patch below? It seems better to me.
> > >
> > > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > > index fc4767f..820ddc3 100644
> > > --- a/grub-core/Makefile.core.def
> > > +++ b/grub-core/Makefile.core.def
> > > @@ -870,8 +870,8 @@ module = {
> > >
> > >  module = {
> > >    name = reboot;
> > > -  i386 = lib/i386/reboot.c;
> > > -  i386 = lib/i386/reboot_trampoline.S;
> > > +  i386_pc = lib/i386/reboot.c;
> > > +  i386_pc = lib/i386/reboot_trampoline.S;
> > >    powerpc_ieee1275 = lib/ieee1275/reboot.c;
> > >    sparc64_ieee1275 = lib/ieee1275/reboot.c;
> > >    mips_arc = lib/mips/arc/reboot.c;
> >
> > I agree this looks a lot nicer, but I don't know enough to say whether
> > that's valid for i386_coreboot, i386_multiboot and i386_qemu, which
> > don't seem to have any other grub_reset() implementations.
> > I also don't know how to test those beyond just compiling.
> >
> > (i386_)ieee1275 implements its own grub_reboot(), so that should be
> > fine. (This does mean that i386_ieee1275 may currently be unable to
> > load the reboot module on master.)
> 
> Hmmm... So, it looks that your solution is safer. Then
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> If there are no objections I will apply this in a week or so.

In that case, I think it may be worth extending the test to

#if !defined (GRUB_MACHINE_EFI) && !defined (GRUB_MACHINE_IEEE1275)

I had not noticed that bit when I sent the original patch.

But this is theorising based on looking at source code without
testing.

/
    Leif

