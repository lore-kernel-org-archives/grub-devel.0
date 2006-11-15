Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GkTwJ-0001V5-81
	for mharc-grub-devel@gnu.org; Wed, 15 Nov 2006 18:13:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GkTwH-0001Um-NP
	for grub-devel@gnu.org; Wed, 15 Nov 2006 18:13:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GkTwG-0001UM-3l
	for grub-devel@gnu.org; Wed, 15 Nov 2006 18:13:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GkTwF-0001UJ-Tf
	for grub-devel@gnu.org; Wed, 15 Nov 2006 18:13:03 -0500
Received: from [212.27.42.30] (helo=smtp4-g19.free.fr)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GkTwF-0000Zz-Pw
	for grub-devel@gnu.org; Wed, 15 Nov 2006 18:13:03 -0500
Received: from imp8-g19.free.fr (imp8-g19.free.fr [212.27.42.39])
	by smtp4-g19.free.fr (Postfix) with ESMTP id 4898988D4
	for <grub-devel@gnu.org>; Thu, 16 Nov 2006 00:13:03 +0100 (CET)
Received: by imp8-g19.free.fr (Postfix, from userid 33)
	id 5E6FD929B; Thu, 16 Nov 2006 00:41:57 +0100 (CET)
Received: from boi78-1-82-232-198-173.fbx.proxad.net
	(boi78-1-82-232-198-173.fbx.proxad.net [82.232.198.173]) 
	by imp8-g19.free.fr (IMP) with HTTP 
	for <tgingold@127.0.0.1>; Thu, 16 Nov 2006 00:41:57 +0100
Message-ID: <1163634117.455ba5c54cab9@imp8-g19.free.fr>
Date: Thu, 16 Nov 2006 00:41:57 +0100
From: tgingold@free.fr
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1163545104.12931.49.camel@basalt>
	<200611152137.27912.okuji@enbug.org>
In-Reply-To: <200611152137.27912.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
User-Agent: Internet Messaging Program (IMP) 3.2.5
X-Originating-IP: 82.232.198.173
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
X-List-Received-Date: Wed, 15 Nov 2006 23:13:06 -0000

Quoting "Yoshinori K. Okuji" <okuji@enbug.org>:

> On Tuesday 14 November 2006 23:58, Hollis Blanchard wrote:
> > I would like to make the in-kernel multiboot header optional. If it's=
 an
> > ELF file, we can load it, even if it doesn't have the header. We can
> > also pass the address of the multiboot tags to its entry point (it ca=
n't
> > hurt anything).
>
> I prefer to keep a multiboot header, because GRUB may not detect an err=
or
> that
> the offset of a multiboot header is beyond 8192 bytes.
BTW, on ia64 8192 is too small.  Linux and Xen put the ivt (interrupt vec=
tor
table) at the head of the file because it has the largest alignment
requirement (32Kb).  I am not sure there is a big enough hole in the ivt.
And Xen has two ivt (-> 64kB).
However both Linux and Xen use the ELF format.

Tristan.


