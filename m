Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTgpU-00071C-5o
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 13:41:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTgpT-0006zq-3z
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:41:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTgpQ-0006vR-62
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:41:42 -0400
Received: from [199.232.76.173] (port=37985 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTgpQ-0006vC-0V
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:41:40 -0400
Received: from mta-out.inet.fi ([195.156.147.13]:56429 helo=jenni1.inet.fi)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <chaac@nic.fi>) id 1KTgpP-0007yZ-Fv
	for grub-devel@gnu.org; Thu, 14 Aug 2008 13:41:39 -0400
Received: from [127.0.0.1] (88.193.32.97) by jenni1.inet.fi (8.5.014)
	id 488F153400A8C8DD for grub-devel@gnu.org;
	Thu, 14 Aug 2008 20:41:37 +0300
Message-ID: <48A46E57.7080401@nic.fi>
Date: Thu, 14 Aug 2008 20:41:43 +0300
From: =?ISO-8859-1?Q?Vesa_J=E4=E4skel=E4inen?= <chaac@nic.fi>
User-Agent: Thunderbird 2.0.0.16 (Windows/20080708)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218684975.8757.139.camel@localhost> <48A4589D.3040902@nic.fi>
	<bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>
In-Reply-To: <bda1cfca0808140938n67e00fa2p844b21aec918f8aa@mail.gmail.com>
X-Enigmail-Version: 0.95.7
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: Quoted-Printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: Re: [RFC] Platform information services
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
X-List-Received-Date: Thu, 14 Aug 2008 17:41:43 -0000

Javier Mart=EDn wrote:
> 2008/8/14 Vesa J=E4=E4skel=E4inen <chaac@nic.fi>:
>> Javier Mart=EDn wrote:
>>> Hi there everybody,
>>>
>>> I'm opening the RFC because I want to add some kind of infrastructure=
 to
>>> retrieve the address of system/platform structures. I will explain
>>> myself: my use case is in i386-pc and for the drivemap module, in whi=
ch
>>> a function installs a TSR int13h handler. This requires the function =
to
>>> have access to two real mode structures, namely the BIOS Data Area,
>>> which is based at 0040:0000h; and the Interrupt Vector Table, which
>>> conventionally starts at 0 but that could have been placed elsewhere =
by
>>> the use of the LIDT instruction.
>> But it is designed to use linear address space for memory so no need t=
o
>> worry about it. I do not see any reason why there would be paging or
>> non-linear memory mapping in GRUB 2 (i386-pcbios).
> Yes, but this is a "kernel" design decision that is specified nowhere
> to the modules writers. Thus, this could change tomorrow and the
> scheme would break down.

Still I do not that being changed on GRUB 2 (i386-pcbios). And basically
generic module writers do not need to care, and if it is platform
specific module then you can adapt to that platform if needed. Think it
like device driver.

>> Or did I miss something?
>>
>> So basically I do not see need for such services. As this does not eve=
n
>> need to be platform independent.
>>
>> If you need to alter IVT you can modify it on the fly. Though you have
>> to remember where to use only LOW mem addresses in there.
> Not just low mem addresses, I need to compute the real mode far
> pointer (seg:off). Besides, while the BDA always starts at 0040:0000,
> the IVT could have been relocated by either the BIOS or GRUB itself,
> so I need to use SIDT, which is not a privileged instruction itself
> but requires a privileged drop to r-mode to get the IVT address
> instead of the pmode IDT.

Last time I checked seg:off conversion was (seg << 4) | off giving
access to 1 MiB of memory.

BIOS will not relocate this as it is assumed in later stages to be on
that address. And I do not see GRUB doing that as it would need to keep
that table in same place as where BIOS has stored it.

If you still prefer to query it on x86, then there is nothing there to
limit you on doing that. You can always write code to low mem area to
have a real mode call to query any addresses you wish. But I still do
not see any reason why you would write heavy wrapper for that kind of
information especially when those are really platform specific and are
usually not shared between systems. Every platform should use familiar
and convenient method do query that kind of information.



