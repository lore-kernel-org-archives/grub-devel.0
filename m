Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fdDgD-0007wD-VP
	for mharc-grub-devel@gnu.org; Wed, 11 Jul 2018 07:53:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34064)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fdDgB-0007w4-BC
	for grub-devel@gnu.org; Wed, 11 Jul 2018 07:53:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fdDgA-0008DI-KO
	for grub-devel@gnu.org; Wed, 11 Jul 2018 07:53:07 -0400
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:37297)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fdDgA-0008Cn-Ch
	for grub-devel@gnu.org; Wed, 11 Jul 2018 07:53:06 -0400
Received: by mail-wr1-x443.google.com with SMTP id q10-v6so17869749wrd.4
	for <grub-devel@gnu.org>; Wed, 11 Jul 2018 04:53:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=K9/nij4IJJa9yBMOoE8I65TVMRrSIRDg2uNvz9jorkE=;
	b=VEY5QXhUtrv7YpiugXGmEi3u5ETV1KXxWjGjl4016dDVEygbaeCZ6WFK6bTeGnt5iu
	XRlXNZH6fmpaOn+EqdqDCSUTCEAhvJq8zyk8gsUzMQA7cxTFvM+RT2/VoAg8/ZwO/fRP
	QLGGkftTT+RGiCY84H507gaHml4ybbtVwMGwQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=K9/nij4IJJa9yBMOoE8I65TVMRrSIRDg2uNvz9jorkE=;
	b=IZR8nG0IHFHj4zL7D+IZYVnlcjYYJAP95Iekp0Rpozpl2akGxI9DQ28A3ajtRPvKV2
	YNoNrvFkl9PY3nviIC93eeUDYjAbuIK1BwfOIB9AcYcKJd5nVTeYvaH0xeN3lEKehXU4
	ygGZZChr4c4/N19lz0DEHGP2CQ8iPJdf757O0OLq+a/V8jtFoIRM2duhjOYkPH2dP/7v
	6rYd0aKGoxKGK5HZmhGLaixi6Qfw6z3dLVFuUReYptdax/fIgGlO8ub2fT4xmOdcbI8V
	TohaGXUeOvmWERoFqYymo19Pwh7CRmuWm3BS0IQQa/ZeDziN46bFRyRJZQ437PUUYcy2
	IYHA==
X-Gm-Message-State: AOUpUlH3VgGDgWXrllvzbTZGmNnHBISz2KCn8ciYKyXovdeng3NNfVne
	nGXcR0+MGhE9AXZ3KYutkSWceA==
X-Google-Smtp-Source: AAOMgpcX8giiV2bRDBoVkvIm12Jz/VxB/yxOES/s4j5l45L0GTLQ9E9EuQrzgNQkblUbrss4KG+tsQ==
X-Received: by 2002:adf:eec9:: with SMTP id
	a9-v6mr10376233wrp.21.1531309984491; 
	Wed, 11 Jul 2018 04:53:04 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	s13-v6sm20586325wra.22.2018.07.11.04.53.02
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 11 Jul 2018 04:53:02 -0700 (PDT)
Date: Wed, 11 Jul 2018 12:53:01 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org, Alexander Graf <agraf@suse.de>
Subject: Re: [RFC PATCH] i386: don't include lib/i386/reset.c in EFI builds
Message-ID: <20180711115300.5qlc4ufyeskyj272@bivouac.eciton.net>
References: <20180709184906.27831-1-leif.lindholm@linaro.org>
	<20180711110312.GG26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180711110312.GG26572@olila.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::443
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
X-List-Received-Date: Wed, 11 Jul 2018 11:53:09 -0000

On Wed, Jul 11, 2018 at 01:03:12PM +0200, Daniel Kiper wrote:
> On Mon, Jul 09, 2018 at 07:49:06PM +0100, Leif Lindholm wrote:
> > Commit 0ba90a7f0178 ("efi: Move grub_reboot() into kernel") broke
> > the build on i386-efi - genmoddep.awk bails out with message
> >   grub_reboot in reboot is duplicated in kernel
> > This is because both lib/i386/reset.c and kern/efi/efi.c now provide
> > this function.
> >
> > Rather than explicitly list each i386 platform variant in
> > Makefile.core.def, include the contents of lib/i386/reset.c only when
> > GRUB_MACHINE_EFI is not set.
> 
> Could you try the patch below? It seems better to me.
> 
> diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> index fc4767f..820ddc3 100644
> --- a/grub-core/Makefile.core.def
> +++ b/grub-core/Makefile.core.def
> @@ -870,8 +870,8 @@ module = {
> 
>  module = {
>    name = reboot;
> -  i386 = lib/i386/reboot.c;
> -  i386 = lib/i386/reboot_trampoline.S;
> +  i386_pc = lib/i386/reboot.c;
> +  i386_pc = lib/i386/reboot_trampoline.S;
>    powerpc_ieee1275 = lib/ieee1275/reboot.c;
>    sparc64_ieee1275 = lib/ieee1275/reboot.c;
>    mips_arc = lib/mips/arc/reboot.c;

I agree this looks a lot nicer, but I don't know enough to say whether
that's valid for i386_coreboot, i386_multiboot and i386_qemu, which
don't seem to have any other grub_reset() implementations.
I also don't know how to test those beyond just compiling.

(i386_)ieee1275 implements its own grub_reboot(), so that should be
fine. (This does mean that i386_ieee1275 may currently be unable to
load the reboot module on master.)

/
    Leif

