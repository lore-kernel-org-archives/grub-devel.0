Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YGZXJ-0003YN-B0
	for mharc-grub-devel@gnu.org; Wed, 28 Jan 2015 15:48:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46428)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YGZXG-0003Wx-Rv
	for grub-devel@gnu.org; Wed, 28 Jan 2015 15:48:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YGZXB-0007c3-QD
	for grub-devel@gnu.org; Wed, 28 Jan 2015 15:48:26 -0500
Received: from mail-wi0-f170.google.com ([209.85.212.170]:35312)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1YGZXB-0007bd-Jb
	for grub-devel@gnu.org; Wed, 28 Jan 2015 15:48:21 -0500
Received: by mail-wi0-f170.google.com with SMTP id bs8so6140784wib.1
	for <grub-devel@gnu.org>; Wed, 28 Jan 2015 12:48:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:cc:subject:message-id:references
	:mime-version:content-type:content-disposition:in-reply-to
	:user-agent;
	bh=16wH29hlHI+aIuqBLYCUF3wKGVZr1kuTWSClyeVKAp4=;
	b=FVyE1sNGxWpwZhqDEJ/ox423EZ4hR0+EuOyU5zOA5txrcXcvDBWHeXj5J9yxWl5CW2
	TyG3OZIXCu4SJ/zJ1Spfl9IJ2zUz+raG9dJamYbDWjGU38Ubg6mPlWsPZWUlCUx0hpRH
	44cce01DiyD42+0Oq7pN6loc3faYF+ju6rjHU/j1NsE7+KoYsHBBoigPolyc1rVHBUyS
	y04FQ0BnFsQBhP4CbUpAgEwQBUhZ+68TzSJjWnP3eS64Kw6Ic2eELFOz6YP5U8syuCgQ
	duM8m7o5CU2HMsvTy3GfpTtS4TFwkQa2H+bV8uUHTQrJOvwsziGfsXgcOVy9yohCXbdz
	YS/w==
X-Gm-Message-State: ALoCoQkqGZUFpnK4EqB9kL0hJJFnUUIbyjn4gEXXpPrelEuHlE4eYesMCknXpIgRKzZZhPca/jJW
X-Received: by 10.180.74.6 with SMTP id p6mr10952398wiv.79.1422478100543;
	Wed, 28 Jan 2015 12:48:20 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2])
	by mx.google.com with ESMTPSA id ul1sm7625258wjc.0.2015.01.28.12.48.16
	(version=TLSv1.2 cipher=RC4-SHA bits=128/128);
	Wed, 28 Jan 2015 12:48:19 -0800 (PST)
Date: Wed, 28 Jan 2015 20:48:14 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: commit 3661261f breaks arm64
Message-ID: <20150128204814.GI4278@bivouac.eciton.net>
References: <20150128183359.GG4278@bivouac.eciton.net>
	<20150128215856.4bc94ca7@opensuse.site>
	<20150128193624.GH4278@bivouac.eciton.net>
	<CAEaD8JM3jswbAPiAGfm0EdOF7tcY-TSUOjybt8nToerm5tqiBg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JM3jswbAPiAGfm0EdOF7tcY-TSUOjybt8nToerm5tqiBg@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.212.170
Cc: Andrey Borzenkov <arvidjaar@gmail.com>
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
X-List-Received-Date: Wed, 28 Jan 2015 20:48:28 -0000

On Wed, Jan 28, 2015 at 08:39:43PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > > Why subshell?
> >
> > Brainless cargo culting to look similar to the preceding $target_cpu
> > checker, which actually does something relevant with its subshell.
> >
> > If I drop that, is that an acceptable fix?
> Yes.
> I probably should define guidelines for platform-specific options and clean
> up existing inconsistencies but it's low priority.

Thanks - pushed.

/
    Leif

