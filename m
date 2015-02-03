Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIdYK-0007Gs-Ni
	for mharc-grub-devel@gnu.org; Tue, 03 Feb 2015 08:30:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51049)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIdYH-0007CV-Hp
	for grub-devel@gnu.org; Tue, 03 Feb 2015 08:30:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIdYE-0005bn-Ac
	for grub-devel@gnu.org; Tue, 03 Feb 2015 08:30:01 -0500
Received: from mail-wg0-f45.google.com ([74.125.82.45]:59422)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YIdYE-0005bc-4E
	for grub-devel@gnu.org; Tue, 03 Feb 2015 08:29:58 -0500
Received: by mail-wg0-f45.google.com with SMTP id x12so44566686wgg.4
	for <grub-devel@gnu.org>; Tue, 03 Feb 2015 05:29:57 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=S3RxiP4/PMd6Hto+OryZMjl2acJ3ZMJUwwDERtvEZe0=;
	b=BpozXLiKTxPQzDEE22De6cH/i0GOYw6JcXRIMTsIbXXJXiz3TqVDeE/kMIXv7pbNje
	fhrQ8ETw3bEKeUn9zP2Ovjvp2TfTdWbxNylj9BWjmjI4he2SRkDwPNCP8U61QFdQj4Nb
	n0WJ6Wp9fse78W6GbEjlTgy2+dcxlY9a9t4UoYPXbeYjcSjnAY5SezEPsLwB7tDSxhHv
	Yx45M+Z4ZZ/HAXV9l9pYsE+30SzPlndHR3cPMrKwHG6lCX0zs+C6pronfkqufR1XIUN2
	CGCzvBBq3Rv8A9cqomRXCxtwP9ZLseDQFIXT/mhCNBAeCu2YGjylrzAoHmLuHwRzi07d
	dXZg==
X-Gm-Message-State: ALoCoQnVXGGbSv93Iea+d8ROZlkoPthZSNLTPIA8GFmLjeYiSLCy08TXLWHvG+56/UzlcnBoEXMT
X-Received: by 10.194.24.195 with SMTP id w3mr52256182wjf.135.1422970197482;
	Tue, 03 Feb 2015 05:29:57 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id cy8sm24641500wib.9.2015.02.03.05.29.56
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Tue, 03 Feb 2015 05:29:56 -0800 (PST)
Date: Tue, 3 Feb 2015 13:29:54 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: R_ARM(_THM)_MOVT_ABS(_NC) support
Message-ID: <20150203132954.GV4278@bivouac.eciton.net>
References: <CAN9vWDJOzr6WVQi82kSpO1at38NETPUf4CdWMRE8_sMqaEOezg@mail.gmail.com>
	<20150131114509.GN4278@bivouac.eciton.net>
	<CAN9vWDL5zrveK=VLGLSAOZTOgxwu6X7ZW97xnk7JNVCJpGbn9A@mail.gmail.com>
	<20150201105112.GO4278@bivouac.eciton.net>
	<CAN9vWDLET8ef2hUL01yeQ__CvpQWxJ-xvxL9uy=qbd-1hsJO0A@mail.gmail.com>
	<20150201123253.GP4278@bivouac.eciton.net>
	<CAN9vWD+3N73iaD6n2rYaEp-mWrKJkbxk2WJXz7MC-NXXLd9OCg@mail.gmail.com>
	<CAN9vWDKgz5p9xqK3q9+f=Yz4JuSg-6L0uw9dMrutkFUTjyW+Ng@mail.gmail.com>
	<20150203122714.GU4278@bivouac.eciton.net>
	<CAN9vWDKHpP7cP9EMULu6XMkjgTtgjiWSQoAHZREH1dV+N5OjAg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAN9vWDKHpP7cP9EMULu6XMkjgTtgjiWSQoAHZREH1dV+N5OjAg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 74.125.82.45
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Feb 2015 13:30:02 -0000

On Tue, Feb 03, 2015 at 01:38:06PM +0100, Michael Zimmermann wrote:
> I guess with "get in touch offline" you mean via IM?

Email is fine.
Or I'm leiflindholm on #freenode.

> What kind of setup annoys you? The repo is compile-able outside my
> build system.

The problem is that your repo was created as a checkout sometime last
summer, with some of your patches intersperesed with new merges
against newer upstream versions.

Git gives you the option for much less error-prone, and trackable,
workflows.

> I guess this is related to picking the new features, because the bug I
> reported should be reproduce-able with the mainline branch(u should
> get the error at runtime then).

I can actually reproduce the runtime error, so I will have a look at
that. However, I would still recommend reorganising your repo to
simplify collaboration.

/
    Leif

