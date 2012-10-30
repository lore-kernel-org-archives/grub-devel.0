Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TTID2-0004KO-Hg
	for mharc-grub-devel@gnu.org; Tue, 30 Oct 2012 16:14:48 -0400
Received: from eggs.gnu.org ([208.118.235.92]:40076)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1TTICv-0004JK-Qz
	for grub-devel@gnu.org; Tue, 30 Oct 2012 16:14:47 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1TTICo-0007cB-At
	for grub-devel@gnu.org; Tue, 30 Oct 2012 16:14:41 -0400
Received: from smtp.volny.cz ([62.44.29.27]:60781)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <starous@volny.cz>) id 1TTICn-0007bm-Nz
	for grub-devel@gnu.org; Tue, 30 Oct 2012 16:14:34 -0400
Received: from [192.168.1.113] (unknown [88.146.137.229])
	(using TLSv1 with cipher DHE-RSA-CAMELLIA256-SHA (256/256 bits))
	(No client certificate requested) (Authenticated sender: starous)
	by smtp.volny.cz (Postfix) with ESMTPSA id E9AC3260AF4
	for <grub-devel@gnu.org>; Tue, 30 Oct 2012 21:14:30 +0100 (CET)
Subject: Re: [grub-devel] loongson-2f mini-pc (fuloong) elf image generation.
From: =?UTF-8?Q?Ale=C5=A1?= Nesrsta <starous@volny.cz>
To: The development of GNU GRUB <grub-devel@gnu.org>
In-Reply-To: <CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
References: <CALUrRGf91+tjCd99Vo=900=7JStbEaOqmGsF7babf-C_f3=zvg@mail.gmail.com>
	<508D6906.5000100@gmail.com>
	<CALUrRGdndtiR60Sut5yHn20v90UOkeUOgK59vOQPStfCsgTnew@mail.gmail.com>
	<1351547244.2511.11.camel@king.jenpiliny.cz>
	<CALUrRGd9Z8B+xka5-9b5bpLMEf7ymYyUHb13=wqGw681hzbFYA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Date: Tue, 30 Oct 2012 21:14:29 +0100
Message-ID: <1351628069.2535.33.camel@king.jenpiliny.cz>
Mime-Version: 1.0
X-Mailer: Evolution 2.30.3 
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 62.44.29.27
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
X-List-Received-Date: Tue, 30 Oct 2012 20:14:47 -0000

Javier Vasquez p=C3=AD=C5=A1e v Po 29. 10. 2012 v 17:03 -0600:
> > According to USB keyboard: Maybe it sounds funny, but try this, pleas=
e:
> > Unplug and plug again keyboard when GRUB is loaded.
> > Does it help?
> >
> > BR
> > Ales
>=20
>=20
> Thanks, I tried, and it didn't work, :-(
>=20
> BTW, forgot to menion that I also tried adding usb and usb_keyboard as
> GRUB_PRELOAD_MODULES (grub.cfg has the corresponding insmod statements
> at the beginning), and that didn't work.  That's the current setup
> actually...
>=20
> Thanks,
>=20
OK, so it will be some another case.

There will be helpful additional information - does work USB at all?
I.e. when You connect e.g. USB flasdisk, is it working, can You use it
in GRUB?
(Sorry if it is not possible to try such situation, I never seen
loongson (fuloong) mini-pc...)

Another thing - You mentioned You used OHCI GRUB driver. As I see on
http://www.lemote.com/en/products/mini-computer/2010/0310/111.html ,
there is mentioned USB 2.0, i.e. it should be probably EHCI controller
- ?
(OHCI is USB 1.1 controller - but it could be used together with USB 2.0
EHCI as so called companion controller).
Is it possible that Your Mini-PC has USB 2.0 only (i.e. EHCI) controller
(without companion controller)?
Are somewhere available more detailed information about Your loongson-2f
Mini-PC HW?

BR,
Ales


