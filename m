Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KU0VR-0002Iw-0k
	for mharc-grub-devel@gnu.org; Fri, 15 Aug 2008 10:42:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KU0VO-0002GV-S9
	for grub-devel@gnu.org; Fri, 15 Aug 2008 10:42:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KU0VN-0002FR-2K
	for grub-devel@gnu.org; Fri, 15 Aug 2008 10:42:18 -0400
Received: from [199.232.76.173] (port=50458 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KU0VM-0002FO-Vr
	for grub-devel@gnu.org; Fri, 15 Aug 2008 10:42:17 -0400
Received: from smtp-vbr6.xs4all.nl ([194.109.24.26]:3788)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KU0VM-0003J5-Bh
	for grub-devel@gnu.org; Fri, 15 Aug 2008 10:42:16 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr6.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7FEgANV010465
	for <grub-devel@gnu.org>; Fri, 15 Aug 2008 16:42:11 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218732044.8610.2.camel@fz.local>
	<1218810370.4406.20.camel@fz.local>
Mail-Copies-To: mgerards@xs4all.nl
Date: Fri, 15 Aug 2008 16:46:03 +0200
In-Reply-To: <1218810370.4406.20.camel@fz.local> (Felix Zielcke's message of
	"Fri, 15 Aug 2008 16:26:10 +0200")
Message-ID: <87myjemj4k.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [Fwd: Re: Bug#495049: grub-pc: does not boot because module
	"normal" is not loaded]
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
X-List-Received-Date: Fri, 15 Aug 2008 14:42:19 -0000

Felix Zielcke <fzielcke@z-51.de> writes:

> Am Donnerstag, den 14.08.2008, 18:40 +0200 schrieb Felix Zielcke:
>> Hello,
>> 
>> anyone has an idea why grub itself fails to switch from rescue to normal
>> mode, but just `insmod normal; normal' does work?
>> 
>> For me this doestn't make any sense at all.
>> 
>> If you want to see the initial report:
>> http://bugs.debian.org/495049
>
> Now finally he said that GRUB fails to rescue mode with "unknown device
> fd0"
> At least I didn't need to ask for this.
> Maybe Robert has an idea about this and he sees the Debian bugreport
> anyway.
> With cross installing and so this fd0 problem was already topic on here
> and I even had it myself.
> But I haven't an idea about this anymore.
> I thought that this shouldn't happen anymore?
> And he reported against newest lenny version where this changes were
> included by Robert and me.

Perhaps he simply clicked on "newest version" without bothering to
make sure?  I can image such things just happen...

--
Marco



