Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGK7B-00066u-Fl
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 17:25:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGK79-00065O-Je
	for grub-devel@gnu.org; Thu, 03 Dec 2009 17:25:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGK75-00062O-51
	for grub-devel@gnu.org; Thu, 03 Dec 2009 17:25:31 -0500
Received: from [199.232.76.173] (port=38665 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGK74-00062G-OJ
	for grub-devel@gnu.org; Thu, 03 Dec 2009 17:25:26 -0500
Received: from mta5.srv.hcvlny.cv.net ([167.206.4.200]:50312)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NGK74-0002Bo-F4
	for grub-devel@gnu.org; Thu, 03 Dec 2009 17:25:26 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta5.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU300MPGKYCSSK0@mta5.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 03 Dec 2009 17:25:26 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NGK71-0005p0-O5	for grub-devel@gnu.org;
	Thu, 03 Dec 2009 17:25:23 -0500
Date: Thu, 03 Dec 2009 17:25:23 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B181E7F.7030809@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091203222523.GA2969@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: QUOTED-PRINTABLE
Content-disposition: inline
References: <20091202202646.GD23641@turki.gavron.org>
	<4B17D641.4070000@gmail.com> <20091203180151.GH23641@turki.gavron.org>
	<4B181E7F.7030809@gmail.com>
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
X-List-Received-Date: Thu, 03 Dec 2009 22:25:32 -0000

On Thu, Dec 03, 2009 at 03:24:31PM EST, Vladimir '=CF=86-coder/phcode=
r' Serbinenko wrote:
> Chris Jones wrote:
> >> Can you issue:
> >> debug=3Dall
> >> insmod uhci
> >> insmod usbms
> >> debug=3Dall
> >> ls -l
> >> debug=3D
> >> ls -l
> >> And to post the result?

Barring typos or omissions, the trace reveals that the perceived 'han=
g'
after issuing 'insmod uhci' is in fact grub looping over the followin=
g
code:

/build/buildd/grub2-1.97~beta4/kern/disk.c:389 Reading hd0,11

hda,11 correponds to the partition where grub is managed, but also
perhaps more to the point, it happens to be the first bootable entry =
in
my grub.cfg

The version of grub is the one currently in the ubuntu 9.10 repos.

Thanks,

CJ





