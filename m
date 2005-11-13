Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbPTP-0006mN-0j
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 16:33:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbPTM-0006lU-Rn
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:33:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbPTJ-0006kZ-Ac
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:33:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbPTI-0006kS-L6
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:33:08 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EbPTI-00088I-0d
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:33:08 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 51FDB845D
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:32:37 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 06794-07 for <grub-devel@gnu.org>;
	Sun, 13 Nov 2005 22:32:36 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 7B35683C9
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:32:36 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 4D03DC047
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:32:36 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200511131915.12348.T.E.Baldwin99@members.leeds.ac.uk>
	<877jbcgsyu.fsf@student.han.nl>
	<200511132124.07486.T.E.Baldwin99@members.leeds.ac.uk>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 13 Nov 2005 22:32:37 +0100
In-Reply-To: <200511132124.07486.T.E.Baldwin99@members.leeds.ac.uk> (Timothy
	Baldwin's message of "Sun, 13 Nov 2005 21:24:07 +0000")
Message-ID: <87veywfd3e.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: symbol.h fix for ARM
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
X-List-Received-Date: Sun, 13 Nov 2005 21:33:13 -0000

Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:

> On Sunday 13 Nov 2005 21:04, Marco Gerards wrote:
>> Timothy Baldwin <tim.lists@majoroak.f2s.com> writes:
>> > In ARM GAS syntax "@" marks the start of comment, which breaks symbol.h.
>> > I choose double quotes as a replacement as they can't be used to start
>> > comments.
>> >
>> > 2005-11-13  Timothy Baldwin  <T.E.Baldwin99@members.leeds.ac.uk>
>> >
>> >         Fix symbol.h for ARM.
>> >
>> >         * include/grub/symbol.h: (FUNCTION): Use double quotes
>> > 	instead of "@" which marks the start of a comment on ARM.
>> > 	(VARIABLE): Likewise.
>>
>> Have you tested if other archs keep working with this patch applied?
>
> Tested both i386 and PowerPC. I don't see why it should break elsewhere as 
> giving double quotes a conflicting meaning would break .string etc. The GAS 
> manual does not mention any system dependences.

Cool.  I'll apply this patch right away.

--
Marco



