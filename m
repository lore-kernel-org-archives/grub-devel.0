Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G0401-0006wc-VC
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2006 18:13:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G03zz-0006w4-Px
	for grub-devel@gnu.org; Mon, 10 Jul 2006 18:13:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G03zy-0006vl-5T
	for grub-devel@gnu.org; Mon, 10 Jul 2006 18:13:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G03zy-0006vi-21
	for grub-devel@gnu.org; Mon, 10 Jul 2006 18:13:02 -0400
Received: from [194.109.24.28] (helo=smtp-vbr8.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1G0419-00042i-0t
	for grub-devel@gnu.org; Mon, 10 Jul 2006 18:14:15 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.6/8.13.6) with ESMTP id k6AMCwji018990
	for <grub-devel@gnu.org>; Tue, 11 Jul 2006 00:12:58 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <694BEB694DD961439ABAE82D1322B5FB14F489@EVS2.ms.rose-hulman.edu>
	<20060710204604.GA6431@bouh.residence.ens-lyon.fr>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 11 Jul 2006 00:17:45 +0200
In-Reply-To: <20060710204604.GA6431@bouh.residence.ens-lyon.fr> (Samuel
	Thibault's message of "Mon, 10 Jul 2006 22:46:04 +0200")
Message-ID: <87irm56r5i.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: BIOS boot specifications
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
X-List-Received-Date: Mon, 10 Jul 2006 22:13:04 -0000

Samuel Thibault <samuel.thibault@ens-lyon.org> writes:

> Gurganus, Brant L, le Mon 10 Jul 2006 16:44:43 -0400, a =E9crit :
>> I have been on a quest for quite some time to find documentation that te=
lls what the magic locations are for booting a BIOS-based PC. I know there =
are magic locations on the hard drive that get loaded into memory and while=
 I can find places in the Grub source code where those numbers appear to be=
 used, I have not been able to find any kind of BIOS specification or anyth=
ing that indicates those numbers. Does such a document exist or are current=
 boot loaders just using the same magic numbers that predecessors have used?
>
> In France, there is the so-called "Bible of PC", I don't know the
> english name.

My guess is that you are referring to "PC Intern", at least that is
how it is called in Dutch.  I assume the English title is the same.
Ralph Browns Interrupt list is also a fine reference.

--
Marco



