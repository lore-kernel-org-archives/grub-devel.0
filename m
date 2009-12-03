Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGIrF-0001lF-Hr
	for mharc-grub-devel@gnu.org; Thu, 03 Dec 2009 16:05:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGIrE-0001kj-1H
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:05:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGIr9-0001jb-Bj
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:04:59 -0500
Received: from [199.232.76.173] (port=37055 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGIr9-0001jY-5C
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:04:55 -0500
Received: from mta4.srv.hcvlny.cv.net ([167.206.4.199]:65372)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjns1989@gmail.com>) id 1NGIr8-0003LS-IO
	for grub-devel@gnu.org; Thu, 03 Dec 2009 16:04:54 -0500
Received: from turki.gavron.org
	(ool-45704694.dyn.optonline.net [69.112.70.148]) by
	mta4.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0KU300DDRH85HYL0@mta4.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Thu, 03 Dec 2009 16:04:54 -0500 (EST)
Received: from gavron by turki.gavron.org with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1NGIr7-0006DM-ND	for grub-devel@gnu.org;
	Thu, 03 Dec 2009 16:04:53 -0500
Date: Thu, 03 Dec 2009 16:04:53 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <4B181E7F.7030809@gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20091203210453.GK23641@turki.gavron.org>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: quoted-printable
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
X-List-Received-Date: Thu, 03 Dec 2009 21:05:00 -0000

On Thu, Dec 03, 2009 at 03:24:31PM EST, Vladimir '=CF=86-coder/phcoder' Ser=
binenko wrote:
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
> >>    =20
> >
> > Certainly.
> >
> > Any way I could redirect the output to something like a file, both in
> > the interest of efficiency and accuracy?
> >  =20
> No. We don't have any file writing support except saving environment
> because although handy for cases like this it's potentially dangerous. I
> guess you prefer to have to use your camera to take a picture of GRUB
> rather than having GRUB damage your FS.

Don't I hate those camera shots of grub that I see online. They don't
pay tribute to the beauty of the  beast. :-)

One feature I've never come to terms with is that a machine's grub
environment has to live somewhere on the HDD. So if you have a
multi-boot box with a bunch of legacy and future systems under
evaluation alongside your 'production' systems, you have to make a
decision where the active grub should live, which is always
inconvenient. Somehows, mine has so far ended up on a sacrificial goat
of a Karmic ubuntu system.

Along the same lines, I was thinking that if you cloned your grub
environment to external media, and used that to boot the box, said media
could have a some safe playing ground, where you could dump logs,
screenshots or whatever.=20

Then boot back into one of you systems, mount the media and process the
data - very vague thoughts, I admit, but maybe there's something to it?

Thank you very much for your comments, let me run the above test and
report the outcome.

CJ


