Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V0frm-0006zb-Q8
	for mharc-grub-devel@gnu.org; Sat, 20 Jul 2013 18:43:06 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53602)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V0frk-0006zN-EC
	for grub-devel@gnu.org; Sat, 20 Jul 2013 18:43:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V0frj-0004UZ-Ff
	for grub-devel@gnu.org; Sat, 20 Jul 2013 18:43:04 -0400
Received: from mail-vc0-x22c.google.com ([2607:f8b0:400c:c03::22c]:48069)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1V0frj-0004UV-C1
	for grub-devel@gnu.org; Sat, 20 Jul 2013 18:43:03 -0400
Received: by mail-vc0-f172.google.com with SMTP id m17so2304115vca.3
	for <grub-devel@gnu.org>; Sat, 20 Jul 2013 15:43:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=GpZLMb4xDnU6swacoSGLpyX9RQ2cDgUlHjynlH3w7wM=;
	b=dYDeBb45wyiyfVEcWHFihzNKwBwXGTbYz/a+bLmZxXFSm/DLaxpSIGWRjBkbtoM91J
	qAbV1KdfzzybN4c1i1dMfbQJEpAlgSzNyW6tF9UnJyQ9tc7X63Vb2saH6ZgDkbMoEAPo
	W686eqWzLwKSyu+a/9fYOJnjpIYesnuM3r8hWTesWOuDKKrNm6k1SL8pcExVSNJ/f4UT
	YOuuZ14lhMB1bwwxcyWZ0zYe1+dJTbGwbKz6AaaVL5Q95WO/ec2Cava9qAa9GN+XEEZg
	q93zuyXSedc8reKnpjM3F5NyjWx7kSWpnU9gdUYdS1/GssGtCtdRxyXFttUpy3ozKU0c
	D+KQ==
MIME-Version: 1.0
X-Received: by 10.221.64.18 with SMTP id xg18mr7640798vcb.57.1374360182627;
	Sat, 20 Jul 2013 15:43:02 -0700 (PDT)
Received: by 10.220.163.70 with HTTP; Sat, 20 Jul 2013 15:43:02 -0700 (PDT)
In-Reply-To: <51EB078D.3070303@volny.cz>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
	<1351628069.2535.33.camel@king.jenpiliny.cz>
	<CALUrRGcU=ou9DnYMcaxnHjWLGgxMHBBPZbFhwiTut8-4mFeEjQ@mail.gmail.com>
	<51E00C7F.6080700@gmail.com> <51E45E19.6080401@volny.cz>
	<51E59E32.4080608@volny.cz> <51E59EFE.6080301@volny.cz>
	<51E81366.10804@volny.cz>
	<CALUrRGcBdVTyi6Ppo2sOsE8kCAVCNiHNABqrS5SewBqr6uTBBg@mail.gmail.com>
	<51EB078D.3070303@volny.cz>
Date: Sat, 20 Jul 2013 16:43:02 -0600
Message-ID: <CALUrRGeeL2VCjZW+oPBjA3KKzoBHp2LKNpm55rxOU-y2tfDG4Q@mail.gmail.com>
Subject: Re: [PATCH] Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image
	generation.
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c03::22c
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
X-List-Received-Date: Sat, 20 Jul 2013 22:43:05 -0000

On 7/20/13, Ale=C5=A1 Nesrsta <starous@volny.cz> wrote:
>
> Hm, it's pity. So, there is at least one additional bug somewhere... :-(
>
> ...
> Could You test if Your keyboard will work on fuloong when You use only
> OHCI module (don't include/load EHCI module in GRUB)?
> (EHCI module is not needed for USB keyboard in the case when keyboard is
> connected to root port - and it is Your case, according to Your lsusb
> output.)

It doesn't work either, :-(

Thanks,

--=20
Javier.

