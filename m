Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGkMW-0005Cn-0g
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 21:27:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGkMU-0005Ak-Ft
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:27:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGkMP-00052y-ML
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:27:06 -0500
Received: from [199.232.76.173] (port=52824 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGkMP-00052r-JA
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:27:01 -0500
Received: from mta2.srv.hcvlny.cv.net ([167.206.4.197]:50967)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NGkMP-0004nJ-Ij
	for grub-devel@gnu.org; Fri, 04 Dec 2009 21:27:01 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta2.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU500700QSX6S80@mta2.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Fri, 04 Dec 2009 21:26:57 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NGkML-0001PJ-2n	for grub-devel@gnu.org;
	Fri, 04 Dec 2009 21:26:57 -0500
Date: Fri, 04 Dec 2009 21:26:57 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B184135.2090402@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091205022656.GC2958@turki.gavron.org>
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
Subject: [solved] Re: USB device not seen by grub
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
X-List-Received-Date: Sat, 05 Dec 2009 02:27:06 -0000

On Thu, Dec 03, 2009 at 05:52:37PM EST, Vladimir '=CF=86-coder/phcoder' Ser=
binenko wrote:

[..]

> This is just module loading. I guess your terminal is slow which causes
> an enormous slowback when loading module. You can using

> debug=3Dusb,uhci,ohci
> instead of
> debug=3Dall

I was able to boot the partition I had copied over to the USB stick after
this:

grub:> debug=3Duhci,ohci,usbms
grub:> insmod uhci
grub:> insmod usbms
grub:> debug=3D

Why do I have to enable tracing to make it work?

Also, is there any way I can run the grub command line on a system
that's already booted, so I can explore its possibities in a context
where I have internet access, browse documentation, etc..?

Thanks,

CJ




