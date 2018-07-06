Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbTdS-0003Kv-HD
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:31:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41705)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTdQ-0003KX-24
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:31:04 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1fbTdP-000536-7E
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:31:04 -0400
Received: from mail-wr1-x443.google.com ([2a00:1450:4864:20::443]:36125)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <leif.lindholm@linaro.org>)
	id 1fbTdP-00052j-0w
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:31:03 -0400
Received: by mail-wr1-x443.google.com with SMTP id h9-v6so4755876wro.3
	for <grub-devel@gnu.org>; Fri, 06 Jul 2018 09:31:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:cc:subject:message-id:references:mime-version
	:content-disposition:in-reply-to:user-agent;
	bh=H+ZcjWJ6Xv7JDEeNB8FUxWr+SghIAIWqEPgohl35M0E=;
	b=YMWwLURWYrKXRFsv03eh/JaNlBJXM5UJBrNutkBQpdQ5U9vlLE+GixooAsabnDrSUp
	bb3ChvShEEVdt6AKJCceKye1BT12VA4wLRZkGF0jS+4uwSwP0S80thd7vPXox4res2Qv
	MO1bJ8dtq0/zL8hXztCwfC194hYFrelItXvNQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-disposition:in-reply-to:user-agent;
	bh=H+ZcjWJ6Xv7JDEeNB8FUxWr+SghIAIWqEPgohl35M0E=;
	b=nhsImYMBcJlcp8eEdw+VnyqnFeRnpP65HXOWN1QQtx0kYFNOwFbGP5xnGbndGp+DT1
	IdzDEJrdC00ay8MhyVN6JzRlpPBGwK30IYLoyHLK7ofzinvy/stGM3eWycBNup8P2VMJ
	i7ezU9U9Otub6vnM96L+5ceIz3/t1X+Iui+NwLQ1YQZ7rufRAemGuhAhvtlXVdftFLXA
	6HfuXrLRKOhXhSN+CffApmXELiDwBoBLC5kGp5feWwdQo0lA6/ulqO69RG78qK4Db9w/
	JSj8By7Di7yuCMc4SweHtVH76Zoza01h+yJSHTJB2j76dboaOJxfws5TP3beqkHTcO8J
	vfjw==
X-Gm-Message-State: APt69E1p8jPoMriuCmsdOagwo6SWiEe5lafK5Eapst77mmofP2NO0oFw
	Y/qmlCGYd37MrsGVrBIWB6Qb37ex12k=
X-Google-Smtp-Source: AAOMgpcR9oNhp7MJz+q/ykcDh35DIOi01y8hLS9t8jLMJfokFzmJdx8nYHnFhGtni6k/O3P03pepIw==
X-Received: by 2002:adf:ea87:: with SMTP id
	s7-v6mr7518357wrm.150.1530894661915; 
	Fri, 06 Jul 2018 09:31:01 -0700 (PDT)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	o42-v6sm22878615wrc.50.2018.07.06.09.31.00
	(version=TLS1_2 cipher=ECDHE-RSA-CHACHA20-POLY1305 bits=256/256);
	Fri, 06 Jul 2018 09:31:00 -0700 (PDT)
Date: Fri, 6 Jul 2018 17:30:59 +0100
From: Leif Lindholm <leif.lindholm@linaro.org>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 4/6] arm/efi: switch to arm64 linux loader
Message-ID: <20180706163059.di4khessjouo6ato@bivouac.eciton.net>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-5-leif.lindholm@linaro.org>
	<20180706154821.GP26572@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706154821.GP26572@olila.local.net-space.pl>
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
X-List-Received-Date: Fri, 06 Jul 2018 16:31:05 -0000

On Fri, Jul 06, 2018 at 05:48:21PM +0200, Daniel Kiper wrote:
> On Wed, Jun 27, 2018 at 06:17:18PM +0100, Leif Lindholm wrote:
> > Switch over to the EFI-stub aware arm64 loader for 32-bit ARM platforms.
> 
> Hmmm... Does it mean that ARM64 EFI stub can work on 32-bit ARM platforms?

No, the architecture explicitly prevents it.

But they share much of the code in the kernel, so the linux loader can
share most of the code in grub.

/
    Leif


