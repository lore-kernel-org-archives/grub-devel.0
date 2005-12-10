Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1El5rJ-0003T1-H8
	for mharc-grub-devel@gnu.org; Sat, 10 Dec 2005 09:37:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1El5ni-00026H-Mr
	for grub-devel@gnu.org; Sat, 10 Dec 2005 09:34:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1El5mP-00017h-RK
	for grub-devel@gnu.org; Sat, 10 Dec 2005 09:32:57 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1El5mC-00010H-AJ
	for grub-devel@gnu.org; Sat, 10 Dec 2005 09:32:45 -0500
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1El5nZ-0000ku-Td
	for grub-devel@gnu.org; Sat, 10 Dec 2005 09:34:06 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr12.xs4all.nl (8.13.3/8.13.3) with ESMTP id jBAEWD2V074404
	for <grub-devel@gnu.org>; Sat, 10 Dec 2005 15:32:14 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E93EC7D9-E7D1-4AE8-A98E-9D8967D20328@speakeasy.net>
	<200512081925.42374.okuji@enbug.org>
	<1134085204.2590.50.camel@localhost.localdomain>
	<200512100118.10596.okuji@enbug.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 10 Dec 2005 15:32:17 +0100
In-Reply-To: <200512100118.10596.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 10 Dec 2005 01:18:10 +0100")
Message-ID: <87hd9hnhu6.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: GRUB2 Build on Mac OS X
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
X-List-Received-Date: Sat, 10 Dec 2005 14:37:53 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Friday 09 December 2005 12:40 am, Peter Jones wrote:
>> Now, the obvious retort to this is that no setuid programs are calling
>> grub, so it's not even one of those cases.  That's not a good answer
>> either.  I've got one I'd really *like* to call grub from, and it is
>> pm-hibernate, through consolehelper, and they both accept some degree of
>> user input from whoever's logged in on the console.
>>
>> I'd really like to make it so that if somebody has 2 kernels installed,
>> boots the non-default one, hibernates their laptop, and unsuspends
>> without paying attention, it doesn't die a horrible death.  The most
>> obvious way to do that is to make pm-hibernate set the next-boot device
>> to the currently running one.
>
> I don't agree. Here what you need to use is grub-setdefault but not grub 
> itself. grub-setdefault is just a shell script, so it does not matter whether 
> we use nested functions or not in the C code.
>
> I don't see any security concern in GRUB. At least I haven't seen any scenario 
> yet. I don't say that it is good that GCC generates code to use a stack for 
> executing code, because it is hard to find a bug when buffer overflow happens 
> due to a programming mistake. But I don't think executable stacks are bad 
> *for security* in GRUB.

It would be nice if someone could give a less theoretical example of
things that could go wrong.  Until then we shouldn't bother with
something that hypothetically can go wrong just because gcc internally
uses an executable stack to implement trampolines.

--
Marco



