Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaU9K-0006Hr-09
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 08:38:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaU9H-0006Gx-Lh
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:38:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaU9D-0006Dr-Ma
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:38:47 -0400
Received: from [199.232.76.173] (port=54358 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaU9D-0006Dd-Hq
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:38:43 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:50352)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaU9D-0000ZZ-1l
	for grub-devel@gnu.org; Mon, 10 Aug 2009 08:38:43 -0400
Received: by bwz22 with SMTP id 22so2777383bwz.42
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 05:38:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=A4wjvAFicueVPT4LxXeyCUR9Kz94iHp5mqo0TUDEQ9c=;
	b=cxeGxE8peVKQjdYKBEAEv5YDPmJs8elv7KGrUjqGhAQvvrYrp4B/AYWY4KEYvTW2k7
	IdPup1ZXaWotTlaCuLD279W+gtqwHZsFwQB0mRL+zNUqbgif9BRP8gl94jjxj5RdH9iK
	LbXhxt930MN7+cipukB2wBeUMZTVqaW4CGR1w=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=wsW4xtWptz/6qY5DEvlBaQQ93JqVPXvuqIDmAcGOnzWL5L63AGNAVWE2cu24MsucKP
	+fiia/d5uDR5DMireqY/twA5z51jj4dhatGabNAsfYTC6vRtDhhym2wSEmWpVeGfLHT0
	ZIju/rFE2xWDEa9aX1SyxU6YVs73SEVDW7YsQ=
MIME-Version: 1.0
Received: by 10.204.70.196 with SMTP id e4mr6016135bkj.65.1249907922175; Mon, 
	10 Aug 2009 05:38:42 -0700 (PDT)
In-Reply-To: <20090810122141.GV11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
	<d7ead6de0908100505w2e3f38b9o151db8fbc0c5870d@mail.gmail.com>
	<20090810122141.GV11691@riva.ucam.org>
Date: Mon, 10 Aug 2009 14:38:42 +0200
Message-ID: <d7ead6de0908100538q5948f3c2h1e8a8d5f04cecf6a@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 10 Aug 2009 12:38:47 -0000

> Yes, it completely skips modesetting.
>
>> What if the same mode is passed as a value? Does linux redoes the
>> modesetting?
>
> Yes, which permits it to display text since now it's set up a linear
> framebuffer.
Why can't linux use linear framebuffer for its framebuffer console?
>
>> If 0x0F04 works ok I would prefer to always pass it when kernel is
>> booted in graphical mode. VESA mode numbers are an artifact and when
>> grub2 has its own graphical drivers it won't correspond to anything.
>
> It's not the best solution; it's just closer than what's there right
> now. The problem with 0x0F04 is that the kernel doesn't know how to
> display text until it brings up its own framebuffer, and we need to
> figure out how to tell vesafb to come up early so that the kernel can
> display text if necessary. At the moment it seems that (a) either 0x0F04
> or a VESA mode number is appropriate if GRUB is booting in graphical
> mode; (b) kernel work is needed to do better; (c) as such it is probably
> not appropriate for GRUB to boot Linux in graphical mode by default just
> yet.
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


