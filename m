Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CU6mu-0001aD-7S
	for mharc-grub-devel@gnu.org; Tue, 16 Nov 2004 12:06:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CU6ms-0001Zh-8J
	for grub-devel@gnu.org; Tue, 16 Nov 2004 12:06:38 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CU6mr-0001ZH-22
	for grub-devel@gnu.org; Tue, 16 Nov 2004 12:06:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CU6mq-0001Z6-PK
	for grub-devel@gnu.org; Tue, 16 Nov 2004 12:06:36 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CU6dr-0001xC-8E
	for grub-devel@gnu.org; Tue, 16 Nov 2004 11:57:19 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 7638DA121
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 17:47:55 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 02023-08 for <grub-devel@gnu.org>;
	Tue, 16 Nov 2004 17:47:54 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id E39BEA14F
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 17:47:53 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id A0425C045
	for <grub-devel@gnu.org>; Tue, 16 Nov 2004 17:47:53 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20041116045636.GA3896@miracle> <87k6sm9kon.fsf@marco.marco-g.com>
	<2F450DF8-37E9-11D9-BCDB-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 16 Nov 2004 16:47:59 +0000
In-Reply-To: <2F450DF8-37E9-11D9-BCDB-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 16 Nov 2004 10:04:24 -0600")
Message-ID: <87mzxhzqo0.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] setjmp/longjmp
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
X-List-Received-Date: Tue, 16 Nov 2004 17:06:39 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Yeah, I wasn't even going to include that part of the patch originally
> since it breaks the build. Then I did, and forgot the changelog
> entry. Then I didn't bother to reply to myself, since I knew you'd do
> it for me. ;)

LOL!

Don't worry.  I will have a look at it and check in your patch myself
including the required changes.

Feel free to bother me about this when I forget about it.

Thanks,
Marco



