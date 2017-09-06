Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dpcR9-0007NI-0t
	for mharc-grub-devel@gnu.org; Wed, 06 Sep 2017 11:40:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33275)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpcR5-0007Kr-Oq
	for grub-devel@gnu.org; Wed, 06 Sep 2017 11:40:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpcR4-0004QZ-Ie
	for grub-devel@gnu.org; Wed, 06 Sep 2017 11:40:15 -0400
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:37440)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dpcR4-0004Pk-A7
	for grub-devel@gnu.org; Wed, 06 Sep 2017 11:40:14 -0400
Received: by mail-wm0-x231.google.com with SMTP id u26so32626031wma.0
	for <grub-devel@gnu.org>; Wed, 06 Sep 2017 08:40:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=1c/TdXDo4qb+/ZrfaAcaYQU0VLyTS4kbMrDjx3wlyVE=;
	b=Abj8Z9AlN0K97zX9maqB3ozQeVkDlNGr8wPCJLM1iGJjWkd+lz+cWFqzFw6xEnHiBP
	O1c0A8c88xjfI2q/kmV6HDNUV3HrhoGqt53FtEdUKStD6IPsT8zgu9dqakopvMhu9abp
	60T0+8bTxYLRIbX6Q3wcXwf1Pw7CjUGowaziE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=1c/TdXDo4qb+/ZrfaAcaYQU0VLyTS4kbMrDjx3wlyVE=;
	b=WJ2AexDtMjAc/Me59JSau+vi2gxzbONwBa91QbmoeePKrPMin0UpXhVEyrcQOKkTLu
	gxNmoENBkGDTKWY4Oy/CeW/iNU81eAxMf1qRs1pZ96vQfkldl+gncdLxf1tTZpF3oVum
	q7hQja2B0nxCPgD0OfhKPuH6HV7v20LjfELuZufs/0pDY9BUBylXplh+AdVqHxIzkSWq
	l3bavyN9r7kRSiKsifLxZh5bz+YAh9mwPX4U3kgWvhDUr4gX9ZzTvZNfr8OUzBCvgTFO
	Pyzq80FK/+7fBpdzbIZR/GV4sFYVQMDacgHg4N7Te5vKun05M67UccN3BgjTU1xhShQr
	1J2g==
X-Gm-Message-State: AHPjjUgRbdZa6JQd2hKFfHWH2eBBojLheptqGENRwda/Mqk81ZdfO4aW
	wez8B4tUhHfKL59W
X-Google-Smtp-Source: ADKCNb6eGEvw9xxaos0KDjUoCFmeyXHQ9NR4lYds2IiEAgoM+A6Ee6k/Do3vg96m2Xl/V8lwA6Sw9Q==
X-Received: by 10.28.238.73 with SMTP id m70mr114989wmh.112.1504712413076;
	Wed, 06 Sep 2017 08:40:13 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by smtp.gmail.com with ESMTPSA id f19sm83875wrf.85.2017.09.06.08.40.12
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 06 Sep 2017 08:40:12 -0700 (PDT)
Date: Wed, 6 Sep 2017 16:40:10 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: master broken?
Message-ID: <20170906154010.a3avv5dpjpz42hvp@bivouac.eciton.net>
References: <20170905191100.sx4czyfcck6p4m6m@bivouac.eciton.net>
	<CAEaD8JNU7ZbizKWVLOyRnFDeRydmUzptQJ83RUtoU92fPZkH_g@mail.gmail.com>
	<20170906134320.o3myylwodej2hieo@bivouac.eciton.net>
	<CAEaD8JOq02tpnD454fcL65M7DS+iQLkJDDbpRwUdwZTiguvo3g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JOq02tpnD454fcL65M7DS+iQLkJDDbpRwUdwZTiguvo3g@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Wed, 06 Sep 2017 15:40:17 -0000

On Wed, Sep 06, 2017 at 03:13:36PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> On Wed, Sep 6, 2017, 15:43 Leif Lindholm <leif.lindholm@linaro.org> wrote:
> 
> > This seems to have fixed the "bios" build.
> > But the efi variant (--with-efi) still breaks with
> >
> I tried x86_64-efi and it seems to work. And --with-efi doesn't seem to be
> one of our options. Which exact platform fails?

Sorry, typo - I meant --with-platform=efi

On my amd64 (Debian Stretch), running
git clean -fdx && ./autogen.sh && ./configure --with-platform=efi && make -j40

On commit 1b18d6b0d34872ced6b3dbfc3e7957c80efbcb7a.

There is no definition of MULTIBOOT2_EFI_INITIAL_STATE in my tree, but
there is MULTIBOOT_EFI_INITIAL_STATE.

/
    Leif

> >
> > loader/multiboot.c: In function ‘efi_boot’:
> > loader/multiboot.c:142:47: error: ‘MULTIBOOT2_EFI_INITIAL_STATE’
> > undeclared (first use in this function)
> >     struct grub_relocator_efi_state state_efi =
> > MULTIBOOT2_EFI_INITIAL_STATE;
> >
> > ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
> > loader/multiboot.c:142:47: note: each undeclared identifier is reported
> > only once for each function it appears in
> > loader/multiboot.c:146:44: error: ‘grub_multiboot_payload_eip’ undeclared
> > (first use in this function)
> >     state_efi.MULTIBOOT_EFI_ENTRY_REGISTER = grub_multiboot_payload_eip;
> >
> >
> > ^~~~~~~~~~~~~~~~~~~~~~~~~~
> >
> > /
> >     Leif
> >
> > On Tue, Sep 05, 2017 at 07:11:32PM +0000, Vladimir 'phcoder' Serbinenko
> > wrote:
> > > Repairing
> > >
> > > On Tue, Sep 5, 2017, 21:11 Leif Lindholm <leif.lindholm@linaro.org>
> > wrote:
> > >
> > > > Hi,
> > > >
> > > > Preparing a new prerequisite set for the ARM* EFI changes, I find
> > > > myself to test build any of the x86 targets after
> > > >
> > > > 21e4a6fa0 multiboot: disentangle multiboot and multiboot2
> > > >
> > > > Build fails with
> > > > loader/multiboot_mbi2.c:25:29: fatal error: grub/multiboot2.h: No such
> > > > file or directory  #include <grub/multiboot2.h>
> > > >
> > > > For now, I will submit the set rebased to the commit before that.
> > > >
> > > > /
> > > >     Leif
> > > >
> >

