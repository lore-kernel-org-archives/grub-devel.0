Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FaEsi-00023Y-QN
	for mharc-grub-devel@gnu.org; Sun, 30 Apr 2006 12:34:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FaEsh-00023O-NX
	for grub-devel@gnu.org; Sun, 30 Apr 2006 12:34:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FaEsf-000234-Ju
	for grub-devel@gnu.org; Sun, 30 Apr 2006 12:34:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FaEsf-000231-Ek
	for grub-devel@gnu.org; Sun, 30 Apr 2006 12:34:45 -0400
Received: from [194.109.24.28] (helo=smtp-vbr8.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FaEwH-0004uj-Tj
	for grub-devel@gnu.org; Sun, 30 Apr 2006 12:38:30 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr8.xs4all.nl (8.13.6/8.13.6) with ESMTP id k3UGYhNx049100
	for <grub-devel@gnu.org>; Sun, 30 Apr 2006 18:34:44 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200604301518.29064.okuji@enbug.org> <87slnvgj2p.fsf@xs4all.nl>
	<200604301831.51545.okuji@enbug.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sun, 30 Apr 2006 18:36:35 +0200
In-Reply-To: <200604301831.51545.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 30 Apr 2006 18:31:50 +0200")
Message-ID: <87odyjggvg.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: blklist.c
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
X-List-Received-Date: Sun, 30 Apr 2006 16:34:48 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 30 April 2006 17:49, Marco Gerards wrote:
>> "Yoshinori K. Okuji" <okuji@enbug.org> writes:
>> > Here is a simple utility to display a block list based on the knowledge
>> > of Linux's but not of GRUB's. I wrote this to aid the debugging of a
>> > filesystem. The output format is similar to GRUB's block list, but not
>> > completely identical (because GRUB always treats sectors instead of
>> > filesystem blocks). If you think this is useful, I can put this code into
>> > GRUB.
>>
>> Perhaps we can turn it into a test program for automated testing?
>
> I'd appreciate if you can do it. It would be significantly useful to have 
> regression tests, in particular for filesystems.

I completely agree.  Perhaps I even created a task for this already?
But I can not make any promise for the short term.  My todo list is
huge already.

--
Marco



