Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hTUDb-0005vM-1L
	for mharc-grub-devel@gnu.org; Wed, 22 May 2019 12:35:55 -0400
Received: from eggs.gnu.org ([209.51.188.92]:36490)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hTUDY-0005v0-Ip
	for grub-devel@gnu.org; Wed, 22 May 2019 12:35:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <neil@nmacleod.com>) id 1hTUDW-00080u-V8
	for grub-devel@gnu.org; Wed, 22 May 2019 12:35:52 -0400
Received: from mail-it1-x141.google.com ([2607:f8b0:4864:20::141]:35965)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <neil@nmacleod.com>) id 1hTUDW-0007uK-Fk
	for grub-devel@gnu.org; Wed, 22 May 2019 12:35:50 -0400
Received: by mail-it1-x141.google.com with SMTP id e184so4087706ite.1
	for <grub-devel@gnu.org>; Wed, 22 May 2019 09:35:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=nmacleod-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=oWSHRpGGXYlvY0ty6vud0pJ0tZ7MUZ/9cyV1t613AjM=;
	b=XdGoJuAjAoVrnNyBwcYbdmjcvvgnUYwpHhIbvvUOa0gO0u23cr15s/ERq8Suqc03uW
	uzuEc64NjUscRM7TTHnPTg4ed6OTwozDCZR1vGiqQFz1yJEE8+m5pp13bKKuOyZ2ShMV
	Bu3GC1GuIFRyaO/9EyjTZ1CZaQsTXBf5aCuitQAvhjhTulUMiH6vjUl3kxSXXsu3wodj
	QPZHipvxING/nVZyBf3p9IzfaS0/ujKb+mYMZQF3syo5SKndNlU4LvBh5O8X57Y71fr5
	nY6Ni8kzaXRX+abJJHGQFPWdbq2lttFnVok/Ni4nlIjs6cJtDMhcHPM+8JJxZHHmfVMZ
	a/Dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=oWSHRpGGXYlvY0ty6vud0pJ0tZ7MUZ/9cyV1t613AjM=;
	b=hqCrvTmvJAgsutC/VTtmUTmO55pv+yIaTrmgq4VIG49+YUEw6QyRflAXmJGMz3/n4W
	LzeH+CO51hnyJTlT+isbg9b0ufVeAbrZR4UMFsE3c+NuCujrcCXHK7D3IrumZ5b0Ps9E
	u44dIAr+1M5hKL3K+8S8l0uy34y+Puagy6i8g2/V16Uu8WIkuRFTGoVthozkQKhhaXNP
	sEluwe9oIi87NHMe/2jtSjdzPJOMABlsAsQkCs+okpBsHlZcnucMJasBD/T1YipZ6mbW
	tY89U+m6tX1rHqV6720Rgf2bomXWMnCTtcAA1uHVGNeJYPG3VLBwvZyBzKUJY28+mANw
	Zt5g==
X-Gm-Message-State: APjAAAXJVW74alQCYZu0HY1Ajy1n5pIkDYYmZQfG0usGfGXvvOUjB8MQ
	wrShaQSvTO6vA8pYdlHA2k03zjDlUIq98+IJhxNtDv0Sq3g=
X-Google-Smtp-Source: APXvYqzfl8hHMswtBg7ykOguPZi8a+3AHDpbFoeaXLwISduy69Ct0TUaE5yrYtdT71VT2BIvNqMbYIS4h4gOPKf+YGk=
X-Received: by 2002:a24:4313:: with SMTP id s19mr10141095itb.126.1558542946273;
	Wed, 22 May 2019 09:35:46 -0700 (PDT)
MIME-Version: 1.0
References: <20190517090019.8357-1-mchang@suse.com>
	<20190517122632.7u5ee25qlcycdxoz@tomti.i.net-space.pl>
	<CAFbqK8nsPKn9M6dRND8JDnPGj3WXwx+NdZDzWAf0HRFuyzzmKw@mail.gmail.com>
	<20190520114923.rbc4nr57uut4cd3h@tomti.i.net-space.pl>
In-Reply-To: <20190520114923.rbc4nr57uut4cd3h@tomti.i.net-space.pl>
From: Neil MacLeod <neil@nmacleod.com>
Date: Wed, 22 May 2019 17:35:34 +0100
Message-ID: <CAFbqK8ktoT0Jkk=v6XAOiLD3iqeCCujAo7a0Xy6Rr4QK-bCeJA@mail.gmail.com>
Subject: Re: [PATCH] f2fs: Fix gcc9 error -Werror=maybe-uninitialized
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Michael Chang <mchang@suse.com>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::141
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
X-List-Received-Date: Wed, 22 May 2019 16:35:53 -0000

> Thanks! I allowed myself to add your Tested-by. I hope this is not a problem for you

Not at all!

> This and other fixes posted earlier are now in the tree.

Latest grub HEAD (53e70d30cf0d18e6c28bab0ab8d223a90d3e1b46) continues
to fail when building f2fs.c with gcc-9.1 due to a packed member issue
- Adrian (John? - sorry!) proposed a fix[1] and Michael confirmed it
is correct, but that fix doesn't yet appear to be in the master tree,
any ideas?

Thanks
Neil

1. http://lists.gnu.org/archive/html/grub-devel/2019-05/msg00096.html

On Mon, 20 May 2019 at 12:49, Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, May 17, 2019 at 05:16:34PM +0100, Neil MacLeod wrote:
> > Hi Daniel & Michael
> >
> > I've tested the new patch (in place of my attempt) and grub is
> > building successfully so it looks good here!
>
> Thanks! I allowed myself to add your Tested-by. I hope this is not
> a problem for you.
>
> Michael, thank you for posting the patch.
>
> This and other fixes posted earlier are now in the tree.
>
> Daniel

