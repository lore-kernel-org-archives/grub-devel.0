Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHkcg-0005Jz-WB
	for mharc-grub-devel@gnu.org; Wed, 23 Jan 2008 13:46:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHkcf-0005IF-GA
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:46:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHkcc-0005CR-0e
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:46:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHkcb-0005C1-Ji
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:46:49 -0500
Received: from smtp-vbr7.xs4all.nl ([194.109.24.27])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHkcb-0000OB-56
	for grub-devel@gnu.org; Wed, 23 Jan 2008 13:46:49 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr7.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0NIklEA094957
	for <grub-devel@gnu.org>; Wed, 23 Jan 2008 19:46:47 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080123132318.GA29666@thorin> <87sl0oocwk.fsf@xs4all.nl>
	<20080123145349.GA32203@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Wed, 23 Jan 2008 19:48:04 +0100
In-Reply-To: <20080123145349.GA32203@thorin> (Robert Millan's message of "Wed, 
	23 Jan 2008 15:53:49 +0100")
Message-ID: <87r6g8cra3.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] loader cleanup for i386-ieee1275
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
X-List-Received-Date: Wed, 23 Jan 2008 18:46:53 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Wed, Jan 23, 2008 at 03:05:31PM +0100, Marco Gerards wrote:
>> Robert Millan <rmh@aybabtu.com> writes:
>> 
>> > Some cleanup for i386-ieee1275.
>> 
>> Can you please give a bit more information?
>
> The multiboot module on i386-ieee1275 was using variables that only have a
> meaning on i386-pc (and i386-linuxbios):  grub_os_area_addr,
> grub_os_area_size, grub_lower_mem and grub_upper_mem.  A bunch of
> unnecessary cruft from i386-pc port was being included, because at the
> beginning I thought I would base the multiboot loader on i386-pc (like I
> did for i386-linuxbios), but this turned out to be a wrong approach.

I see.

>> > 	* include/grub/i386/ieee1275/loader.h: Include `<grub/types.h>',
>> > 	`<grub/symbol.h>' and `<grub/multiboot.h>'.
>> > 	(grub_multiboot2_real_boot): New function prototype.
>> >
>> > 	* include/grub/i386/pc/memory.h: Include `<grub/machine/machine.h>'.
>> > 	(grub_lower_mem, grub_upper_mem): Disable for IEEE1275.
>> 
>> You can make this conditional in the ChangeLog entry.
>
> What do you mean?

	* include/grub/i386/pc/memory.h: Include `<grub/machine/machine.h>'.
        [!GRUB_IEEE1275] (grub_lower_mem, grub_upper_mem): Disabled.

I didn't check if this is the name of the macro, so please do not
blindly copy this.  But this is the right approach.

--
Marco




