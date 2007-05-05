Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HkK8q-00071p-Tv
	for mharc-grub-devel@gnu.org; Sat, 05 May 2007 09:17:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HkK8p-00071h-4c
	for grub-devel@gnu.org; Sat, 05 May 2007 09:17:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HkK8n-00071E-Hk
	for grub-devel@gnu.org; Sat, 05 May 2007 09:17:38 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HkK8n-00071A-El
	for grub-devel@gnu.org; Sat, 05 May 2007 09:17:37 -0400
Received: from smtp-vbr10.xs4all.nl ([194.109.24.30])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1HkK22-00014e-CP
	for grub-devel@gnu.org; Sat, 05 May 2007 09:10:38 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr10.xs4all.nl (8.13.8/8.13.8) with ESMTP id l45DAYWR030636
	for <grub-devel@gnu.org>; Sat, 5 May 2007 15:10:34 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20070503185011.GA23556@aragorn> <876479ous6.fsf@xs4all.nl>
	<20070504223043.GA2776@aragorn>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sat, 05 May 2007 15:10:39 +0200
In-Reply-To: <20070504223043.GA2776@aragorn> (Robert Millan's message of "Sat, 
	5 May 2007 00:30:43 +0200")
Message-ID: <87odkzo1ps.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: [PATCH] terminal is not set back to console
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
X-List-Received-Date: Sat, 05 May 2007 13:17:39 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Fri, May 04, 2007 at 10:30:33AM +0200, Marco Gerards wrote:
>> Robert Millan <rmh@aybabtu.com> writes:
>> 
>> > When using gfxterm, and booting a kernel in this mode, Linux won't be able to
>> > print anything to the console.  This patch fixes it so that terminal is set
>> > back to normal console during deinitialisation.
>> >
>> > Tested and known to work, although I'm not 1:1 sure if this is the right place
>> > to do it.
>> 
>> Feel free to apply this patch.
>
> Ok, if you insist..
>
> Committed.  I've left the other platforms untouched since I'm not familiar
> about them.  Maybe that needs to be reviewed.

If you want to fix those, please do.  But it is not that important.
The other platforms don't have multiple terminals so can't trigger
this problem.  Yet...

--
Marco



