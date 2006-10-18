Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GaDB0-00050l-OP
	for mharc-grub-devel@gnu.org; Wed, 18 Oct 2006 11:17:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GaDAy-0004we-GS
	for grub-devel@gnu.org; Wed, 18 Oct 2006 11:17:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GaDAt-0004mj-EI
	for grub-devel@gnu.org; Wed, 18 Oct 2006 11:17:47 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GaDAt-0004mM-9r
	for grub-devel@gnu.org; Wed, 18 Oct 2006 11:17:43 -0400
Received: from [194.109.24.36] (helo=smtp-vbr16.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GaDAt-0007EN-1S
	for grub-devel@gnu.org; Wed, 18 Oct 2006 11:17:43 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr16.xs4all.nl (8.13.8/8.13.8) with ESMTP id k9IFHduH000170
	for <grub-devel@gnu.org>; Wed, 18 Oct 2006 17:17:40 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <56151.193.144.12.226.1161159464.squirrel@correo.ensanjose.net>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 18 Oct 2006 17:26:25 +0200
In-Reply-To: <56151.193.144.12.226.1161159464.squirrel@correo.ensanjose.net>
	(adrian15@raulete.net's message of "Wed, 18 Oct 2006 10:17:44 +0200
	(CEST)")
Message-ID: <87u0211w7y.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: search command and usb boot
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
X-List-Received-Date: Wed, 18 Oct 2006 15:17:49 -0000

Adri=E1n <adrian15@raulete.net> writes:

> How to find files? With search command.

Yes, but you can also search for a label.  I also would like to make
it possible to search for an UUID.

> 1st problem: Search command tyies to find things on: fd0, fd1, cd and
> maybe nd. (In a hipotetical super grub2 disk it will find the grub2.cfg
> (or whatever file that identifies the grub2 boot) on the cd)

Why is this a problem?

> 2nd problem: When booting from an usb the usb disk becomes hd0 that means
> that grub2 will be ready to reinstall itself to the usb.

I think that's something positive and not a problem, right? ;-)

> Posible solutions:
>
> -except switch: The devices passed to this switch are not searched.

That depends on the problems you want to solve.  I prefer to talk
about problems and how to solve them.  Perhaps there are more elegant
fixes, who knows. :-)

> -hdonly switch :
> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
>  Only hd* devices are searched.

[...]

> -usb swith: Equal to hdonly switch but hd0 is not searched.

I will think about all this.  I have something more elegant in mind
that will solve this.  Although I still don't see the problem. ;-)

> I have to think which it is the more indicated for me... but which one of
> the forms do you like the most?

This depends on how something in scripting will be implemented.  I
want to give it more thought before bringing it up.

> Maybe we should address the problem about grub2 files being the same at
> the rescue disk and the installed disk... in another way? Propose your
> solution.

This is only a problem when using search to look for files.  I assume
this is what you are talking about?  Thus you can not determine which
disk search will find?

Adding the capability to use UUIDs can solve most of the problems you
encounter.  The (existing) label feature can also be used.  Perhaps
other techniques can be added as well.

--
Marco



