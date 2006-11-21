Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GmZ7R-0000Ea-4k
	for mharc-grub-devel@gnu.org; Tue, 21 Nov 2006 12:09:13 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GmZ7P-0000DD-Ve
	for grub-devel@gnu.org; Tue, 21 Nov 2006 12:09:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GmZ7M-000097-Jc
	for grub-devel@gnu.org; Tue, 21 Nov 2006 12:09:11 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GmZ7M-00008j-6q
	for grub-devel@gnu.org; Tue, 21 Nov 2006 12:09:08 -0500
Received: from [212.27.42.29] (helo=smtp3-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GmZ7L-00046g-Q6
	for grub-devel@gnu.org; Tue, 21 Nov 2006 12:09:08 -0500
Received: from imp3-g19.free.fr (imp3-g19.free.fr [212.27.42.3])
	by smtp3-g19.free.fr (Postfix) with ESMTP id 2802C4A2FF
	for <grub-devel@gnu.org>; Tue, 21 Nov 2006 18:09:07 +0100 (CET)
Received: by imp3-g19.free.fr (Postfix, from userid 33)
	id E70B89CFC; Tue, 21 Nov 2006 18:35:52 +0100 (CET)
Received: from APuteaux-151-1-3-44.w82-120.abo.wanadoo.fr
	(APuteaux-151-1-3-44.w82-120.abo.wanadoo.fr [82.120.178.44]) 
	by imp3-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Tue, 21 Nov 2006 18:35:52 +0100
Message-ID: <1164130552.456338f8c9d98@imp3-g19.free.fr>
Date: Tue, 21 Nov 2006 18:35:52 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1163545104.12931.49.camel@basalt>
	<200611152137.27912.okuji@enbug.org>
	<1163634117.455ba5c54cab9@imp8-g19.free.fr>
	<1164125928.29331.24.camel@basalt>
In-Reply-To: <1164125928.29331.24.camel@basalt>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 82.120.178.44
Content-Transfer-Encoding: quoted-printable
Subject: Re: multiboot2: make multiboot header optional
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
X-List-Received-Date: Tue, 21 Nov 2006 17:09:12 -0000

Quoting Hollis Blanchard <hollis@penguinppc.org>:

> On Thu, 2006-11-16 at 00:41 +0100, tgingold@free.fr wrote:
> > Quoting "Yoshinori K. Okuji" <okuji@enbug.org>:
> >
> > > On Tuesday 14 November 2006 23:58, Hollis Blanchard wrote:
> > > > I would like to make the in-kernel multiboot header optional. If =
it's
> an
> > > > ELF file, we can load it, even if it doesn't have the header. We =
can
> > > > also pass the address of the multiboot tags to its entry point (i=
t
> can't
> > > > hurt anything).
> > >
> > > I prefer to keep a multiboot header, because GRUB may not detect an=
 error
> > > that the offset of a multiboot header is beyond 8192 bytes.
> > BTW, on ia64 8192 is too small.  Linux and Xen put the ivt (interrupt
> vector
> > table) at the head of the file because it has the largest alignment
> > requirement (32Kb).  I am not sure there is a big enough hole in the =
ivt.
> > And Xen has two ivt (-> 64kB).
> > However both Linux and Xen use the ELF format.
>
> Do you have a proposal to solve this problem? Are you advocating
> dropping the multiboot header, since we can load ELF files without it?
I am advocating dropping multiboot header on ia64 *only*.  Basically even=
 if
we implement it, nobody will use it.

Tristan.


