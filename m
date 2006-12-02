Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GqXLm-0001w4-MK
	for mharc-grub-devel@gnu.org; Sat, 02 Dec 2006 11:04:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GqXLk-0001v9-Mk
	for grub-devel@gnu.org; Sat, 02 Dec 2006 11:04:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GqXLj-0001ub-Kr
	for grub-devel@gnu.org; Sat, 02 Dec 2006 11:04:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GqXLj-0001uN-Gh
	for grub-devel@gnu.org; Sat, 02 Dec 2006 11:04:23 -0500
Received: from [194.109.24.32] (helo=smtp-vbr12.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GqXLi-0006Av-MR
	for grub-devel@gnu.org; Sat, 02 Dec 2006 11:04:23 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id kB2G4JIv023278
	for <grub-devel@gnu.org>; Sat, 2 Dec 2006 17:04:20 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1163545104.12931.49.camel@basalt>
	<87psbphyu3.fsf@night.trouble.net> <1163616145.8873.35.camel@basalt>
	<200611152142.16440.okuji@enbug.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 02 Dec 2006 17:15:03 +0100
In-Reply-To: <200611152142.16440.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 15 Nov 2006 22:42:16 +0200")
Message-ID: <87bqmm2s1k.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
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
X-List-Received-Date: Sat, 02 Dec 2006 16:04:24 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Wednesday 15 November 2006 19:42, Hollis Blanchard wrote:
>> > If the operating system kernel is stupid enough to require as special
>> > video mode the user should be aware of that and setup the bootloader
>> > so that it is in that mode before the kernel is started.
>>
>> The only information in the multiboot header is a) the load addresses
>> for a.out and "other" formats, and b) the VGA info.
>>
>> We could certainly drop the VGA info.
>
> No. The problem is that a kernel cannot initialize VESA in protected mode in 
> some BIOSes. If you need more info, please dig into the archive of bug-grub.

Right, but now the kernel tells the user while video mode to use.  So
either it is hardcoded in the kernel, or the user has to change the
kernel to change video modes.  I think this is weird and this was
never implemented this way.

What I prefer is making it possible for the user to select the video
mode.  In that case the kernel will become a bit more complex, because
it has to deal with more situations, but I do not really see this as a
problem.

--
Marco



