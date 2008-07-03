Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KETtO-00070J-VH
	for mharc-grub-devel@gnu.org; Thu, 03 Jul 2008 14:50:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KETtN-00070E-KR
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:50:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KETtL-000702-U5
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:50:52 -0400
Received: from [199.232.76.173] (port=48510 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KETtL-0006zz-NE
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:50:51 -0400
Received: from smtp-vbr2.xs4all.nl ([194.109.24.22]:3391)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KETtL-0000An-0P
	for grub-devel@gnu.org; Thu, 03 Jul 2008 14:50:51 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr2.xs4all.nl (8.13.8/8.13.8) with ESMTP id m63Iokqp092584
	for <grub-devel@gnu.org>; Thu, 3 Jul 2008 20:50:48 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <ca0f59980806241311q5f5448a4i701772b76fab1299@mail.gmail.com>
	<ca0f59980806300306i636b51ffk9906b37a510832f2@mail.gmail.com>
	<87d4lu6cc8.fsf@xs4all.nl>
	<ca0f59980807031142y78218dd6l2cfb14859dabfdb3@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 03 Jul 2008 20:59:08 +0200
In-Reply-To: <ca0f59980807031142y78218dd6l2cfb14859dabfdb3@mail.gmail.com>
	(bean123ch@gmail.com's message of "Fri, 4 Jul 2008 02:42:50 +0800")
Message-ID: <87wsk24ww3.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] Loading windows in macbook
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
X-List-Received-Date: Thu, 03 Jul 2008 18:50:53 -0000

Bean <bean123ch@gmail.com> writes:

> On Fri, Jul 4, 2008 at 2:40 AM, Marco Gerards <mgerards@xs4all.nl> wrote:
>> Hi,
>>
>> Bean <bean123ch@gmail.com> writes:
>>
>>> Oh, actually a20 of macbook can be disabled with fast a20 port 92.
>>> However, the current a20 code do the keyboard controller test before
>>> trying port 92, which cause it to hang. To fix it, I only need to
>>> adjust the order of tests.
>>
>> What is the order you propose?  I wouldn't mind such a fix since the
>> Intel Mac is quite popular, although changing this might break GRUB on
>> other systems...
>
> Hi,
>
> Currently, the order is
>
> bios
> keyboard controller
> fast a20 port
>
> The second test would hang macbook, so I suggest
> bios
> fast a20 port
> keyboard controller
>
> I don't know if it will break other system. The fast a20 port code is
> simple enough, it reads from port 92, modify and write it back, system
> that don't support it shouldn't be affected, unless they use port 92
> for other purpose.

This seems to be a sane order.  I would favor your solution to this
problem.  Please wait a while before you commit this, so Okuji can
comment on this in case he disagrees.

--
Marco




