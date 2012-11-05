Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TVAHp-0004IC-Fw
	for mharc-grub-devel@gnu.org; Sun, 04 Nov 2012 19:11:29 -0500
Received: from eggs.gnu.org ([208.118.235.92]:35485)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TVAHm-0004Hy-RK
	for grub-devel@gnu.org; Sun, 04 Nov 2012 19:11:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TVAHl-0002Gx-Oe
	for grub-devel@gnu.org; Sun, 04 Nov 2012 19:11:26 -0500
Received: from mail-oa0-f41.google.com ([209.85.219.41]:61967)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TVAHl-0002Gm-Iq
	for grub-devel@gnu.org; Sun, 04 Nov 2012 19:11:25 -0500
Received: by mail-oa0-f41.google.com with SMTP id k14so5849573oag.0
	for <grub-devel@gnu.org>; Sun, 04 Nov 2012 16:11:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=k4X/yspAoBnbD4BvF7naulaZaQBx8aXUfEk7oPWY8TY=;
	b=aa6Se+RY7M0stZqSWSqcK6/kFdTvfB7iblXOtgSGZ4PsITNNrnbOXTtv/rOllHy1dd
	XZmrLTd9yDV+aq7roVXzR5+SISXu6gIDc/48UOHcRtC5qh7oKVm6nwZbnRg8dXaaruuq
	S/CJvi2Psd1X71iYkMyfUYUSVM5ve9E2HQW1YqOqkGfREI1jKafanEwexxw0R072uZNJ
	5F+wMgZc/FPGM78EQlEPT1hbGdwbdAEXe2/mfNMWj7LHwEJOAZdVmQZFKULmpjH2/og6
	08QsIMej5JccCQU0W0cW6PAxxBqahhWW/hGpp2DQ6PQn6gQbmY6bM5jEs59rK/r2DCLw
	DQiQ==
MIME-Version: 1.0
Received: by 10.60.170.176 with SMTP id an16mr6499919oec.57.1352074284749;
	Sun, 04 Nov 2012 16:11:24 -0800 (PST)
Received: by 10.76.87.34 with HTTP; Sun, 4 Nov 2012 16:11:24 -0800 (PST)
In-Reply-To: <1352063151.3020.36.camel@pracovna>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<CALUrRGc9gu-M_cMnd+uwTcBKXzpre3sFdPcRhVumRYh4RCBvaw@mail.gmail.com>
	<1352063151.3020.36.camel@pracovna>
Date: Sun, 4 Nov 2012 18:11:24 -0600
Message-ID: <CALUrRGen8z61b+dgYERf--ocC3dXCGzMZpKQMLEXSnu5N4EV8A@mail.gmail.com>
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.219.41
Cc: =?UTF-8?Q?Llu=C3=ADs_Batlle_i_Rossell?= <viric@viric.name>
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
X-List-Received-Date: Mon, 05 Nov 2012 00:11:27 -0000

On Sun, Nov 4, 2012 at 3:05 PM, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
>
> OK, OHCI is present as companion controller, i.e. directly connected USB
> keyboard should work.
>
> As You wrote, USB probably does not work at all - it seems like OHCI
> driver is not loaded by GRUB.
>
> There should be some "insmod ohci" command in grub.cfg somewhere in
> "00_header" section - is it there, did You check it?


I added both ohci and ehci, and no effect...

Thanks,

--
Javier.

