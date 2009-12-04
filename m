Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGLym-0000CO-50
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 19:25:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGLyk-0000Br-Ix
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:24:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGLyf-00009H-5D
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:24:57 -0500
Received: from [199.232.76.173] (port=37589 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGLye-00009A-SR
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:24:52 -0500
Received: from mta1.srv.hcvlny.cv.net ([167.206.4.196]:38864)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NGLye-00054V-M6
	for grub-devel@gnu.org; Thu, 03 Dec 2009 19:24:52 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta1.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU300M4CQHEIPB0@mta1.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 03 Dec 2009 19:24:51 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NGLyc-0008Pf-9q	for grub-devel@gnu.org;
	Thu, 03 Dec 2009 19:24:50 -0500
Date: Thu, 03 Dec 2009 19:24:50 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B184135.2090402@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091204002450.GD2969@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: quoted-printable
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
X-List-Received-Date: Fri, 04 Dec 2009 00:24:58 -0000

On Thu, Dec 03, 2009 at 05:52:37PM EST, Vladimir '=CF=86-coder/phcoder' Ser=
binenko wrote:
> Chris Jones wrote:

[..]

> > Barring typos or omissions, the trace reveals that the perceived
> > 'hang' after issuing 'insmod uhci' is in fact grub looping over the
> > following code:

> > /build/buildd/grub2-1.97~beta4/kern/disk.c:389 Reading hd0,11

> This is just module loading. I guess your terminal is slow which causes
> an enormous slowback when loading module.=20

I let it run for the time it takes to make a coffee pot, which I would
say is about five minutes. And it was not like it took any perceptible
length of time ot display one message, could just about see them
scrolling.

OTOH, when editing I did notice that the terminal is indeed very slow. I
don't know what's causing this. I have gfxmode=3D1024x768, seems to slow
things down a bit.

> You can using

> debug=3Dusb,uhci,ohci
> instead of
> debug=3Dall

Let's have a look.

Thanks,

CJ


