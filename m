Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CuvTR-0005O2-F3
	for mharc-grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CuvTJ-0005Jy-Vs
	for grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CuvT9-0005GE-G0
	for grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CuvT8-0005BF-Dx
	for grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:06 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cuupy-0003rR-Vj
	for grub-devel@gnu.org; Sat, 29 Jan 2005 10:48:39 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 210C99101
	for <grub-devel@gnu.org>; Sat, 29 Jan 2005 16:43:31 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 26441-04; Sat, 29 Jan 2005 16:43:29 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 3C9E19194; Sat, 29 Jan 2005 16:43:29 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id E8E8AC045; Sat, 29 Jan 2005 16:43:28 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzut3f3c.fsf@marco.marco-g.com>
	<200501290223.09666.okuji@enbug.org>
	<87ekg4s823.fsf@marco.marco-g.com>
	<200501291530.37761.okuji@enbug.org>
	<87acqss22c.fsf@marco.marco-g.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 29 Jan 2005 15:43:23 +0000
In-Reply-To: <87acqss22c.fsf@marco.marco-g.com> (Marco Gerards's message of
	"Sat, 29 Jan 2005 15:11:07 +0000")
Message-ID: <87651gs0kk.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: 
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
X-List-Received-Date: Sat, 29 Jan 2005 16:29:19 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> What do you propose?
>
>>> This is a two column format.  The output is, for example:
>> [snip]
>>
>> It's not a two-column format. Try help on bash. You will see what I 
>> mean.
>
> Right, I see.  I can make this change so it works more like GRUB
> Legacy.
>
> Is it ok if I add a --description so it works like the patch as it is
> now?  It's how I like it, that's why I added it this way, but if you
> don't like it I just remove it.

BTW. That is how it works in rescue mode.  So if help only has the
behavior you described both will be completely different.

Thanks,
Marco



