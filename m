Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hD9Ed-0005zp-EK
	for mharc-grub-devel@gnu.org; Sun, 07 Apr 2019 10:57:27 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42564)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1hD9Ea-0005zU-Nt
	for grub-devel@gnu.org; Sun, 07 Apr 2019 10:57:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jesusdf@gmail.com>) id 1hD9EZ-0007Vw-I6
	for grub-devel@gnu.org; Sun, 07 Apr 2019 10:57:24 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:37335)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jesusdf@gmail.com>) id 1hD9EZ-0007Sz-6m
	for grub-devel@gnu.org; Sun, 07 Apr 2019 10:57:23 -0400
Received: by mail-ed1-x533.google.com with SMTP id l20so1906520edv.4
	for <grub-devel@gnu.org>; Sun, 07 Apr 2019 07:57:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=subject:to:references:from:openpgp:autocrypt:message-id:date
	:user-agent:mime-version:in-reply-to:content-language
	:content-transfer-encoding;
	bh=BVO7RoqPxxUaBjZZiVw4u+EHKB/E5W4zhGG7zg1I2MA=;
	b=cvjeJg0Ho2+vapRTIvguYX08X3k102tMoseqJAwoZyKjR+MA0/owERshQvrQ3jj3Ze
	P3DsCqLCZP3R7zvF3XibxzTSM7ywiNdKcA6rC7MSQcJXiR33zIA9HaP1k306Vy2EfEVz
	3UyuHh//iYRqRACdYOwT8nN8d7TVxJxNL7XPnnks6pWEIFomh8PKhWOvEpZp27a0nrCl
	Ww75oOCvsdMlERLy1pMsep9wlkSfDg8rcCG8zBYXpVmGqpIAsZ9d41Lm9aQTj4IX1dbS
	D3JQ4M6gMd+10rJAVuN6cWoN64kcEnNXaxSQwoUosSg3kb9hfankNqPMAXyYvUQq+gKY
	nySg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:subject:to:references:from:openpgp:autocrypt
	:message-id:date:user-agent:mime-version:in-reply-to
	:content-language:content-transfer-encoding;
	bh=BVO7RoqPxxUaBjZZiVw4u+EHKB/E5W4zhGG7zg1I2MA=;
	b=Lk6Kl2C5lJtLCtOEBWSVIoCCco74akuJ8iBVNRtLYimbJ1K5vJE92pA51VUhw21YOW
	cQRxc68Sxa9ISQLQt4YoKGpM6lI3bMjfFv2yW3DKI5eeus0wnDfOgNmR0rxgIxAVqQc0
	IoMtF3CN3jx7YGnq+NyfTcSXiTL3TCWxRY4srDv5zOBnlvESWTUOxk6neRic1VWh8cN4
	E0aQi3rvgLHyT7tMm4Z0d7e7wZL2g2wbUoQTm5W/CFOK2oc9wZyLImCIdKA5zZ6Sqj73
	MIKCjYZdbqlyK2I9+KFo3HZIDNNO8zI0rQ7mOGSg7Q1Qx7m4AmEa7BbBEW5da5iWJi5r
	Jmug==
X-Gm-Message-State: APjAAAVcHVb8UrHGPvwgrsRij5ZHA6ZAELPZ1saIldakF97oG0am6iuJ
	vz1hyDKiU9u5rcwhS9HUBGo=
X-Google-Smtp-Source: APXvYqzwF2ayVceOZXywuB10IDWkw8naF2kyEhuUx5fiBuUAHsDURLRPRLW5sR9FbKwMsDjcbn+KEw==
X-Received: by 2002:a50:f410:: with SMTP id r16mr7822494edm.95.1554649040195; 
	Sun, 07 Apr 2019 07:57:20 -0700 (PDT)
Received: from [192.168.1.11] (112.red-81-47-147.staticip.rima-tde.net.
	[81.47.147.112]) by smtp.googlemail.com with ESMTPSA id
	g10sm899579ejb.50.2019.04.07.07.57.18
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 07 Apr 2019 07:57:19 -0700 (PDT)
Subject: Re: Grub menu on HDMI monitor
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Marcin Snieg <sniegu84@gmail.com>
References: <32f01e8c-9f8d-1103-40b8-432bfdb2cc57@gmail.com>
From: =?UTF-8?B?SmVzw7pzIERpw6lndWV6IEZlcm7DoW5kZXo=?= <jesusdf@gmail.com>
Openpgp: id=25B5907521F72F0D2A85805AF2B86990C97D83AE;
	url=http://pgp.mit.edu:11371/pks/lookup?op=get&search=0xF2B86990C97D83AE
