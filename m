Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VJe9o-0006Qt-Nt
	for mharc-grub-devel@gnu.org; Wed, 11 Sep 2013 02:44:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60325)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJe9g-0006QM-Kc
	for grub-devel@gnu.org; Wed, 11 Sep 2013 02:44:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJe9a-0008PM-M0
	for grub-devel@gnu.org; Wed, 11 Sep 2013 02:44:00 -0400
Received: from mail-ie0-f174.google.com ([209.85.223.174]:61945)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1VJe9a-0008PD-HI
	for grub-devel@gnu.org; Wed, 11 Sep 2013 02:43:54 -0400
Received: by mail-ie0-f174.google.com with SMTP id k10so9683401iea.5
	for <grub-devel@gnu.org>; Tue, 10 Sep 2013 23:43:53 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type:content-transfer-encoding;
	bh=UGKYpGtgp6RSMK0Z+ZBMVJ8Jo8RVbUYb2cATlAlIflU=;
	b=e/fgEbidxhnl3WGp7oT012Kbfs0XEl6Pm16mLOzz8M7WuaQHl4ZhQQN2tq0IOR0a8q
	rY9b9ic/slH9He4AG42KuxHn+eEM7uhxwdO+bJ+1XztJzUJ8g41Ji9TfN0AE5MeFj+x2
	eZF9rTu64O/KrZwU18Bnmr9DLQ9RCZVxf1FcZ+AwGVik6wIVXDeWpUuXWZj7UKUGAugP
	q54BogeZLn5QWVzHL9PsbkW8H5vK/35wHaw1XjnbsXcGCwaJg4krjzcABfCqOkQQHVEi
	rl2MzLqHUEpUcizrfL9xFkZoartqgWJBrguHFQnxP0EkTWAEukZo1J5TwH6Udvp3iK7O
	AW3Q==
X-Gm-Message-State: ALoCoQnZqCeYI3fvG+oqtnZnMH6/lFQvLPdtblSiViy/9xW8KTyZ1RSvuz6vFtMdN5Z3jlwSnGQy
MIME-Version: 1.0
X-Received: by 10.50.33.38 with SMTP id o6mr5508igi.52.1378881833609; Tue, 10
	Sep 2013 23:43:53 -0700 (PDT)
Received: by 10.64.172.133 with HTTP; Tue, 10 Sep 2013 23:43:53 -0700 (PDT)
In-Reply-To: <522FC0BE.5020807@gmail.com>
References: <20130829172603.GP18151@rocoto.smurfnet.nu>
	<20130910121333.GA2737@rocoto.smurfnet.nu>
	<522FC0BE.5020807@gmail.com>
Date: Wed, 11 Sep 2013 07:43:53 +0100
Message-ID: <CAF7UmSyQfeUt-PEeqyG=BN89CtScpN-AJ5C-M7OLt_nRs33wqg@mail.gmail.com>
Subject: Re: calculation overflow in grub_mm_init_region (patch)
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.223.174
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
X-List-Received-Date: Wed, 11 Sep 2013 06:44:07 -0000

On 11 September 2013 02:00, Vladimir '=F6-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> This fix looks correct but as indicated by us not having discovered this
> bug earlier, this is a very unusual case and it's difficult to ensure
> that similar bug doesn't pop up in another place or that we don't suffer
> a regression. I'd prefer to exclude top 4K of adressable memory from
> heap as safety measure. Are you ok with this approach?

I am happy with that.

/
    Leif

