Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hDeFu-0001nd-Eu
	for mharc-grub-devel@gnu.org; Mon, 08 Apr 2019 20:04:50 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43853)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDeFr-0001nE-No
	for grub-devel@gnu.org; Mon, 08 Apr 2019 20:04:48 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hDeFq-0000V4-Kc
	for grub-devel@gnu.org; Mon, 08 Apr 2019 20:04:47 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:45958)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hDeFq-0000Ss-8x
	for grub-devel@gnu.org; Mon, 08 Apr 2019 20:04:46 -0400
Received: by mail-ed1-x542.google.com with SMTP id f19so6258151edw.12
	for <grub-devel@gnu.org>; Mon, 08 Apr 2019 17:04:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=8RMqCbx7+sgmRFuZ8sK3mAkSfIP2WU3v7h3TmezeZZs=;
	b=dBSRvM80WLo/QFTVMekIxZGoYv+c/gsov3h76hvZLgcFh73f3//thMW7QnctHFUb6h
	lDX885Mb8Y/fa0QEc5/I2SyaZsGvrlbDl2PcbxCit0Nq/M13KizJHTK+q77n/27OTzoZ
	oHsZXKRcKufuKKHc5HoSNDDpyZwlcEvo/f/IEh2RZFZjdtpoRien/Boo/UKHc4M+EMsv
	y/H0H3p+wjE8/1kIQiVG0ZB6gGHFJp7fE+spOjoGCz+wHehgh37kb/gmiqnnvZ5nR9L/
	lnDri6WleMGJm2Tgg2AWLoD6Z1OxKs9MPxwzf54TWirp9DnuwLqZxR588XF6rK0fVgjX
	vA1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=8RMqCbx7+sgmRFuZ8sK3mAkSfIP2WU3v7h3TmezeZZs=;
	b=h/kgltnoM8bPWG42nyuLLGbFR2YrbX+ia9mAvliYewkezEJOfFQoqCdS3RTEir6hsU
	lVrBGLuijzPyurFuuxnqCFdHrLBXNHAnFTY9S6UdI4rfwOWi2gtLiPGAce9nNDmPWcRQ
	1A7QzkvenyBj1RQTR4USy9ZhsjNXfxjN7wB6ZWuvkW0tWaFdQy3i7mADnXF9LG9rvaR4
	EgvkIzukXZCC1ZYpOjSWYxpMyfs/yPUMkUtAAChFHZtI1vx5HpnntUsj/Irh6bQ98bCu
	bL7qDJZvItRbs5ahXMNnXmAisLDq9iTITCp+4PnkD7LnjwRSxJnZlTiE27/oKsg8HJIG
	aGFA==
X-Gm-Message-State: APjAAAWbZD13I+VpmHqDl0ZOmt1tMmZ7edzN8PmT0v6TfPFXR1dKw3wY
	3LJAcEMyqtDd9hWKGn22RQ8TJCMT1ZtASlznZ9Sblc63r9A=
X-Google-Smtp-Source: APXvYqwD216jW303/HvAHOuRH96Pd79iCoAnSOgMv9X459yr3NCsks0pKp8xz/q0qoHY7LTARssQ93S81Jukzh4EJ/Y=
X-Received: by 2002:a17:906:6aca:: with SMTP id
	q10mr18060774ejs.54.1554768284748; 
	Mon, 08 Apr 2019 17:04:44 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JN6NhbCJauH_sVsm=_eX8todc7tjyqBMVsjUe5Yejmd=A@mail.gmail.com>
	<20190408100719.6pjufya2gpnkr3vp@tomti.i.net-space.pl>
In-Reply-To: <20190408100719.6pjufya2gpnkr3vp@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 9 Apr 2019 10:04:32 +1000
Message-ID: <CAEaD8JNovN20pJnG4gyO_TtWC2n-RaowjR=f8G-z8vDkj465TA@mail.gmail.com>
Subject: Re: [PATCH] Change fs functions to add fs_ prefix
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Tue, 09 Apr 2019 00:04:48 -0000

On Mon, Apr 8, 2019 at 8:07 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Mon, Apr 08, 2019 at 03:28:48PM +1000, Vladimir 'phcoder' Serbinenko wrote:
> > commit 820906d7b1e68559bcf1b3e0cb56e46cded3e84b
> > Author: Vladimir Serbinenko <phcoder@gmail.com>
> > Date:   Mon Apr 8 07:24:24 2019 +0200
> >
> >     Change fs functions to add fs_ prefix
> >
> >     This avoid conflict with gnulib
> >
> >     Signed-off-by: Vladimir Serbinenko <phcoder@google.com>
>
> Is it at least build tested for all supported platforms?
Yes, build-tested
> If yes you can add Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Daniel



-- 
Regards
Vladimir 'phcoder' Serbinenko

