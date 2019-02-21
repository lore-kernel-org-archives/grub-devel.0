Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwqCq-0002lt-9C
	for mharc-grub-devel@gnu.org; Thu, 21 Feb 2019 10:24:12 -0500
Received: from eggs.gnu.org ([209.51.188.92]:60846)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1gwqCo-0002fr-Af
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:24:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dann.frazier@canonical.com>) id 1gwqCn-0006gO-EJ
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:24:10 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:38703)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <dann.frazier@canonical.com>)
	id 1gwqCn-0006eD-7J
	for grub-devel@gnu.org; Thu, 21 Feb 2019 10:24:09 -0500
Received: from mail-oi1-f200.google.com ([209.85.167.200])
	by youngberry.canonical.com with esmtps
	(TLS1.0:RSA_AES_128_CBC_SHA1:16) (Exim 4.76)
	(envelope-from <dann.frazier@canonical.com>) id 1gwqCl-00011J-Nz
	for grub-devel@gnu.org; Thu, 21 Feb 2019 15:24:07 +0000
Received: by mail-oi1-f200.google.com with SMTP id v138so785771oie.13
	for <grub-devel@gnu.org>; Thu, 21 Feb 2019 07:24:07 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=QYx34AdO+R1g7T5epOKm50DYGNaEEfG1Q5FS1Mwimzk=;
	b=JJI1T267aUmWQadCo0cdkklezzr9tja2ayA4HLuixrRwf1XBDzfApV2F7pTCPX2Kdq
	6RgOvWh5sXT7MiTU7UXIzVVvhYT80Ok9yUPcC41rQ/AWx5aTQe+jgAeTIzikjLYwrlQu
	fWrnI58RpUgiHhfsyLKMyVmDhTZc+BcR6UHGzkOMuDisucDXYe5ogaHvXwkA8kvjYnHC
	Y5vPPcUYic4cWQAWMj2ISZe9tjxDfqCGLQNQAmf5v9lknoEk7ZyjPTKuqvdA6qq+4Ttm
	p2BY5ezcUmkJoU84giNqN0uUablPbzm1lchApNpBX8BUPrk3YaGrEiAVGCd8SlW6Na47
	m0AQ==
X-Gm-Message-State: AHQUAuYPVyfjipocTVqklpz1ZS2vLT1FOzi0TrilTwIZ4AnvJQECLZaW
	oQi8mmx5/G4ZJGejikXQJaj4Jh5+2N/fSipOyrnafY9r+eAOyTmnYo1zReYFnGWXQ8YeXAY9m1Y
	g2j6mRF6Jb8LWdXIH+KRRAo0PuT+2yBSKsc8kkFIrsDBT
X-Received: by 2002:a9d:6195:: with SMTP id g21mr12114245otk.76.1550762646358; 
	Thu, 21 Feb 2019 07:24:06 -0800 (PST)
X-Google-Smtp-Source: AHgI3IaVamOdpTh40uXuMY8UiTGnFssAXN1YbAs2sDD++qKT9e/ErzjVlXUCFsYdToBDtnUUXBCuIkMsQlSbQ77v5BQ=
X-Received: by 2002:a9d:6195:: with SMTP id g21mr12114209otk.76.1550762645826; 
	Thu, 21 Feb 2019 07:24:05 -0800 (PST)
MIME-Version: 1.0
References: <20190211024234.6975-1-93sam@debian.org>
	<20190221114110.z5nm5zhoyr3q5ngh@bivouac.eciton.net>
	<CALdTtnvcoCnkmdeK70_d4FHNWzDRshUuE+q8afUKBQwui-jfqQ@mail.gmail.com>
	<20190221145343.u5aeudro5llhsjt2@tack.einval.com>
In-Reply-To: <20190221145343.u5aeudro5llhsjt2@tack.einval.com>
From: dann frazier <dann.frazier@canonical.com>
Date: Thu, 21 Feb 2019 16:23:54 +0100
Message-ID: <CALdTtnv_DWBC8i31Vuz=VAovw4MrUD4n8M+FoL9xcxzZF9J9uQ@mail.gmail.com>
Subject: Re: [PATCH] grub-install: check for arm-efi as a default target
To: Steve McIntyre <93sam@debian.org>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, 
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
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
X-List-Received-Date: Thu, 21 Feb 2019 15:24:11 -0000

On Thu, Feb 21, 2019 at 3:54 PM Steve McIntyre <93sam@debian.org> wrote:
>
> On Thu, Feb 21, 2019 at 03:23:55PM +0100, dann frazier wrote:
> >On Thu, Feb 21, 2019 at 12:42 PM Leif Lindholm <leif.lindholm@linaro.org> wrote:
> >>
> >> Hi Steve,
> >>
> >> On Mon, Feb 11, 2019 at 02:42:34AM +0000, Steve McIntyre wrote:
> >> > Much like on x86, we can work out if the system is running on top of
> >> > EFI firmware. If so, return "arm-efi". If not, fall back to
> >> > "arm-uboot" as previously.
> >>
> >> Right, this clearly needs a fix.
> >>
> >> > Heavily inspired by the existing code for x86.
> >>
> >> Mmm. I would much prefer if we could break out the efi test in a
> >> separate helper function. And clean it up while we're at it.
> >
> >fyi, I made an attempt at this a while back:
> >http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00082.html
> >http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00081.html
> >http://lists.gnu.org/archive/html/grub-devel/2018-08/msg00083.html
>
> Arg, sorry - never saw those or I'd have commented already. :-/

No worries. Happy to let you run with it, just wanted to share in case
there was anything worth stealing.

> Looking now:
>
>  * I'm not sure I'd bother with the is_efi() change in the
>    Windows-specific code but meh. :-)

Right, only done for consistency.

>  * You're only allowing arm-efi as a default when is_virt() is
>    true. While I'm also *initially* caring about armhf VMs myself, I
>    think that changes in recent U-Boot mean that arm-efi is a sensible
>    option on bare metal too?

Yeah, at the time I was aware of the efi work on uboot, but it wasn't
clear to me what the right build of GRUB would be in that case, so I
left that for later. And later it has become! :)

  -dann

> --
> Steve McIntyre, Cambridge, UK.                                steve@einval.com
> You lock the door
> And throw away the key
> There's someone in my head but it's not me
>

