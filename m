Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CEaQF-0007mI-Oj
	for mharc-grub-devel@gnu.org; Mon, 04 Oct 2004 17:31:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CEaQD-0007kA-Kr
	for grub-devel@gnu.org; Mon, 04 Oct 2004 17:31:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CEaQC-0007ji-W7
	for grub-devel@gnu.org; Mon, 04 Oct 2004 17:31:05 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33)
	id 1CEaQC-0007iu-72; Mon, 04 Oct 2004 17:31:04 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34)
	id 1CEaJO-0001tk-Ae; Mon, 04 Oct 2004 17:24:02 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP
	id A16408120; Mon,  4 Oct 2004 23:22:28 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 11032-04; Mon,  4 Oct 2004 23:22:26 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id 8AD60859A; Mon,  4 Oct 2004 23:22:26 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id AA832C045; Mon,  4 Oct 2004 23:22:25 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: Vitaly Fertman <vitaly@namesys.com>
References: <20041004174411.GA33847@khazad.dyndns.org>
	<873c0us6i0.fsf@marco.marco-g.com>
	<200410050007.35848.vitaly@namesys.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 04 Oct 2004 21:22:38 +0000
In-Reply-To: <200410050007.35848.vitaly@namesys.com> (Vitaly Fertman's
	message of "Tue, 5 Oct 2004 00:07:35 +0400")
Message-ID: <87y8imqiu9.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Cc: grub-devel@gnu.org, Hans Reiser <reiser@namesys.com>, bug-grub@gnu.org,
	Robert Millan <rmh@debian.org>, 268482@bugs.debian.org
Subject: Re: reiser4 in GRUB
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
X-List-Received-Date: Mon, 04 Oct 2004 21:31:05 -0000

Vitaly Fertman <vitaly@namesys.com> writes:

>> Reiserfs[34] support for GRUB 2 is quite high on my todo list.  But I am
>> a bit worried about reiser4.  As far as I know it has plugins and I
>> wonder if I also have to implement all plugins too and how much work
>> it will be to maintain this.
>
> all plugins are implemented in reiser4 library which is the part of reiser4progs.
> the patch will only call a pair of library methods. 
>
>> I hope someone can tell me what would be the amount of work is to
>> implement and maintain such reiserfs 4 implementation, for example
>> compared to the complexity of other filesystems.
>
> probably even simplier as all internal stuff is implemented in the reiser4 
> library itself. you can have a look at the current reiser4 support patch for 
> grub for details: ftp://ftp.namesys.com/pub/reiser4progs/grub/

My first concern about this is that this library is way to big for
GRUB 2.  The issues for GRUB 2 are different from those of GRUB
Legacy.

Second the library does have stuff like memory management, etc IIRC.
What I remember of it, it is pretty bloated.  Or am I mistaken about
this?

Personally I do not like the idea to use an external library to add a
filesystem to GRUB 2.  I wonder what the opinion of other GRUB 2
developers is about this.

But this did not answer my question about complexity of reiserfs 4.
But I will have a look at it and see what I can do for GRUB 2.

As for GRUB Legacy, that is not up to me.

Thanks,
Marco



