Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DFBmA-0007g4-Pw
	for mharc-grub-devel@gnu.org; Sat, 26 Mar 2005 08:56:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DFBm4-0007br-5n
	for grub-devel@gnu.org; Sat, 26 Mar 2005 08:56:24 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DFBlx-0007ZG-HV
	for grub-devel@gnu.org; Sat, 26 Mar 2005 08:56:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DFBlx-0007Ws-C3
	for grub-devel@gnu.org; Sat, 26 Mar 2005 08:56:17 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DFBTl-0000HI-LF
	for grub-devel@gnu.org; Sat, 26 Mar 2005 08:37:29 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 10F0A9155
	for <grub-devel@gnu.org>; Sat, 26 Mar 2005 14:37:28 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 04002-06 for <grub-devel@gnu.org>;
	Sat, 26 Mar 2005 14:37:26 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 0806D922B
	for <grub-devel@gnu.org>; Sat, 26 Mar 2005 14:37:26 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id C6252C045
	for <grub-devel@gnu.org>; Sat, 26 Mar 2005 14:37:25 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1111431300.423f1884b4a97@imp4-q.free.fr>
	<200503222120.43235.okuji@enbug.org> <E1DECyY-00023W-AU@lists.gnu.org>
	<200503232209.51006.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 26 Mar 2005 14:37:28 +0100
In-Reply-To: <200503232209.51006.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 23 Mar 2005 22:09:50 +0100")
Message-ID: <87mzsqr0iv.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Grub2 on Mac OS X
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
X-List-Received-Date: Sat, 26 Mar 2005 13:56:26 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Wednesday 23 March 2005 09:42 pm, Brian Sammon wrote:
>> 2)  Perhaps you should switch from memalign to posix_memalign.  There's
>> better odds of convincing Apple to add posix_memalign to future releases of
>> Darwin than with memalign.  It appears that memalign is glibc-specific. 
>> Does {Free|Net|Open}BSD have memalign?  Is anyone building grub2 on any of
>> the BSDs?
>
> memalign is used only because the utilities do not use GRUB's own memory 
> management but operating system's. I think it would be better to change them 
> to use GRUB's.

I have some code for that which I used to test and debug module
loading.  It can be integrated into GRUB easily.

--
Marco





