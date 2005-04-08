Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJsAC-00021C-MB
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 08:00:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJsA0-0001yM-DF
	for grub-devel@gnu.org; Fri, 08 Apr 2005 08:00:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJs9w-0001wb-Kp
	for grub-devel@gnu.org; Fri, 08 Apr 2005 08:00:25 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJs9t-0001te-Pc
	for grub-devel@gnu.org; Fri, 08 Apr 2005 08:00:22 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJsXK-00014M-Sv
	for grub-devel@gnu.org; Fri, 08 Apr 2005 08:24:35 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id B3B2E9869
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 14:20:53 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 17431-02 for <grub-devel@gnu.org>;
	Fri,  8 Apr 2005 14:20:51 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B612A9806
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 14:20:51 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 74478C045
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 14:20:51 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050407214610.GF5211@schottelius.org>
	<a17d9b7003484414a0e52fc2e84f847f@penguinppc.org>
	<20050408100102.GC23464@schottelius.org>
	<87k6ndo9fd.fsf@student.han.nl>
	<20050408120327.GE23464@schottelius.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 08 Apr 2005 14:20:52 +0200
In-Reply-To: <20050408120327.GE23464@schottelius.org>
	(nico-linux-grub@schottelius.org's
	message of "Fri, 8 Apr 2005 14:03:27 +0200")
Message-ID: <87fyy1o3x7.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [BUG+Experiences] grub2 on ppc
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
X-List-Received-Date: Fri, 08 Apr 2005 12:00:30 -0000

Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:

>> This is only the case when using rescue mode, right?  IIRC normal code
>> clears the screen before showing the welcome message.
>
> "I don't know".
>
> All what I did was loaded grubof.modules from hd,3. The system was
> in a 'normal' state before.
>
> What do you mean with rescue mode? No, I didn't enable anything like
> that in grub, nor did grub use a menu (seems to be a wrong formated
> grub.cfg).

Did you add normal.mod using grub-mkimage or was it automatically
loaded?

You can check this easily.  After normal.mod is loaded you will have
both tab completion and a history buffer.

How did you load GRUB?  By going to OF from yaboot and loading GRUB
there?

--
Marco



