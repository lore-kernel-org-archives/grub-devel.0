Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CuXWn-0000VH-Tr
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2005 09:55:18 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CuXWT-0000QE-Ej
	for grub-devel@gnu.org; Fri, 28 Jan 2005 09:54:57 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CuXWM-0000N0-4g
	for grub-devel@gnu.org; Fri, 28 Jan 2005 09:54:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CuXWL-0000Ia-UU
	for grub-devel@gnu.org; Fri, 28 Jan 2005 09:54:49 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CuXBw-0004KQ-0e
	for grub-devel@gnu.org; Fri, 28 Jan 2005 09:33:44 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 5FCDF8F2E
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 15:33:26 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 01666-05 for <grub-devel@gnu.org>;
	Fri, 28 Jan 2005 15:33:24 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6F5C78B27
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 15:33:24 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 267EFC045
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 15:33:24 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzut3f3c.fsf@marco.marco-g.com> <41FA359D.5050507@nic.fi>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 28 Jan 2005 14:33:17 +0000
In-Reply-To: <41FA359D.5050507@nic.fi> (chaac@nic.fi's message of "Fri, 28
	Jan 2005 14:52:45 +0200")
Message-ID: <877jlx39oy.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: New commands (reboot, halt, help)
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
X-List-Received-Date: Fri, 28 Jan 2005 14:55:08 -0000

chaac <chaac@nic.fi> writes:

> Marco Gerards wrote:
>> Hi,
>> Here is a patch to add the commands reboot, halt (i386/pc) and reboot
>> (i386/pc).  The halt and reboot commands for the PPC will follow
>> later.
>> I will commit this patch on Monday, if there are no problems with it.
>
> Just a suggestion, halt is quite unixish way for saying shutdown. So
> would shutdown command be more intuitive to non unix users?

Perhaps.  On GRUB Legacy the command was halt so I just used that.  It
doesn't really matter to me what will be used.  Shutdown sounds to me
like a lot needs to be done before the system will stop.  And halt is
what people are used to.

--
Marco



