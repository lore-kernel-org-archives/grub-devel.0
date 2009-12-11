Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NItdC-0008DW-7f
	for mharc-grub-devel@gnu.org; Thu, 10 Dec 2009 19:45:14 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NItd9-0008B2-UD
	for grub-devel@gnu.org; Thu, 10 Dec 2009 19:45:11 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NItd5-00084y-CM
	for grub-devel@gnu.org; Thu, 10 Dec 2009 19:45:11 -0500
Received: from [199.232.76.173] (port=37257 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NItd5-00084q-3H
	for grub-devel@gnu.org; Thu, 10 Dec 2009 19:45:07 -0500
Received: from mta3.srv.hcvlny.cv.net ([167.206.4.198]:36713)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NItd5-0007UU-16
	for grub-devel@gnu.org; Thu, 10 Dec 2009 19:45:07 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta3.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KUG00B7HQ35Z2S0@mta3.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 10 Dec 2009 19:45:05 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NItd2-0002IJ-Vd	for grub-devel@gnu.org;
	Thu, 10 Dec 2009 19:45:04 -0500
Date: Thu, 10 Dec 2009 19:45:04 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B1A24FD.9080802@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091211004504.GG10635@turki.gavron.org>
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
X-List-Received-Date: Fri, 11 Dec 2009 00:45:12 -0000

On Sat, Dec 05, 2009 at 04:16:45AM EST, Vladimir '=CF=86-coder/phcoder' Ser=
binenko wrote:
> Chris Jones wrote:

[..]

> > Why do I have to enable tracing to make it work?
> >
> Because a dprintf acted as a forgotten millisleep. This patch should
> fix it. On my machine I still have issues because uhci.c has problems
> with second port

Excellent.

> > Also, is there any way I can run the grub command line on a system
> > that's already booted, so I can explore its possibities in a context
> > where I have internet access, browse documentation, etc..?
> >  =20
> I'm working on it but the current problem is that I haven't found a
> syscall in linux to get physical address of a page. Does anyone has a
> suggestion?

That would be great. The worst time to experiment and learn new tricks
is when you're in a fix and your system won't boot. Be prepared!

Thanks again for your help.

CJ


