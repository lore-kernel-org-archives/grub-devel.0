Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJPme-00017t-6X
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 03:56:04 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJPmc-00017S-RW
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:56:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJPmb-00016s-6k
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:56:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJPma-00016o-QJ
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:56:00 -0500
Received: from smtp-vbr15.xs4all.nl ([194.109.24.35])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JJPma-00011G-5j
	for grub-devel@gnu.org; Mon, 28 Jan 2008 03:56:00 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr15.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0S8tr4t087492
	for <grub-devel@gnu.org>; Mon, 28 Jan 2008 09:55:59 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980801230831y118c9064hb394f264d49509db@mail.gmail.com>
	<fn8ga3$urg$1@ger.gmane.org> <87myqvzkqk.fsf@xs4all.nl>
	<fna6pi$jlr$1@ger.gmane.org> <20080124143306.GB8248@thorin>
	<20080124145317.GA9385@thorin> <1201193272.334.2.camel@k9.localnet>
	<20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
	<1201382697.541.11.camel@k9.localnet> <20080127085329.GA11381@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 28 Jan 2008 09:57:23 +0100
In-Reply-To: <20080127085329.GA11381@thorin> (Robert Millan's message of "Sun, 
	27 Jan 2008 09:53:29 +0100")
Message-ID: <87bq76xr7w.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken in
	grub2)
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
X-List-Received-Date: Mon, 28 Jan 2008 08:56:03 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Sat, Jan 26, 2008 at 01:24:57PM -0800, walt wrote:
>> 
>> Yes!  I just discovered that I can multiboot the netbsd kernel off
>> of a FAT32 fs or even an NTFS fs, but *not* off of a UFS fs :o/
>> 
>> Apparently "something bad" happens to the kernel in the process of
>> reading or loading it from the UFS fs.  I can read small text files
>> from a UFS fs, however, so I'm thinking maybe this has something to
>> do with the size of the netbsd kernel?
>
> I just committed a check in grub-probe that attempts to read and verify files
> using GRUB filesystems and compares them with output from your system.  E.g.
> if you do:  grub-probe -t fs /full/path/to/file it will compare and verify it
> using fs/ufs.c.
>
> Bean, IIRC you planned add something similar.  Is this feature useful to you?

It's at least useful to me :-)

--
Marco



