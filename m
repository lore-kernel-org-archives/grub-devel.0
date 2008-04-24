Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JozgU-0003EZ-Mx
	for mharc-grub-devel@gnu.org; Thu, 24 Apr 2008 07:32:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JozgT-0003E8-Ls
	for grub-devel@gnu.org; Thu, 24 Apr 2008 07:32:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JozgS-0003Cd-0F
	for grub-devel@gnu.org; Thu, 24 Apr 2008 07:32:13 -0400
Received: from [199.232.76.173] (port=55609 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JozgR-0003CS-QO
	for grub-devel@gnu.org; Thu, 24 Apr 2008 07:32:11 -0400
Received: from smtp-vbr11.xs4all.nl ([194.109.24.31])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JozgR-0000ms-LF
	for grub-devel@gnu.org; Thu, 24 Apr 2008 07:32:11 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.8/8.13.8) with ESMTP id m3OBW5dK079032
	for <grub-devel@gnu.org>; Thu, 24 Apr 2008 13:32:07 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080422184219.44620@gmx.net> <87y774hk9w.fsf@xs4all.nl>
	<20080424080018.GE28907@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Apr 2008 13:32:07 +0200
In-Reply-To: <20080424080018.GE28907@thorin> (Robert Millan's message of "Thu, 
	24 Apr 2008 10:00:18 +0200")
Message-ID: <871w4vv688.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: First keystroke works, more do not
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
X-List-Received-Date: Thu, 24 Apr 2008 11:32:14 -0000

Robert Millan <rmh@aybabtu.com> writes:

> On Wed, Apr 23, 2008 at 01:40:11PM +0200, Marco Gerards wrote:
>> 
>> This is a known problem when working with the Mac.  Actually, GRUB
>> Legacy has the same problem.  Here a hack is used by some
>> distributions to work around this problem.  So I assume a firmware
>> update might fix this.
>> 
>> I am not sure if I want this hack in GRUB 2, as it involved busy
>> waiting...
>
> Why not just use grub_cpu_idle() then?

Feel free to write some code, test it and send in a patch ;-)

--
Marco