Autocrypt: addr=jesusdf@gmail.com; prefer-encrypt=mutual; keydata=
	mQENBE0EQN4BCADJd9SXqsXllmTx1IIMLUTnSoMAjNzD3JTakEwkDRO2mena5MQMYosSS/lv
	XFtlY+16IxPOP4rTIIvInqE9D7mwWvXsuqlR8GBUH7y0wssdCmm1STAQicVSfa8hW2Gi4vrk
	zH3aAWdguLZeuQwtITvpGHcZOcfOsmu5KesH4nHpgUmfrSY+5ZrKLeHIwOxH0K4vAX9Cu5+B
	RO/2PBMvuB50cCXKMrUtOrn7UitZ8UIlgVWFolRnMoZwoMTsaDR/59nYwCUZcR5U5EwcLTrx
	nGT23g8kAt+keCkQLyz23LpXoBLFv4umB0+ZUki18Nv5kdBxfAOiDUBSM/jj/8P8jViPABEB
	AAG0Lkplc8O6cyBEacOpZ3VleiBGZXJuw6FuZGV6IDxqZXN1c2RmQGdtYWlsLmNvbT6JATgE
	EwECACIFAk0EQN4CGwMGCwkIBwMCBhUIAgkKCwQWAgMBAh4BAheAAAoJEPK4aZDJfYOuAucI
	ALN5iJnjNvRUsRLmCghisiLPbM8C2X0ctqr+fKYmN6tSZ7YKIe4dmuqnVS6PGPm2wAaW+X9E
	3C/cg/ShSe9s55+v018Fq1UUXKPd6MM1CRohr5BR8YtA2uRC5hY0DpANdDop1hAM0DOb1M46
	I1c/9P5NLA/mQinFikdPglzID1p2UgzoXeCNaYQuUBcOY8nXsfZM2IMtZPzXj6QT7Hpqh1qe
	Jw/ujucayQ5uo2ZQH2BfLhDCDG7S9YhKiy9S8CcSmgXb4a+V7r5U4kJIeu16ioKr7wMy1bjE
	bmN6YAEJcsddaQgH3qLi42tS2c7oIxrCPM22aqkuuOYEWjT4UPHQ3f+5AQ0ETQRA3gEIAMm6
	gXWdJN8oQvYB5qxQdzXb+ph5JTzL+URMVuGJyePHIoxpy+saYlx05pPxtWmVtqTzHhahqgDw
	E5c8XpaY/LjJ/q3LHkUofwF1DhxbkuHYKTbIiVTXKQRiVS596N+CTECjF1WDBAtfO+AGOp98
	tpPtHa5oeBuhS8X7va3qOhTIz7NXp9cM9gfZAH1y9gspxZxikVOgOHQQK3t9F34mdmfIQZj0
	D3rWwCQW6kJzy0YSsB2w/ewYb1d3fS5QMZsfoVCrcN/Q3CcTR8dRtc41zDUv5zyherrCCWSk
	c3ghUWt6QEF4gCNJvOf22gBQBYJI/BCrLaVZuhczU2w9qAZnwdkAEQEAAYkBHwQYAQIACQUC
	TQRA3gIbDAAKCRDyuGmQyX2DrjRzB/0RTqLR6P+J+znCWrG+zTx/voXgUfenB1JF/lt8wDHw
	9eSgmh+bvS+I6cGF0FLz9j+zpRggDGSKWuVrDZ8FsfsrMy0V6HfRJlkNtR1DpuRvM8mnTK8o
	or7yrwkGeGJ7IhhYMPCEPGOrWbQwiSuHUoO1B0GKMT0gqkFoCEnjp9RKwbORMdw3ya6l6SMK
	xKromJkKLYfwlt0Ju77k0n1CEv6b+VSHjPlctZLqu1eUyDKsewXb/K7/VyAePzg8elWCt6qK
	RtOfPf+43ULVI5r5uKOxDcH/nmSMJW86Jqtn6Vlyt1/YnKQQHGeed6io8XuLpl864dzTpReX
	8XRRy5VFKUa8
Message-ID: <2a09e4e5-8cf4-5754-4ce7-559049a64a7a@gmail.com>
Date: Sun, 7 Apr 2019 16:57:18 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <32f01e8c-9f8d-1103-40b8-432bfdb2cc57@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::533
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
X-List-Received-Date: Sun, 07 Apr 2019 14:57:25 -0000

Hi Marcin,
	I don't know exactly how that would be done in GRUB, but I'm afraid
that there's not an unique way to do this for all video card manufacturers.
	Your laptop probably has a key combination to switch the video output
(usually Function key + F5), or maybe your BIOS has an option for that,
something like "iGPU Multi-Monitor".
	If there's no BIOS option but they key combination works, maybe you
could get it working by using a hacky way, an usb keyboard emulator.

https://sewelldirect.com/learning-center/output-video-through-your-laptops-vga-connection

https://thehackerway.com/2017/09/05/get-back-the-low-cost-duck-now-squawks-like-an-original-usb-rubber-ducky/

Regards,
Jesus

El 7/4/19 a las 13:47, Marcin Snieg escribió:
> Dear developers,
> 
> I would like a feature in Grub that instead of showing grub's menu only
> on laptop's monitor it would show grub's menu on HDMI monitor when
> laptop's lid is closed. I did not find a solution for my issue on the
> Internet. My configuration is dual boot, laptop's lid closed and
> external monitor attached through HDMI port. When I try to select which
> OS to boot I need to do it without any display.
> 
> Please consider my needs,
> 
> Best Regards,
> 
> Marcin Snieg
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

