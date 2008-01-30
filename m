Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKJD6-0006e1-0O
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 15:07:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKJD4-0006dk-5X
	for grub-devel@gnu.org; Wed, 30 Jan 2008 15:07:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKJD2-0006dM-K7
	for grub-devel@gnu.org; Wed, 30 Jan 2008 15:07:01 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKJD2-0006dD-Dd
	for grub-devel@gnu.org; Wed, 30 Jan 2008 15:07:00 -0500
Received: from smtp-vbr6.xs4all.nl ([194.109.24.26])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JKJD2-0006I5-29
	for grub-devel@gnu.org; Wed, 30 Jan 2008 15:07:00 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0UK6wcC035105
	for <grub-devel@gnu.org>; Wed, 30 Jan 2008 21:06:58 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87prvmm4i2.fsf@xs4all.nl> <87y7a7i4bx.fsf@xs4all.nl>
	<20080130184423.GB32727@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 30 Jan 2008 21:08:34 +0100
In-Reply-To: <20080130184423.GB32727@thorin> (Robert Millan's message of "Wed, 
	30 Jan 2008 19:44:23 +0100")
Message-ID: <87prvjhy9p.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: PCI support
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
X-List-Received-Date: Wed, 30 Jan 2008 20:07:02 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Wed, Jan 30, 2008 at 06:57:38PM +0100, Marco Gerards wrote:
>> Marco Gerards <mgerards@xs4all.nl> writes:
>> 
>> > 2009-01-28  Marco Gerards  <marco@gnu.org>
>> >
>> > 	* bus/pci.c: New file.
>> >
>> > 	* include/grub/pci.h: Likewise.
>> >
>> > 	* include/grub/i386/pc/pci.h: Likewise.
>> >
>> > 	* commands/lspci.c: Likewise.
>> >
>> > 	* conf/i386-pc.rmk (pkglib_MODULES): Add `pci.mod' and
>> > 	`lspci.mod'.
>> > 	(pci_mod_SOURCES): New variable.
>> > 	(pci_mod_CFLAGS): Likewise.
>> > 	(pci_mod_LDFLAGS): Likewise.
>> > 	(lspci_mod_SOURCES): Likewise.
>> > 	(lspci_mod_CFLAGS): Likewise.
>> > 	(lspci_mod_LDFLAGS): Likewise.	
>> 
>> No objections?  Did everyone have a (quick) look at the interfaces?
>
> You put grub_pci_read() in an arch-specific file;  is that function really
> arch-specific, or only its IO addresses are?

IO addresses are Intel only, AFAIK.  Almost all architectures have
mmapped IO.  It's really arch specific.

--
Marco



