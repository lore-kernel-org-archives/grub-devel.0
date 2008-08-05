Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQKOe-0004v0-A6
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 07:08:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQKOa-0004sA-IS
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:08:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQKOW-0004pc-QK
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:08:04 -0400
Received: from [199.232.76.173] (port=59619 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQKOW-0004pN-Ee
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:08:00 -0400
Received: from lethe.ofobscurity.com ([64.85.165.57]:59942)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <Chris.Knadle@coredump.us>)
	id 1KQKOV-0006MX-MW
	for grub-devel@gnu.org; Tue, 05 Aug 2008 07:08:00 -0400
Received: from user-160u3tu.cable.mindspring.com ([76.15.15.190]
	helo=anan7.local) by lethe.ofobscurity.com with esmtpsa
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <Chris.Knadle@coredump.us>)
	id 1KQKOJ-0001l2-HR; Tue, 05 Aug 2008 07:07:47 -0400
From: Chris Knadle <Chris.Knadle@coredump.us>
Organization: CoreDump.us
To: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 5 Aug 2008 07:07:23 -0400
User-Agent: KMail/1.9.9
References: <0DFB020F860A4320BA3DE2814B0CE305@fz>
	<20080726000610.GA29219@thorin> <87hc9zg2qp.fsf@xs4all.nl>
In-Reply-To: <87hc9zg2qp.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200808050707.24405.Chris.Knadle@coredump.us>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Cc: 475718@bugs.debian.org, The development of GRUB 2 <grub-devel@gnu.org>,
	Felix Zielcke <fzielcke@z-51.de>
Subject: Re: Bug#475718: Bug #475718 grub gets confused by hybrid apple/pc
	partmap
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
X-List-Received-Date: Tue, 05 Aug 2008 11:08:05 -0000

On Tuesday 05 August 2008, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> > On Fri, Jul 25, 2008 at 07:36:25PM -0400, Chris Knadle wrote:
> >>    If you ask me, I think this unfortunately looks like a complex
> >> detection problem -- which I think is eventually going to start with a
> >> *successful* detection of the Apple partition (because Apple + PC
> >> partitions can co-exist), followed by somehow *rejecting* that based on
> >> not finding any Apple HFS+ partitions (avoiding scanning partition 0),
> >> re-detecting partmaps (avoiding the failed Apple detection), and then
> >> going from there.  :-/  I've been thinking about that problem.  No
> >> matter how I look at this issue, it's messy.
> >
> > It can't be so complicated;  your layout is properly detected on Linux,
> > isn't it?
> >
> > Maybe we just need to give preference to MSDOS partitions.
> >
> > Btw, adding grub-devel to CC.  Let's try to have discussions in upstream
> > list..
>
> If I only know what you were talking about here... ;-)
>
> --
> Marco

   Who, me or Robert?  ;-)

   If you mean me -- I was confused.  Pavel made the suggestion of fixing the 
Grub2 issues with hybrid Apple/PC partition maps by searching for "the Apple 
magic" of 0x4552.  I've never dealt with Apple partition maps before, and so 
I didn't realize that Apple machines have a special "Apple" partition on the 
first partition of the drive -- so I mistakenly took Pavel's words to mean 
looking for an Apple *filesystem* (meaning searching on partitions > 0), so 
in my mind 0x4552 was for an HFS or HFS+ magic number.  I found some Apple 
documentatino that mentioned it, but if it mentioned that the 0x4552 magic 
was on partition 0, I missed it, so the logical train of thought led me to a 
bunch of erroneous conclusions.

   So yeah, if you don't understand what I wrote, it's because it's nonsense.

   Robert committed a fix for this bug and uploaded a new package, and the bug 
is closed.

   -- Chris

-- 

Chris Knadle
Chris.Knadle@coredump.us


