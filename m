Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GcmcQ-0005ft-Dl
	for mharc-grub-devel@gnu.org; Wed, 25 Oct 2006 13:32:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GcmcO-0005eV-1D
	for grub-devel@gnu.org; Wed, 25 Oct 2006 13:32:44 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GcmcL-0005cX-7s
	for grub-devel@gnu.org; Wed, 25 Oct 2006 13:32:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GcmcL-0005cQ-2Y
	for grub-devel@gnu.org; Wed, 25 Oct 2006 13:32:41 -0400
Received: from [194.109.24.35] (helo=smtp-vbr15.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GcmcK-0006fD-U4
	for grub-devel@gnu.org; Wed, 25 Oct 2006 13:32:41 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id k9PHWbcs050022
	for <grub-devel@gnu.org>; Wed, 25 Oct 2006 19:32:37 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1161796417.26235.28.camel@em2.my.own.domain>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 25 Oct 2006 19:41:41 +0200
In-Reply-To: <1161796417.26235.28.camel@em2.my.own.domain> (Svante Signell's
	message of "Wed, 25 Oct 2006 19:13:37 +0200")
Message-ID: <87pscgwawa.fsf@xs4all.nl>
User-Agent: Gnus/5.110004 (No Gnus v0.4) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: [Fwd: Re: [LinuxBIOS] grub2 as payload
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
X-List-Received-Date: Wed, 25 Oct 2006 17:32:45 -0000

Svante Signell <svante.signell@telia.com> writes:

> Any comments from the Grub development crew?
>
> -------- Forwarded Message --------
>> From: Stefan Reinauer <stepan@coresystems.de>
>> To: Svante Signell <svante.signell@telia.com>, LinuxBIOS mailinglist
>> <linuxbios@linuxbios.org>
>> Subject: Re: [LinuxBIOS] grub2 as payload [was: New wiki index page.]
>> Date: Wed, 25 Oct 2006 10:36:07 +0200
>> 
>> * Svante Signell <svante.signell@telia.com> [061025 09:05]:
>> > On Mon, 2006-10-09 at 23:35 +0200, Carl-Daniel Hailfinger wrote:
>> > > Great!
>> > > 
>> > > Now the only thing we should fix is
>> > > http://www.linuxbios.org/index.php/Payloads
>> > > where the list of possible payloads does not list Linux.
>> > 
>> > Sorry for jumping into this thread: What about grub2 (not grub legacy),
>> > does it qualify as payload for LinuxBIOS?
>> 
>> In theory, yes, but grub2 is not there yet.
>> 
>> Two things are required to do this though:
>> - add an ide driver in grub2. biosdisk is not the way to go.

Right, it should not be that hard to add an IDE driver.  You only have
to focus on IDE driver development, not too much on integrating it
into GRUB.

>> - add support for compiling grub2 as an elf image.

This is possible already.  If the ELF image has specific demands, it
will not be hard to make such changes.

--
Marco



