Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dt0P1-0006gA-UR
	for mharc-grub-devel@gnu.org; Thu, 14 Jul 2005 05:53:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dt0Oy-0006ex-6R
	for grub-devel@gnu.org; Thu, 14 Jul 2005 05:53:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dt0Oo-0006ao-QR
	for grub-devel@gnu.org; Thu, 14 Jul 2005 05:53:04 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dt0On-0006XE-BS
	for grub-devel@gnu.org; Thu, 14 Jul 2005 05:52:57 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dt0Pi-0003mj-VJ
	for grub-devel@gnu.org; Thu, 14 Jul 2005 05:53:55 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 6E1908B24
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 11:45:37 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 03136-04 for <grub-devel@gnu.org>;
	Thu, 14 Jul 2005 10:52:13 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id EC84D8B09
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 11:45:34 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id AA499C047
	for <grub-devel@gnu.org>; Thu, 14 Jul 2005 11:45:34 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D41C13.7060409@yahoo.fr> <87wtnu8y71.fsf@student.han.nl>
	<200507141023.10637.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Thu, 14 Jul 2005 11:45:37 +0200
In-Reply-To: <200507141023.10637.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Thu, 14 Jul 2005 10:23:10 +0200")
Message-ID: <87y8897mbi.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [FILE] Tune generation tool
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
X-List-Received-Date: Thu, 14 Jul 2005 09:53:10 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Wednesday 13 July 2005 18:31, Marco Gerards wrote:
>> > Here is the source of a little tool to generate tunes for Grub 2 play
>> > command.
>> > Quick coded, could be more powerful but I'm not sure it's worth the work.
>> >
>> > I'm not sure if it should enter the cvs, too. And if it does, where ?
>>
>> Perhaps `contrib/util/i386/' or so?
>
> Nope. Please use the directory util for any utility. For the module, please 
> create a new directory. I prefer "fun" to "contrib", as that is more 
> explicit.

Right, but what if we want to add contirubted modules that have a
serious use, for example?  Things that are useful but can/will not
added to the rest of GRUB 2.

--
Marco



