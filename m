Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KQK07-0004TN-2y
	for mharc-grub-devel@gnu.org; Tue, 05 Aug 2008 06:42:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KQJzy-0004RV-6n
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:42:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KQJzt-0004Qj-B5
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:42:35 -0400
Received: from [199.232.76.173] (port=50165 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KQJzp-0004QT-Qj
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:42:30 -0400
Received: from smtp-vbr11.xs4all.nl ([194.109.24.31]:3317)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KQJzp-00016C-Fv
	for grub-devel@gnu.org; Tue, 05 Aug 2008 06:42:29 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.8/8.13.8) with ESMTP id m75Ag7et065103;
	Tue, 5 Aug 2008 12:42:08 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <0DFB020F860A4320BA3DE2814B0CE305@fz>
	<200807220210.20507.Chris.Knadle@coredump.us>
	<20080725201516.GA17686@thorin>
	<200807251936.25684.Chris.Knadle@coredump.us>
	<20080726000610.GA29219@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 05 Aug 2008 12:44:46 +0200
In-Reply-To: <20080726000610.GA29219@thorin> (Robert Millan's message of "Sat, 
	26 Jul 2008 02:06:10 +0200")
Message-ID: <87hc9zg2qp.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Cc: 475718@bugs.debian.org, Felix Zielcke <fzielcke@z-51.de>,
	Chris Knadle <Chris.Knadle@coredump.us>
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
X-List-Received-Date: Tue, 05 Aug 2008 10:42:41 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Fri, Jul 25, 2008 at 07:36:25PM -0400, Chris Knadle wrote:
>> 
>>    If you ask me, I think this unfortunately looks like a complex detection 
>> problem -- which I think is eventually going to start with a *successful* 
>> detection of the Apple partition (because Apple + PC partitions can 
>> co-exist), followed by somehow *rejecting* that based on not finding any 
>> Apple HFS+ partitions (avoiding scanning partition 0), re-detecting partmaps 
>> (avoiding the failed Apple detection), and then going from there.  :-/  I've 
>> been thinking about that problem.  No matter how I look at this issue, it's 
>> messy.
>
> It can't be so complicated;  your layout is properly detected on Linux, isn't
> it?
>
> Maybe we just need to give preference to MSDOS partitions.
>
> Btw, adding grub-devel to CC.  Let's try to have discussions in upstream list..

If I only know what you were talking about here... ;-)

--
Marco



