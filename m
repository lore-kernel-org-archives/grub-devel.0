Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PhxtI-0003gO-Ap
	for mharc-grub-devel@gnu.org; Wed, 26 Jan 2011 00:26:00 -0500
Received: from [140.186.70.92] (port=59421 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PhxtE-0003ft-K0
	for grub-devel@gnu.org; Wed, 26 Jan 2011 00:25:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PhxtD-0002W0-8B
	for grub-devel@gnu.org; Wed, 26 Jan 2011 00:25:56 -0500
Received: from mta4.srv.hcvlny.cv.net ([167.206.4.199]:55131)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjns1989@gmail.com>) id 1PhxtD-0002Vs-4q
	for grub-devel@gnu.org; Wed, 26 Jan 2011 00:25:55 -0500
Received: from pavo.local (ool-45702956.dyn.optonline.net [69.112.41.86])
	by mta4.srv.hcvlny.cv.net
	(Sun Java System Messaging Server 6.2-8.04 (built Feb 28 2007))
	with ESMTP id <0LFM007AX7365LW0@mta4.srv.hcvlny.cv.net> for
	grub-devel@gnu.org; Wed, 26 Jan 2011 00:25:54 -0500 (EST)
Received: from gavron by pavo.local with local (Exim 4.69)
	(envelope-from <cjns1989@gmail.com>)
	id 1PhxtC-0004E1-6q	for grub-devel@gnu.org;
	Wed, 26 Jan 2011 00:25:54 -0500
Date: Wed, 26 Jan 2011 00:25:54 -0500
From: Chris Jones <cjns1989@gmail.com>
In-reply-to: <AANLkTinkUCUm6gM1Ypc+OwsQGS=2phGNKHYZL4YmTNg1@mail.gmail.com>
To: grub-devel@gnu.org
Mail-followup-to: grub-devel@gnu.org
Message-id: <20110126052554.GB4370@pavo.local>
MIME-version: 1.0
Content-type: text/plain; charset=utf-8
Content-transfer-encoding: QUOTED-PRINTABLE
Content-disposition: inline
References: <20110125021041.GA4161@pavo.local>
	<AANLkTinkUCUm6gM1Ypc+OwsQGS=2phGNKHYZL4YmTNg1@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by eggs.gnu.org: Solaris 10 (beta)
Subject: Re: Documentation bug?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 26 Jan 2011 05:25:58 -0000

On Mon, Jan 24, 2011 at 10:07:24PM EST, richardvoigt@gmail.com wrote:
> >
> >
> > I have just downloaded a tarball of grub-1.99~rc1, and a =E2=80=
=98find=E2=80=99 command
> > on the untarred tree did not return any positives either.
> >
>=20
> What tarball have you downloaded?  Source code, probably.=20

Good question. I followed the links from the http://www.gnu.org site =
and
found a large number of tarballs at <ftp://alpha.gnu.org/gnu/grub>.

I chose the one with the highest verstion right at the bottom of the
page. It didn't matter much, since I was only downloading it to take
a look at the contents of the tarball.. I was not planning to install
it: since I run debian or ubuntu.. I do not normally install anything
off of tarballs.

> stage2_eltorito is machine code that has to be compiled for the
> particular architecture.

Right, but like Bruce said, this file is not part of grub-pc alias
grub2. But come to think of it, I can't recall creating a bootable CD=
 or
DVD on that ubuntu system where I have grub2 setup.=20

I guess I need to take a (much) closer look..=20

Thanks,

cj




