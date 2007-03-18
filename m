Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HSzBa-0008RY-7d
	for mharc-grub-devel@gnu.org; Sun, 18 Mar 2007 13:28:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HSzBX-0008O9-QE
	for grub-devel@gnu.org; Sun, 18 Mar 2007 13:28:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HSzBW-0008Nl-0t
	for grub-devel@gnu.org; Sun, 18 Mar 2007 13:28:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HSzBV-0008Ni-TH
	for grub-devel@gnu.org; Sun, 18 Mar 2007 12:28:45 -0500
Received: from pop-siberian.atl.sa.earthlink.net ([207.69.195.71])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hollis@penguinppc.org>) id 1HSzA9-0008JB-4C
	for grub-devel@gnu.org; Sun, 18 Mar 2007 13:27:21 -0400
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=[192.168.0.2])
	by pop-siberian.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1HSzA7-0000j3-00
	for grub-devel@gnu.org; Sun, 18 Mar 2007 13:27:19 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <39011.195.113.21.148.1173959343.squirrel@drak.ucw.cz>
References: <5.2.1.1.2.20070307094407.02701008@znyx.com>
	<1173927344.4611.11.camel@diesel>
	<39011.195.113.21.148.1173959343.squirrel@drak.ucw.cz>
Content-Type: text/plain; charset=utf-8
Date: Sun, 18 Mar 2007 12:27:17 -0500
Message-Id: <1174238837.26780.13.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.8.3 (2.8.3-1.fc6) 
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: Solaris 8 (1)
Subject: Re: Native Endianess
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 18 Mar 2007 17:28:48 -0000

On Thu, 2007-03-15 at 12:49 +0100, Tom=C3=A1=C5=A1 Ebenlendr wrote:
> Dne 15 B=C5=99ezen 2007, 03:55, Hollis Blanchard napsal(a):
> > On Wed, 2007-03-07 at 09:47 -0800, Daniel Weaver wrote:
> >
> >> I would like to propose a definition for "Native Endianess"
> >>
> >>
> >> The data has Native Endianess when a 32-bit read will return the
> >> correct value without byte swap.
> >
> > What on earth does that mean? :) "Correct value" according to who?
> >
> > FYI, some processors (like PowerPC and MIPS) can operate in either
> > little- or big-endian mode.
>=20
> And on true 64 platforms it will be counterintuitive definition.=20

I don't know what you mean by this. What is a "true 64 platform", and
what does that have to do with endianness?

BTW, the context is that Daniel was looking at the multiboot2 draft,
which specifies that some data be in "native endianness". I've objected
that this is too vague.

-Hollis



