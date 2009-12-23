Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNLGS-0008RH-5s
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2009 02:04:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNLGP-0008QL-PS
	for grub-devel@gnu.org; Wed, 23 Dec 2009 02:04:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNLGK-0008Mz-F4
	for grub-devel@gnu.org; Wed, 23 Dec 2009 02:04:04 -0500
Received: from [199.232.76.173] (port=55697 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNLGJ-0008MV-W3
	for grub-devel@gnu.org; Wed, 23 Dec 2009 02:04:00 -0500
Received: from mta2.srv.hcvlny.cv.net ([167.206.4.197]:51175)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NNLGJ-0008Ka-F4
	for grub-devel@gnu.org; Wed, 23 Dec 2009 02:03:59 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta2.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KV300E33FMM47X0@mta2.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Wed, 23 Dec 2009 02:03:58 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NNLGH-0007y4-OI	for grub-devel@gnu.org;
	Wed, 23 Dec 2009 02:03:57 -0500
Date: Wed, 23 Dec 2009 02:03:57 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B1A24FD.9080802@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091223070357.GC12357@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: quoted-printable
Content-disposition: inline
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com> <20091203180151.GH23641@turki.gavron.org>
	<4B181E7F.7030809@gmail.com> <20091203222523.GA2969@turki.gavron.org>
	<4B184135.2090402@gmail.com> <20091205022656.GC2958@turki.gavron.org>
	<4B1A24FD.9080802@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Re: [solved] Re: USB device not seen by grub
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
X-List-Received-Date: Wed, 23 Dec 2009 07:04:06 -0000

On Sat, Dec 05, 2009 at 04:16:45AM EST, Vladimir '=CF=86-coder/phcoder' Ser=
binenko wrote:
> Chris Jones wrote:

Hello Vladimir,

[..]

> > Also, is there any way I can run the grub command line on a system
> > that's already booted, so I can explore its possibities in a context
> > where I have internet access, browse documentation, etc..?
> >
> >  =20
> I'm working on it but the current problem is that I haven't found a
> syscall in linux to get physical address of a page. Does anyone has a
> suggestion?

Just curious as to whether anything came of this.

One thing further regarding booting a kernel that lives on a USB stick,
is that where it works fine when grub lives on the HDD, oddly enough, I
have not been able to boot that same kernel from a CD image created via
grub-mkrescue.

What I was trying to do is have some means of booting the USB stick in
the event the target machine has a bootable CD/DVD device and does not
let you boot off of a USB device.

When I leave the debug=3Duhci tracing on, I can see that it is generating
a few screenful of messages at:

  uhci.c:403 ..................

They're all basically the same as previously, giving some details like
flags settings, addresses, completion codes, etc. for what appear to be
USB 'transactions'.

This is followed by exactly three identical sequences of entries at
lines:

  uhci.c:478 ..................
  uhci.c:482=20
  uhci.c:493=20
  uhci.c:539=20
  uhci.c:543

In turn this is followed by a branch back to uhci.c:403 where the same
messages as previously are displayed at the terminal.

I must have let this run for about a half hour and even without tracing,
the boot process never took off.

Again this does not occur when I used the copy of grub that lives on the
hard drive.

The CD images were created with each of the versions of grub that I have
on this machine, 1.96 that comes with debian 'lenny', 1.97 beta3, that
comes with debian 'squeeze' at least when I installed it about two
months ago, and 1.97 beta4 that calme with ubuntu 9.10.

Incidentally, I just checked the exact spelling of grub-mkrescue and
found that there is also a grub-mkimage, so maybe I'm using the wrong
script.

In any event, since I have pretty much abandoned this project of booting
off of a USB stick for the time being, I am not too concerned about this
being fixed or worked around, but I thought I might as well report that
I ran into this problem.

Thank you again for your help.

CJ


