Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DkhTm-0003fg-4M
	for mharc-grub-devel@gnu.org; Tue, 21 Jun 2005 08:03:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DkhTh-0003e1-Pa
	for grub-devel@gnu.org; Tue, 21 Jun 2005 08:03:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DkhTe-0003cn-Dq
	for grub-devel@gnu.org; Tue, 21 Jun 2005 08:03:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DkhTY-0003cI-Rd
	for grub-devel@gnu.org; Tue, 21 Jun 2005 08:03:33 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DkhGF-0001vp-7g
	for grub-devel@gnu.org; Tue, 21 Jun 2005 07:49:47 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id F2CB5877D
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 13:46:50 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 06078-08 for <grub-devel@gnu.org>;
	Tue, 21 Jun 2005 12:50:17 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id D9ADB839B
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 13:46:48 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 96994C047
	for <grub-devel@gnu.org>; Tue, 21 Jun 2005 13:46:48 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87ll63l07p.fsf@yahoo.it> <87sm0aa3gb.fsf@student.han.nl>
	<87ekbutpky.fsf@yahoo.it>
	<74ba2e742aeadc2b294e38a43883ea72@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 21 Jun 2005 13:46:59 +0200
In-Reply-To: <74ba2e742aeadc2b294e38a43883ea72@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 20 Jun 2005 21:58:55 -0500")
Message-ID: <87d5qgexu4.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: PPC multiboot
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
X-List-Received-Date: Tue, 21 Jun 2005 12:03:43 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On May 26, 2005, at 2:26 AM, Maurizio Boriani wrote:
>>
>>>> Also what about multiboot specification support in grub2?  Is
>>>> available (on ppc and ia32)? If not why ? :)
>>
>>     Marco> Not yet on the PPC.  This is something I'd like to work on
>>     Marco> during my summer holidays.
>>
>> ok :)
>
> Has anybody looked at multiboot for PPC yet? I think I'm getting close
> to needing it for work, so if not I may just temporarily hack
> something, using the existing x86-centric data structures.

Not yet.

--
Marco



