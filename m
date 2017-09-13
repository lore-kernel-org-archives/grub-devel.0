Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ds3GI-0007zU-Sw
	for mharc-grub-devel@gnu.org; Wed, 13 Sep 2017 04:43:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48156)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ds3GG-0007wA-QI
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:43:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1ds3GF-0002an-Sf
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:43:08 -0400
Received: from mail-wr0-x234.google.com ([2a00:1450:400c:c0c::234]:34114)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1ds3GF-0002Zr-LN
	for grub-devel@gnu.org; Wed, 13 Sep 2017 04:43:07 -0400
Received: by mail-wr0-x234.google.com with SMTP id v109so27200967wrc.1
	for <grub-devel@gnu.org>; Wed, 13 Sep 2017 01:43:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=pvqpp05JUOOy5CiG2bQftL+oEIs0R2wFH+3U/7rPTAY=;
	b=ECfiYdxxJQ+KCbmT3WWn198Jp0CVnAlTJelUFuns447Eo2GIrAPBEpotAkzdAeO01t
	3LuWlCyNr7olX8wpcJXeFozkxAMmqiSCN3YL+0VHpSVj9FqGahQjdNKXwbuQqaKQt2eM
	APoTwLZsQ5lvmclk8ZoSLcgtcM4fKNVx9D3PU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=pvqpp05JUOOy5CiG2bQftL+oEIs0R2wFH+3U/7rPTAY=;
	b=RZZtHf17KdX8aua5sjtAb9O8wCuHBclfW71D8bNbl/A6mRWgUkosNXz/Ib/VTosMT8
	KLLGhGXirmEMmu7YGBFtZKb57euqYhYTu550X+rgAHnt5MZU2upPIEhggkqjx5xE311l
	F32lUvt3Qv+WkT0JfnnAZUTyLtjJEIFPcHCnkAVb/9dKhnRblynUTHkb+4TbyaGtHlBa
	p/u5X08c/ZADXL6u+NyAFNFXVoAryUG4rm/1jdu4a8Nv40NcMCz6GweQoRRD1UXYyUNd
	VB2Fm5nlZgiR4DzGPHv8HNblLrZ1p5jhkpbBnH7bF4qKAIaBvuTCsFK97a5DxyBApqrr
	9AVg==
X-Gm-Message-State: AHPjjUjYIa+qpC73kGzu7CowvLaS3hknB7g0U4GNcM0te7dQp1BNJ/oK
	rT29aE3VKS5hSGy7
X-Google-Smtp-Source: ADKCNb6JdBRm0wlWNgKhhNWM9M1q3hswliSsxotbSXiH7LiJ4RII7ESOgJIEj0ND0J4thjQsL9/IMg==
X-Received: by 10.223.171.93 with SMTP id r29mr14838759wrc.217.1505292186297; 
	Wed, 13 Sep 2017 01:43:06 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	b125sm430885wma.29.2017.09.13.01.43.05
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Wed, 13 Sep 2017 01:43:05 -0700 (PDT)
Date: Wed, 13 Sep 2017 09:43:03 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Subject: Re: [PATCH 1/4] i386/x86_64: make linux header definitions
	arch-specific
Message-ID: <20170913084303.ow4t4fu3effg4j6p@bivouac.eciton.net>
References: <20170905204114.9462-1-leif.lindholm@linaro.org>
	<20170905204114.9462-2-leif.lindholm@linaro.org>
	<20170913034558.GA17930@router-fw-old.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170913034558.GA17930@router-fw-old.local.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c0c::234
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
X-List-Received-Date: Wed, 13 Sep 2017 08:43:09 -0000

On Wed, Sep 13, 2017 at 05:45:58AM +0200, Daniel Kiper wrote:
> Hi Leif,
> 
> Sorry for late reply but I am traveling. I should be
> more responsive starting from next week.
> 
> On Tue, Sep 05, 2017 at 09:41:11PM +0100, Leif Lindholm wrote:
> > Rename GRUB_LINUX_MAGIC_SIGNATURE -> GRUB_LINUX_I386_MAGIC_SIGNATURE
> > and linux_kernel_header -> linux_i386_kernel_header.
> 
> I think that this begs for 2 separate patches.

Sure.

> > Also change the include guard on grub/i386/linux.h to prevent clashes
> > when including multiple linux.h headers (like in commands/file.c).
> 
> Third patch.

Sure.

> > Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>
> > ---
> >
> > OK, so one question here: in order to follow existing style, I have kept
> > to the existing linux_ format. Is that the appropriate prefix, or should
> > this be grub_linux_ like I originally used in the ARM series?
> 
> I prefer linux_.

Sure.

> > Regardless, I intend to align the ARM patches to whatever format ends up
> > being used for this patch.
> 
> Please do.
> 
> Daniel

