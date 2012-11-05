Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TVAKV-0005Oa-3F
	for mharc-grub-devel@gnu.org; Sun, 04 Nov 2012 19:14:15 -0500
Received: from eggs.gnu.org ([208.118.235.92]:35795)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TVAKS-0005OU-Vz
	for grub-devel@gnu.org; Sun, 04 Nov 2012 19:14:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TVAKS-0002bk-7o
	for grub-devel@gnu.org; Sun, 04 Nov 2012 19:14:12 -0500
Received: from mail-oa0-f41.google.com ([209.85.219.41]:64565)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1TVAKS-0002bc-2e
	for grub-devel@gnu.org; Sun, 04 Nov 2012 19:14:12 -0500
Received: by mail-oa0-f41.google.com with SMTP id k14so5851076oag.0
	for <grub-devel@gnu.org>; Sun, 04 Nov 2012 16:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=64fyelYLwY3eaqdmidNLTZfVzp/ucgRa/dyiOdMlBGM=;
	b=OQRrFJlBHrt10+BVTauAMDX1dxH8Ozqp7PIjZeonAGSfRaLKHz8l9arhjbPka92oYq
	uuRGA8qgUfCC3Gq04XuGzNzV8K6ZhfXIGiheRGN4UDWEHCGnX8Ya6wpFkuZ8cLRoCCtD
	G0kTLr7c1qqH985oa5hbrIFwsUZgPRCZXowDQVhjB0RsTwosIUf5vcQ01r8A7Mjc0vmO
	GsskFOaqnrESPqpTwv3rLC5ki2Ez7MMJzhfC/LKbwUvIcaYD0lOqufdQ4rSsKmgnci+A
	t5Ji/O7G+wi0Ju/xhaC9yeEhWZg3v1JGaunMWibVW4BA4kqRFhnkG6yRpNkKrQR9xDe+
	/XIg==
MIME-Version: 1.0
Received: by 10.182.18.142 with SMTP id w14mr6674451obd.65.1352074451218; Sun,
	04 Nov 2012 16:14:11 -0800 (PST)
Received: by 10.76.87.34 with HTTP; Sun, 4 Nov 2012 16:14:11 -0800 (PST)
In-Reply-To: <5096E358.5080304@gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<CALUrRGc9gu-M_cMnd+uwTcBKXzpre3sFdPcRhVumRYh4RCBvaw@mail.gmail.com>
	<5096E358.5080304@gmail.com>
Date: Sun, 4 Nov 2012 18:14:11 -0600
Message-ID: <CALUrRGdZWYj7Grcr+6iPtnWfpxvq5yr0STPge3SBHwzYR4GGGg@mail.gmail.com>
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
X-List-Received-Date: Mon, 05 Nov 2012 00:14:13 -0000

On Sun, Nov 4, 2012 at 3:51 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> On 04.11.2012 18:31, Javier Vasquez wrote:
> ...
>
> When time permits (most likely next Sunday) I'll make for you an image
> that I've tested on my fuloong to see if it makes any difference.
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko


I'll wait for that then...

Thanks a lot,

--
Javier.

