Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAmsu-0001qT-E5
	for mharc-grub-devel@gnu.org; Fri, 24 Sep 2004 06:01:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAmsp-0001nq-Kr
	for grub-devel@gnu.org; Fri, 24 Sep 2004 06:00:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAmsm-0001md-WE
	for grub-devel@gnu.org; Fri, 24 Sep 2004 06:00:53 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAmsm-0001mJ-Oi
	for grub-devel@gnu.org; Fri, 24 Sep 2004 06:00:52 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAmmZ-0001sB-7a
	for grub-devel@gnu.org; Fri, 24 Sep 2004 05:54:27 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id B521188F1
	for <grub-devel@gnu.org>; Fri, 24 Sep 2004 11:54:26 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 08857-08 for <grub-devel@gnu.org>;
	Fri, 24 Sep 2004 11:54:24 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 9C46D88A9
	for <grub-devel@gnu.org>; Fri, 24 Sep 2004 11:54:24 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 6982AC046
	for <grub-devel@gnu.org>; Fri, 24 Sep 2004 11:54:24 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200409231749.01954.lists@egidy.de>
	<20040923193027.GA20500@artax.karlin.mff.cuni.cz>
	<200409241140.28297.lists@egidy.de>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 24 Sep 2004 09:54:31 +0000
In-Reply-To: <200409241140.28297.lists@egidy.de> (Gerd v. Egidy's message of
	"Fri, 24 Sep 2004 11:40:28 +0200")
Message-ID: <87k6ukkn54.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: booting another system from running linux (kexec)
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
X-List-Received-Date: Fri, 24 Sep 2004 10:00:57 -0000

"Gerd v. Egidy" <lists@egidy.de> writes:

> On Thursday 23 September 2004 21:30, Tomas Ebenlendr wrote:
>> > Another way to solve this would be to add scripting, dhcp, rsync and
>> > writing to linux-fs/ntfs directly into grub. But I think that is a huge
>> > task and not flexible enough.
>>
>> That is what is grub2 supposed, It will have modules. Anyone can write
>> his own modules, and have grub2 installed from his distro. (If we will
>> not believe that, we will probably not choose to implement grub2, at
>> least in this way....). But grub2 is not stable (nor beta) yet. I don't
>> know if current state can be considered as alpha (probably yes).
>
> Ok, but I'll have to re-implement everything as grub module. Except if busybox 
> would be included into grub by default...

GRUB is not an operating system... :)

> I'm just wondering if it is not a very ambitious goal to develop nic drivers 
> for all cards supported under linux. And I think that is duplicating a lot of 
> work. 

GRUB Legacy has network drivers already.

> So wouldn't it be better concept to boot a _very stripped down_ version of 
> linux, let the scripting and stuff be done by the already existing busybox 
> framework and use kexec to do the real boot into the final os? This would 
> turn big parts of grub into regular linux userspace code.

Can kexec boot GNU/Hurd, *BSD or function as a chainloader?  Booting
into linux takes a lot of time and this is not practical because you
will have to boot something anyway.

--
Marco



