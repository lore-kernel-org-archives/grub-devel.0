Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7bCe-0007PU-O2
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 10:56:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7bCc-0007Oo-W6
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:56:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7bCa-0007Nn-US
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:56:10 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7bCa-0007Nj-RA
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:56:08 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7b6W-0001U4-3O
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:49:52 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 9DBF7977C
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:46:38 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 08675-08 for <grub-devel@gnu.org>;
	Wed, 15 Sep 2004 16:46:35 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id AAECFA119
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:46:35 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 6B441C047
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:46:35 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <0DAD4FE3-05EC-11D9-8F77-000A95A0560C@penguinppc.org>
	<87y8jcq2z1.fsf@marco.marco-g.com>
	<200409151150.00889.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 15 Sep 2004 14:46:35 +0000
In-Reply-To: <200409151150.00889.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Wed, 15 Sep 2004 11:50:00 +0200")
Message-ID: <87sm9jh9o4.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] fix grub_ofconsole_cls on Old World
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
X-List-Received-Date: Wed, 15 Sep 2004 14:56:11 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Tuesday 14 September 2004 17:34, Marco Gerards wrote:
>> It would be better to have something like a simple termcap database
>> in GRUB.  It could be very simple, I think.  If it is not easy to
>> implement this using simple termcaps, for example when it is not
>> possible to move the cursor directly and only relatively (I can think
>> of the possibility such terminal exists) we should work with modules.
>
> GRUB Legacy already has terminfo support. So it is not difficult.

Wow.  I did not know this and missed it when I had a look.  I will
have a look at it.

Thanks,
Marco



