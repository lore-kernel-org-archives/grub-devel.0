Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlNTr-0003lt-DS
	for mharc-grub-devel@gnu.org; Mon, 14 Apr 2008 08:08:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlNTo-0003jU-A7
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:08:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlNTm-0003hR-JL
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:08:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlNTm-0003h7-Bj
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:08:10 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JlNTl-0000Ec-TP
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:08:10 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JlNTk-000193-Id
	for grub-devel@gnu.org; Mon, 14 Apr 2008 14:08:09 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JlNTK-0006Rf-QB
	for grub-devel@gnu.org; Mon, 14 Apr 2008 14:07:42 +0200
Date: Mon, 14 Apr 2008 14:07:42 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080414120742.GB24443@thorin>
References: <200804131734.50447.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200804131734.50447.Chris.Knadle@coredump.us>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-probe fails to find PC partition due to Apple disklabel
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
X-List-Received-Date: Mon, 14 Apr 2008 12:08:12 -0000

On Sun, Apr 13, 2008 at 05:34:50PM -0400, Chris Knadle wrote:
> Greetings.
> 
>    I've run into an interesting problem on a PC running Debian Sid (Linux) 
> where grub-probe fails to find partitions on the first hard disk because it 
> finds an Apple disklabel, causing the 'update-grub' program to fail and thus 
> not allow installing a new Linux kernel.  [The drive may at one time been in 
> an Apple or in an external drive enclosure used by both Apple and PC's 
> running Linux.]  The latest grub on Debian Sid now uses grub2 code for the 
> grub-common package, so even though the bug report is for grub 0.97-36, it's 
> using grub2 code.
> 
>       http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=475718
> 
>    As far as I can tell, (and forgive me if my terminology is slightly off), 
> this boils down to the question of how to handle the situation where a disk 
> has multiple disklabels / partition maps from different architectures but 
> only has allocated partitions in one of the partition maps.
> 
>    Is there, or can we think of, a good way of handling this?

Hi Chris,

Initially, all partmaps were arch-specific, so that "pc" arch had msdos
and gpt partmaps, etc.  This avoided the problem;  so maybe what we could do
is probe for "native" partmaps first, and then for all the rest?  I can think
of two ways of doing this:

  - Explicitly probe for native partmaps for each arch (#ifdef MACHINE_BIOS,
    etc), then probe for all.  This is ugly and also inefficient (some partmaps
    are probed twice).
  - Change the partmap order in partmap.lst (can be complicated because of the
    build system), and make the prober follow the order in that file.  But, uhm,
    how would we access the file in the first place, before partmaps are probed?
    How does it work _now_ actually?

another way would be to add sanity checks in the prober, so that a partmap is
never identified as "good" when one of its partitions are out of bounds or so.
But then again:

  - Failing completely for an otherwise perfectly-sane partmap just because one
    partition is out of bounds sounds like a bad idea.
  - It doesn't completely fix the problem anyway.

Comments?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


