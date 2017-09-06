Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dpacI-0006t8-6W
	for mharc-grub-devel@gnu.org; Wed, 06 Sep 2017 09:43:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43542)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpac7-0006lC-T6
	for grub-devel@gnu.org; Wed, 06 Sep 2017 09:43:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1dpac0-0006Ox-BR
	for grub-devel@gnu.org; Wed, 06 Sep 2017 09:43:31 -0400
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:35890)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1dpac0-0006Ob-23
	for grub-devel@gnu.org; Wed, 06 Sep 2017 09:43:24 -0400
Received: by mail-wm0-x229.google.com with SMTP id i145so29689990wmf.1
	for <grub-devel@gnu.org>; Wed, 06 Sep 2017 06:43:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=fy6WL5UTs6oZvvlYuyj0Z+unq+b3eNQSLrvPNPYJONk=;
	b=Q09ivFhKOvy/UrXYzoc4DxjnBbTmU8NDWi5B8H7drhYiQiRHPHb79X1iAibosCTTnd
	D3i/K0lr1t/05SPLHMHwF6dHnv7pXYvuUSyorCwZVx6a5Djl2JLsxg/1XxB7co4E21ql
	0uvrntjnLJddB1giv70Qw4gYQt0oNThAK3ikw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=fy6WL5UTs6oZvvlYuyj0Z+unq+b3eNQSLrvPNPYJONk=;
	b=AqFlhLqHYqA9WJa2RW1tuZmu7eXx0ZCIA/NE+K7iOFJDG7EfYr6CW60cG+d0De8cKN
	bbvFppOtQjAw/aFeZjOL+T+84DDsqCN565JK5E6TxcHiT6FdOQa81rcIaV1h5cjv69Ym
	1sz50opdP+W3MFHRs4a85ZMMxxXU5+Qvi74LfXMcpoIeFx+uCaffQ7oqy1Msga+PO7vS
	aJ4a52qd056EZxtuEreJ2A0pTojAtaToCxlCvoPKEZR246S/vlWthS258qvN4witvL4k
	7xz4vyTZS7/3F8Njw9KNFn5VtHjyDimfSlQ4xnxGhGMRNVzngqtNnZU90hNB9duNw+75
	1bYA==
X-Gm-Message-State: AHPjjUjr8hzewc1hamh1giaGm2X0soFDcjL+WhISPtWrX/dOvvcw2yvS
	t58oDLJF0RYW+vsa
X-Google-Smtp-Source: ADKCNb4i1IROiM1AOU5LJTn2J3kj5kCzruGAKrcLtuxFUNPSQE3AhMdvi6SlOcQSB/mAu/kYcduRLA==
X-Received: by 10.28.211.66 with SMTP id k63mr51281wmg.85.1504705402809;
	Wed, 06 Sep 2017 06:43:22 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	g20sm1319524wmc.12.2017.09.06.06.43.21
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 06 Sep 2017 06:43:21 -0700 (PDT)
Date: Wed, 6 Sep 2017 14:43:20 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: grub-devel@gnu.org
Subject: Re: master broken?
Message-ID: <20170906134320.o3myylwodej2hieo@bivouac.eciton.net>
References: <20170905191100.sx4czyfcck6p4m6m@bivouac.eciton.net>
	<CAEaD8JNU7ZbizKWVLOyRnFDeRydmUzptQJ83RUtoU92fPZkH_g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JNU7ZbizKWVLOyRnFDeRydmUzptQJ83RUtoU92fPZkH_g@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Wed, 06 Sep 2017 13:43:41 -0000

This seems to have fixed the "bios" build.
But the efi variant (--with-efi) still breaks with

loader/multiboot.c: In function ‘efi_boot’:
loader/multiboot.c:142:47: error: ‘MULTIBOOT2_EFI_INITIAL_STATE’ undeclared (first use in this function)
    struct grub_relocator_efi_state state_efi = MULTIBOOT2_EFI_INITIAL_STATE;
                                                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
loader/multiboot.c:142:47: note: each undeclared identifier is reported only once for each function it appears in
loader/multiboot.c:146:44: error: ‘grub_multiboot_payload_eip’ undeclared (first use in this function)
    state_efi.MULTIBOOT_EFI_ENTRY_REGISTER = grub_multiboot_payload_eip;                                                                                                                                  ^~~~~~~~~~~~~~~~~~~~~~~~~~

/
    Leif

On Tue, Sep 05, 2017 at 07:11:32PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> Repairing
> 
> On Tue, Sep 5, 2017, 21:11 Leif Lindholm <leif.lindholm@linaro.org> wrote:
> 
> > Hi,
> >
> > Preparing a new prerequisite set for the ARM* EFI changes, I find
> > myself to test build any of the x86 targets after
> >
> > 21e4a6fa0 multiboot: disentangle multiboot and multiboot2
> >
> > Build fails with
> > loader/multiboot_mbi2.c:25:29: fatal error: grub/multiboot2.h: No such
> > file or directory  #include <grub/multiboot2.h>
> >
> > For now, I will submit the set rebased to the commit before that.
> >
> > /
> >     Leif
> >

