Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ItjS3-0004nZ-Mq
	for mharc-grub-devel@gnu.org; Sun, 18 Nov 2007 07:40:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ItjS1-0004nJ-Ss
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:40:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ItjS0-0004mt-E0
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:40:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ItjS0-0004mq-A0
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:40:36 -0500
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1ItjRz-0004zw-60
	for grub-devel@gnu.org; Sun, 18 Nov 2007 07:40:36 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id lAICeXuS044861
	for <grub-devel@gnu.org>; Sun, 18 Nov 2007 13:40:34 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20071110213136.GA18400@thorin> <87sl33rdoz.fsf@xs4all.nl>
	<20071118115656.GB18369@thorin> <47402C4B.20907@nic.fi>
	<20071118122435.GA19370@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 18 Nov 2007 13:41:29 +0100
In-Reply-To: <20071118122435.GA19370@thorin> (Robert Millan's message of "Sun, 
	18 Nov 2007 13:24:35 +0100")
Message-ID: <87ir3zpvye.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: serial port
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
X-List-Received-Date: Sun, 18 Nov 2007 12:40:38 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Sun, Nov 18, 2007 at 02:12:59PM +0200, Vesa J=E4=E4skel=E4inen wrote:
>> Robert Millan wrote:
>> > On Sun, Nov 18, 2007 at 12:33:00PM +0100, Marco Gerards wrote:
>> >> Robert Millan <rmh@aybabtu.com> writes:
>> >> Perhaps because the serial command sets it up?  Although I agree it
>> >> seems a bit weird that it works this way.  Perhaps it should be
>> >> enabled with the same defaults from the beginning?
>> >>
>> >> One problem of initializing it is that hardware will be accessed,
>> >> while it might not be desirable.
>> >=20
>> > Maybe we could move this to grub_term.init ?  This way hardware is not
>> > accessed untill user requests a switch.
>>=20
>> This is the same way it works with gfxterm. You define video mode
>> beforehand of the switch.
>>=20
>> But there is actually a one architectual issue here... How are we going
>> to support graphical terminal and serial terminal at the same time? eg.
>> allow user to enable multiple terminals...
>
> For input or output?

Both?  IT would be a nice feature to have.

--
Marco



