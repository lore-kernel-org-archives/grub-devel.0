Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8QWo-0005ou-Pa
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 10:24:42 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42540)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8QWn-0005on-16
	for grub-devel@gnu.org; Mon, 25 Mar 2019 10:24:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8QWm-0007Ck-2z
	for grub-devel@gnu.org; Mon, 25 Mar 2019 10:24:41 -0400
Received: from mail-ed1-x52b.google.com ([2a00:1450:4864:20::52b]:33725)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8QWl-0007C2-Q2
	for grub-devel@gnu.org; Mon, 25 Mar 2019 10:24:40 -0400
Received: by mail-ed1-x52b.google.com with SMTP id q3so7727502edg.0
	for <grub-devel@gnu.org>; Mon, 25 Mar 2019 07:24:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=CJapPJzK4aCADQ4srMQME82Dh2ebpjSv45dDrN+H5tE=;
	b=BKIyksWCza5ynDeilEfIDvxFvxyFXGCj6HSmAzE13P5R8/SYR5okiMFWC1prL92ZQc
	8G4BaHWZbrozjT7oBqHVunkF5JclmxY4ikI5JI3emWWl7xC1S5SNRR5yV6MrLXTXHRd8
	6vrlvSBEljtWOGvQSMU3z78ALa+ockPoGAzGUB43EOv6qnZI/DTJMnQhEZtkEkj1E4Si
	L1eLbnsoPq6vsOXWGax9p3BSux40KAaxCJJwHy/A2RxgTZDSK/jamjSgrBsMzV2Y9aQG
	TTPB/FyibMBXRmL3gwuUibIpjiunlGUDg3iDYKMUKcygeF/FoVGB5oGw10RhDJ+UpjFd
	+6XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=CJapPJzK4aCADQ4srMQME82Dh2ebpjSv45dDrN+H5tE=;
	b=DWN6Tt2GY/t8veUSeVLJbbxZA87gjcJBZ0q6fTSkZNsD72tTbIEdgV2Ei6OpQTJD1N
	glWJiAkArE+p/KcSv/jnmmZO+JRI8iP0n3oZZUdcJlIok59rHc6Ol+n4DeA7+hen56OT
	tfggFDMTMqlGsKFiSppX+A/RXIs0sFGPig6ftE42yjTbswyJjMIrrZDWtc/9DdZ6tvod
	kiCQmvUuLSLcjHFyQPZcArnMXW/0bHzV7XJDKNO3pgrwvrKpHaf+pGjdy+WmtEQqnnGs
	odRueAZz7hdlA1aJvqoqgsgLRbxjhwi2eqRmKlMweo6B744v+oETM0+jTrD+bz2u6FTl
	elYQ==
X-Gm-Message-State: APjAAAUvwnLKplm7ojBLP95x5NcGlHq2xfzFsJIJT113U2fKmXkWxhxJ
	L9AJs3cx6CT774WyXHCcVuO8wu1OUwpihwr58/wiisxS
X-Google-Smtp-Source: APXvYqxPc4rdKl7GSZixhUkPht+AQh4p+uciA+uuUwfe27NM8BoDgSTw77krUyG9vQqZITHN4uTE2NmpFbxRR2CR4k4=
X-Received: by 2002:a17:906:4c45:: with SMTP id
	d5mr14228944ejw.133.1553523877661; 
	Mon, 25 Mar 2019 07:24:37 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JNsAVCgZYaVY8KVocY1fngs07r+=9Eot9tJ1GE0b8Xuog@mail.gmail.com>
	<20190325115844.nqiqoesn7slq6vrz@tomti.i.net-space.pl>
	<CAEaD8JPviVrSYYO_nS=jRntwWSaS7S2m_SmP=JQcJDjCvWODKw@mail.gmail.com>
In-Reply-To: <CAEaD8JPviVrSYYO_nS=jRntwWSaS7S2m_SmP=JQcJDjCvWODKw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Mar 2019 15:24:25 +0100
Message-ID: <CAEaD8JOgn-3TyBLxq-ouRU0f7cAks-96N+0GTSdJp9r282np3Q@mail.gmail.com>
Subject: Fwd: [PATCH] POTFILES: Don't include gnulib in grub.pot
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::52b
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
X-List-Received-Date: Mon, 25 Mar 2019 14:24:41 -0000

---------- Forwarded message ---------
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Date: Mon, Mar 25, 2019 at 3:22 PM
Subject: Re: [PATCH] POTFILES: Don't include gnulib in grub.pot
To: Daniel Kiper <dkiper@net-space.pl>


On Mon, Mar 25, 2019 at 12:58 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> Sadly this patch does not look complete. ./grub-core/lib/gnulib is still
> included. And as Colin pointed out missing SOB.
This directory still exists, at least in my copy. I didn't spend any
time figuring out if this is intended or stale. In either case I don't
want those file to accidently end up in POTFILES


--
Regards
Vladimir 'phcoder' Serbinenko


-- 
Regards
Vladimir 'phcoder' Serbinenko

