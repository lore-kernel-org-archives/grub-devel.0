Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EVUof-0007ic-9u
	for mharc-grub-devel@gnu.org; Fri, 28 Oct 2005 10:02:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EVUoD-0007XS-0t
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:02:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EVUnX-0007IC-CC
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:01:43 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EVUnV-0007HL-Fn
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:01:34 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EVUnV-0000IS-3z
	for grub-devel@gnu.org; Fri, 28 Oct 2005 10:01:33 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 98292873B
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 16:01:31 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 11172-09 for <grub-devel@gnu.org>;
	Fri, 28 Oct 2005 16:01:30 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 98C2A871F
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 16:01:30 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 5DDEAC046
	for <grub-devel@gnu.org>; Fri, 28 Oct 2005 16:01:30 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <a6265da20510271145y222e7860w19799b005febe8a7@mail.gmail.com>
	<0f6e9294450ea9abccfb7534ed47b94a@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 28 Oct 2005 16:01:30 +0200
In-Reply-To: <0f6e9294450ea9abccfb7534ed47b94a@penguinppc.org> (Hollis
	Blanchard's message of "Thu, 27 Oct 2005 21:51:36 -0500")
Message-ID: <877jbxlozp.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: GRUB 1.91 on PowerPC ( FC4 ) does not find its conf file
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
X-List-Received-Date: Fri, 28 Oct 2005 14:02:42 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> On Oct 27, 2005, at 1:45 PM, Dennis Clarke wrote:
>>
>> ok printenv boot-device
>> boot-device           hd:0               (eth)
>>
>> I then boot GRUB like so :
>>
>> boot hd:1 /grub/grubof.modules
>
> This may be the problem. Is that how you normally boot? What about
> "boot hd:1,/grub/grubof.modules" -- does that work?

IIRC this is a bug in the pegasos firmware; it adds boot-device in
front of this argument.

--
Marco



