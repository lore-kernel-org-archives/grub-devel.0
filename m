Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hCFCE-0003AP-Nh
	for mharc-grub-devel@gnu.org; Thu, 04 Apr 2019 23:07:14 -0400
Received: from eggs.gnu.org ([209.51.188.92]:52757)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hCFCC-00039r-3w
	for grub-devel@gnu.org; Thu, 04 Apr 2019 23:07:12 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1hCFCA-0005EQ-EF
	for grub-devel@gnu.org; Thu, 04 Apr 2019 23:07:12 -0400
Received: from mail-wm1-x342.google.com ([2a00:1450:4864:20::342]:55699)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1hCFC8-0004pq-Fa
	for grub-devel@gnu.org; Thu, 04 Apr 2019 23:07:09 -0400
Received: by mail-wm1-x342.google.com with SMTP id o25so5119744wmf.5
	for <grub-devel@gnu.org>; Thu, 04 Apr 2019 20:07:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=K2nJBNQwqohzxd64aRs1oBpUhwjH6GrF/g5orp+3sN4=;
	b=MQZ5IRFHlAfZCL61gUSVwjqs24xoiJVFzUmnz5fQcKVG7zJuQBFPsd7LqKcv5Tkgyc
	uQh70RNMmskw7/ew7kik4XJJ8dL/IJeNdtOYPGDghEyjqZxZ8eB1pb99Ywm7pP4mBlaD
	AID7KzePwR/FEFJ+lDsw4DccYYa15UJ8Z6WwsjzhraiZOxrmbYkwiEW5/UCe2aqCsbBz
	f2694Upjl+1aVBwNRhd2rNBKKckZ//RA8WgYQB0jh+OLo/IfjUCKVM53x7NrHJgIjwXy
	ONgtP4l3oopHPkJUsfrczX/CSz4KwYgGYBt0Z4+X5Jl1Qgsg4TPDTee5j6eZECABvcug
	49QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=K2nJBNQwqohzxd64aRs1oBpUhwjH6GrF/g5orp+3sN4=;
	b=sA9dbSV5O/u3MnN750jGPfVaDbwu42IPe0JV+Q/1ZWk1XiKWOcWbGHq6Kvkmtb4p6P
	kkWUX1oxbSHTz31QbToh5HB/QGRBwS5RlUGJwrjvi74hOQa+4tdexmJVxhTfRWzavhq6
	piNL0+gs4BJzvMjQD+ACGLY3qETiAIvAnYGU6QAHmX3vvlIcaYIVAbvm+ffAN70eTeiO
	ZMgyiyOYGvbEat33p0AJtppXLI92hz/elIq6IyrmhvQz5QdJR8VXCyGMBUcrMEhzZgPi
	y/kqgzV3W7ezhyIl7uGq7V4LGMQKI/C2njouYauPs95yzmnQDLkiunfvJ++u8fNcI/U9
	YWyA==
X-Gm-Message-State: APjAAAW8v+URIxMSLPpyjGE9M8Ps3g99XvWJvNu1ypkRgVirQzFR0cy/
	owRFEjp7Zb8/hTV714rDFk7WLw3RZqz81Q==
X-Google-Smtp-Source: APXvYqxl0sJ85vjBB/shUdwNK0OuX5xemDSTzlt7d2QsqOxkmjTaNu+gW22oZUKnacbfEu0lykR4Qw==
X-Received: by 2002:a05:600c:2199:: with SMTP id
	e25mr5990737wme.36.1554433620962; 
	Thu, 04 Apr 2019 20:07:00 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	o17sm21969309wrw.73.2019.04.04.20.06.59
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Thu, 04 Apr 2019 20:06:59 -0700 (PDT)
Date: Fri, 5 Apr 2019 04:06:57 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>, grub-devel@gnu.org
Subject: Re: [RFC] arm64/linux/loader: Use EFI CODE allocations for the linux
	kernel
Message-ID: <20190405030657.5vmqjvr2dtex6vvi@bivouac.eciton.net>
References: <20190404145455.25872-1-jeffrey.l.hugo@gmail.com>
	<20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190404165729.ffjrumfp63yq3g6t@tomti.i.net-space.pl>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::342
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
X-List-Received-Date: Fri, 05 Apr 2019 03:07:13 -0000

On Thu, Apr 04, 2019 at 06:57:29PM +0200, Daniel Kiper wrote:
> On Thu, Apr 04, 2019 at 07:54:55AM -0700, Jeffrey Hugo wrote:
> > Some UEFI implementations for ARM64 devices apply strict permissions on
> > the different allocation types.  In these implementations, DATA
> > allocations have XN (execute never) permissions, preventing code execution
> > from those pages.
> >
> > On these implementations, the Linux kernel is loaded to DATA pages, which
> > causes a permission fault when GRUB attempts to kick off the kernel.  This
> > results in a device crash.
> >
> > Fix this by allocating CODE pages for the Linux kernel.
> >
> > Signed-off-by: Jeffrey Hugo <jeffrey.l.hugo@gmail.com>
> 
> Make sense for me but I would like to hear Leif's opinion too. I treat
> this a fix and if he is OK with it I am happy to take it into release.

This complements f826330683675f0deb55b58fd229afd7d65fb053
("efi: change heap allocation type to GRUB_EFI_LOADER_CODE"), so I'm
all for it.

Reviewed-by: Leif Lindholm <leif.lindholm@linaro.org>

This does bring to mind the clunkiness of the above. Marking
*everything* executable bypasses the improved security provided by the
firmware. Should I register a bug on Savannah to address this?
(blatantly not for the upcoming release)

/
     Leif

