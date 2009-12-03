Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGG08-0000yh-DO
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 13:02:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGG06-0000xB-LU
	for grub-devel@gnu.org; Thu, 03 Dec 2009 13:01:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGG01-0000rV-Pk
	for grub-devel@gnu.org; Thu, 03 Dec 2009 13:01:58 -0500
Received: from [199.232.76.173] (port=45432 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGG01-0000rK-Jo
	for grub-devel@gnu.org; Thu, 03 Dec 2009 13:01:53 -0500
Received: from mta1.srv.hcvlny.cv.net ([167.206.4.196]:62161)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NGG01-0000t5-6V
	for grub-devel@gnu.org; Thu, 03 Dec 2009 13:01:53 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta1.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU30094K8R4V3G0@mta1.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 03 Dec 2009 13:01:52 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NGG00-0000E2-3X	for grub-devel@gnu.org;
	Thu, 03 Dec 2009 13:01:52 -0500
Date: Thu, 03 Dec 2009 13:01:52 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B17D641.4070000@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091203180151.GH23641@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: quoted-printable
Content-disposition: inline
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com>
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
X-List-Received-Date: Thu, 03 Dec 2009 18:01:58 -0000

On Thu, Dec 03, 2009 at 10:16:17AM EST, Vladimir '=CF=86-coder/phcoder' Ser=
binenko wrote:
> Chris Jones wrote:

> > I am trying to have grub boot off a partition on a USB stick.
> >
> >  =20
> You can't chainload to disk invisible by BIOS. But you can load
> supported OSes from it.
> > I issued the following command from the grub command line:
> >
> > % insmod uhci
> >
> > grub was hung and I had to do a hard reset.
> >  =20
> Can you issue:
> debug=3Dall
> insmod uhci
> insmod usbms
> debug=3Dall
> ls -l
> debug=3D
> ls -l
> And to post the result?

Certainly.

Any way I could redirect the output to something like a file, both in
the interest of efficiency and accuracy?

CJ


