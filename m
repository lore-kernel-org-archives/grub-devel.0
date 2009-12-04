Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGNEW-0007KX-H1
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 20:45:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGNEV-0007Iw-0Z
	for grub-devel@gnu.org; Thu, 03 Dec 2009 20:45:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGNEQ-0007BO-Jt
	for grub-devel@gnu.org; Thu, 03 Dec 2009 20:45:18 -0500
Received: from [199.232.76.173] (port=49635 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGNEQ-0007BL-8t
	for grub-devel@gnu.org; Thu, 03 Dec 2009 20:45:14 -0500
Received: from mta5.srv.hcvlny.cv.net ([167.206.4.200]:37775)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NGNEQ-0002EH-Ak
	for grub-devel@gnu.org; Thu, 03 Dec 2009 20:45:14 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta5.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU3007WRU77DGC0@mta5.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 03 Dec 2009 20:45:13 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NGNEJ-0006PC-Bh	for grub-devel@gnu.org;
	Thu, 03 Dec 2009 20:45:07 -0500
Date: Thu, 03 Dec 2009 20:45:07 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B184135.2090402@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091204014507.GA2966@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: QUOTED-PRINTABLE
Content-disposition: inline
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com> <20091203180151.GH23641@turki.gavron.org>
	<4B181E7F.7030809@gmail.com> <20091203222523.GA2969@turki.gavron.org>
	<4B184135.2090402@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: USB device not seen by grub
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 04 Dec 2009 01:45:19 -0000

On Thu, Dec 03, 2009 at 05:52:37PM EST, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
> Chris Jones wrote:

[..]

> > Barring typos or omissions, the trace reveals that the perceived
> > 'hang' after issuing 'insmod uhci' is in fact grub looping over t=
he
> > following code:

> > /build/buildd/grub2-1.97~beta4/kern/disk.c:389 Reading hd0,11
> >

> This is just module loading. I guess your terminal is slow which ca=
uses
> an enormous slowback when loading module. You can using

> debug=3Dusb,uhci,ohci instead of debug=3Dall

I did as you requested with the following results:

---------------------------------------------------------------------=
---
$ debug=3Dusb,uhci,ohci
$ insmod uhci

[..]

/build/buildd/grub2-1.97~beta4/kern/disk.c:543 transaction failed
/build/buildd/grub2-1.97~beta4/kern/disk.c:403 transaction endp=3D0, =
type=3D0, addr=3D0,toggle=3D0, size=3D8, data=3D0x7fc6c, td=3D0x1792b=
040
/build/buildd/grub2-1.97~beta4/kern/disk.c:403 transaction endp=3D0, =
type=3D0, addr=3D0,toggle=3D1, size=3D0, data=3D0x0, td=3D0x1792b020
/build/buildd/grub2-1.97~beta4/kern/disk.c:476 setup transaction 0
/build/buildd/grub2-1.97~beta4/kern/disk.c:482 iniate transation
/build/buildd/grub2-1.97~beta4/kern/disk.c:493 >t status=3D0xf000ff53=
 data=3D0xf00ff50 td=3D0x0
/build/buildd/grub2-1.97~beta4/kern/disk.c:539 transaction complete
/build/buildd/grub2-1.97~beta4/kern/disk.c:543 transaction failed
/build/buildd/grub2-1.97~beta4/kern/disk.c:631 detect=3D0x80 port=
=3D1
/build/buildd/grub2-1.97~beta4/kern/disk.c:633 registered

$ insmod usbms

[..]

/build/buildd/grub2-1.97~beta4/kern/disk.c:403 transaction endp=3D0, =
type=3D2, addr=3D1,toggle=3D8, size=3D8, data=3D0x7fcec, td=3D0x1792b=
000
/build/buildd/grub2-1.97~beta4/kern/disk.c:403 transaction endp=3D0, =
type=3D0, addr=3D1,toggle=3D1, size=3D0, data=3D0x0, td=3D0x1792b040
/build/buildd/grub2-1.97~beta4/kern/disk.c:476 setup transaction 0
/build/buildd/grub2-1.97~beta4/kern/disk.c:482 iniate transation
/build/buildd/grub2-1.97~beta4/kern/disk.c:493 >t status=3D0xf000ff53=
 data=3D0xf00ff50 td=3D0x0
/build/buildd/grub2-1.97~beta4/kern/disk.c:539 transaction complete
/build/buildd/grub2-1.97~beta4/kern/disk.c:543 transaction failed

$ ls -l

[endless messages]

I rebooted and issued the same commands, resetting debug=3D after the
insmod's:

---------------------------------------------------------------------=
---
$ debug=3Dusb,uhci,ohci
$ insmod uhci

[..]

/build/buildd/grub2-1.97~beta4/kern/disk.c:633 registered

$ insmod usbms

[..]

/build/buildd/grub2-1.97~beta4/kern/disk.c:539 transaction complete
/build/buildd/grub2-1.97~beta4/kern/disk.c:543 transaction failed

$ debug=3D

$ ls -l

Device usb0:
---------------------------------------------------------------------=
---

Nothing further happened that I could see - gave up after about 10
minutes.=20

But, I did notice something rather promising: on both occasions the
orange light on the USB stick came on just after the insmod usbms, I
believe.

Thanks,

CJ




