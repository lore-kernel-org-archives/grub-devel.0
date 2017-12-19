Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eRDWU-0007p1-5D
	for mharc-grub-devel@gnu.org; Tue, 19 Dec 2017 03:45:14 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35251)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1eRDWS-0007og-CQ
	for grub-devel@gnu.org; Tue, 19 Dec 2017 03:45:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <carlo@endlessm.com>) id 1eRDWR-0006eR-Gk
	for grub-devel@gnu.org; Tue, 19 Dec 2017 03:45:12 -0500
Received: from mail-vk0-x243.google.com ([2607:f8b0:400c:c05::243]:32945)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <carlo@endlessm.com>) id 1eRDWR-0006e3-BG
	for grub-devel@gnu.org; Tue, 19 Dec 2017 03:45:11 -0500
Received: by mail-vk0-x243.google.com with SMTP id g69so7752839vkg.0
	for <grub-devel@gnu.org>; Tue, 19 Dec 2017 00:45:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=endlessm-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=xIHin108Vbp7ThaTg66/MtYBZ4seY+4WEGT58Ttjo+A=;
	b=mmm2HU+177RFS3v9N6AmE/3t8GajPYSOXof6T+DK37pEH6tgrZdHxUQkyZidvix1Xk
	7NFstQu5ZtUTr+iXexI7gu8Cue9frVGk7TKtFrGB+Iy+5hZ/BjE2EKtb/GzmYxsyPMly
	/a94en5s7HEhqM59LbGOJgoE1CLKZQ5fPztjHBoVUZC5PEXIEVw1yQdBtuzgGlMRW0rP
	XwRfgK6PIq06LE89xzgQiTdz+dHuuY6/iWdtdWiB60WNy/N/UCn6l+yNNa+8FkldGhZd
	3/VeMeTVkPOmOp8SzGNKM+bSppitKcEd7zvjV2ZBMFPa3emlwDKfEXtHh/oVSB+Yu9iX
	VXtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=xIHin108Vbp7ThaTg66/MtYBZ4seY+4WEGT58Ttjo+A=;
	b=lSx0ABxf+O2ZCGRw8Fh+iUcSzy8X+ZimcrRBmjnnoznrlPckNkpPp2c9T7zGhBXf01
	XJKFPXo1K+QRcw7QruauncFexe7VK6H35h2clOJ8c8yJQUV2hqTYewuUeS+KpqwFQUbv
	gUSaO0EynM5CVJvc0kRVzPmhdItvikhkIcOZwPex3pztKkijGdBen1stxn69lPg6bXn6
	1gN/Yv6T8QYUwZY2pBSmLI79F1FQ9m9Xiv+0CeWRABZwZ/9k6xG1t8GX5kwYzwTeRIOb
	ObzOX9UFs/PUUYRkAvq8U9+QzcxENkKbyL/rgkAPQxVhXCE2xvfbPAv6Iz4dc1FG0SvO
	y8rw==
X-Gm-Message-State: AKGB3mKBxRJmnC9cDEAuxJ6iy2036jIXsZLow+nyTkX5TlfF86ryy33F
	PjdDvt3fEGCtRUl8eAqZB2sQwKtR+dE4n8IJST/WFg==
X-Google-Smtp-Source: ACJfBouMVVhdehhtKCKxDLKuWvSo5NPwl1/p3TD6+V9OSfn8JcbpH5W4XgJm98nhGuCM+BBMOj6pulv6IydjZ9futjM=
X-Received: by 10.31.188.6 with SMTP id m6mr2485997vkf.110.1513673110243; Tue,
	19 Dec 2017 00:45:10 -0800 (PST)
MIME-Version: 1.0
Received: by 10.103.82.195 with HTTP; Tue, 19 Dec 2017 00:45:09 -0800 (PST)
In-Reply-To: <CAEaD8JNKJFJORZu=ftU+1-t=uvpZqNa8iAscBk_LH=9_1tgWKQ@mail.gmail.com>
References: <20171212175536.29775-1-carlo@caione.org>
	<CAEaD8JMVKR2jvp5=aEQiSFpgfdMB3eeABaaOOHk7ZsavEtcpfg@mail.gmail.com>
	<CAL9uMOGpseXFFD=6rpP=1f2tU7L8tAOwuhOgv1fQ7TZQqfb4dQ@mail.gmail.com>
	<CAEaD8JNKJFJORZu=ftU+1-t=uvpZqNa8iAscBk_LH=9_1tgWKQ@mail.gmail.com>
From: Carlo Caione <carlo@endlessm.com>
Date: Tue, 19 Dec 2017 08:45:09 +0000
Message-ID: <CAL9uMOFPB_-ZAUnF5Ab4nvKaoYNpGAsqJiQe60xeQ6mnN9+Fyg@mail.gmail.com>
Subject: Re: [PATCH] grub-core/commands/probe.c: Add bootable parameter
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: Linux Upstreaming Team <linux@endlessm.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c05::243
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
X-List-Received-Date: Tue, 19 Dec 2017 08:45:13 -0000

On Mon, Dec 18, 2017 at 10:44 PM, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:

>> > part_msdos is too size-sensitive. Please don't add anything there. Just
>> > reread the sector with MBR or EBR in probing.
>>
>> the new flag entry is added to struct grub_partition not struct
>> grub_msdos_partition_mbr, is that actually risky?
>
> I spoke about part_msdos module. It's already larger than it should be

Yeah, I submitted a V2 for this patch.

Thanks,

-- 
Carlo Caione  |  +44.7384.69.16.04  |  Endless

