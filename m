Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DJmjw-00032u-6F
	for mharc-grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DJmjl-0002wj-TT
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DJmjj-0002uV-KN
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:13:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DJmji-0002ni-Cs
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:12:58 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DJn88-0001Hy-AC
	for grub-devel@gnu.org; Fri, 08 Apr 2005 02:38:12 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 5347AA0F5
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:37:22 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 31925-04 for <grub-devel@gnu.org>;
	Fri,  8 Apr 2005 08:37:19 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4FEC4A0FB
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:37:19 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 21383C046
	for <grub-devel@gnu.org>; Fri,  8 Apr 2005 08:37:19 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050407214610.GF5211@schottelius.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 08 Apr 2005 08:37:19 +0200
In-Reply-To: <20050407214610.GF5211@schottelius.org>
	(nico-linux-grub@schottelius.org's
	message of "Thu, 7 Apr 2005 23:46:10 +0200")
Message-ID: <87hdihpye8.fsf@student.han.nl>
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
X-List-Received-Date: Fri, 08 Apr 2005 06:13:03 -0000

Nico -telmich- Schottelius <nico-linux-grub@schottelius.org> writes:

> 1. The problem is that my / (root) is xfs, which is not support yet.
>
> Marco, can you fix that? ;-)

Sure, you can expect it at the end of Juni or before that if possible.
I have some code already.  I beg people not to work on it because of
that, it will be done!

> 3. grub once killed itself/hangup: I typed
>    linux (hd,3)/usr<TAB> (hda4 == my /)
>    But I cannot reproduce it!

Which filesystem is used on (hd,3)?

> 4. When typing
>    linux (hd3)/<tab> grub does NOT say "no such device" or something
>    similar, but prints a new line. For someone who does not see the
>    typo, he'll be the one who asks on support channels.

Right.  This can be done if that is what everyone expects...

>    Btw, the same behaviour is seen when doing
>    linux (hd,3)<tab> (on the not readable xfs partition). I really
>    would like to see "Cannot read that filesystem (yet)."-message.

Tab completion does not print errors at all.

> Please tell me when those things are fixed and I'll try again.

Sure.  Thanks for testing!

--
Marco



