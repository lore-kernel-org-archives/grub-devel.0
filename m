Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ERGEC-0007xU-Bo
	for mharc-grub-devel@gnu.org; Sun, 16 Oct 2005 17:39:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ERGEA-0007vm-4x
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:39:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ERGE9-0007v2-B6
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:39:33 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ERGE8-0007uj-VX
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:39:33 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ERGE8-00021i-Si
	for grub-devel@gnu.org; Sun, 16 Oct 2005 17:39:33 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 091CE8BC6
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:39:32 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 22210-06 for <grub-devel@gnu.org>;
	Sun, 16 Oct 2005 23:39:31 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4048B847A
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:39:31 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 0E982C04F
	for <grub-devel@gnu.org>; Sun, 16 Oct 2005 23:39:31 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200510152015.33096.okuji@enbug.org>
	<c7dddeaa0510151557q6286bbe2h765a3ddee01bc8d4@mail.gmail.com>
	<873bn1heag.fsf@student.han.nl>
	<a6265da20510161217o25c1fc0ye27325b3190e0c13@mail.gmail.com>
	<c7dddeaa0510161228m1b4c8977hb80e4b50dda692a0@mail.gmail.com>
	<87zmp99nfa.fsf@student.han.nl>
	<c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 16 Oct 2005 23:39:41 +0200
In-Reply-To: <c7dddeaa0510161428j207b094s6229d3f93b992700@mail.gmail.com>
	(Cyril Plisko's message of "Sun, 16 Oct 2005 23:28:55 +0200")
Message-ID: <87vezx9m5e.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [SFS breaks PPC build] Re: GRUB 1.91 is released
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
X-List-Received-Date: Sun, 16 Oct 2005 21:39:34 -0000

Cyril Plisko <cyril.plisko@gmail.com> writes:

> On 10/16/05, Marco Gerards <metgerards@student.han.nl> wrote:
>> Cyril Plisko <cyril.plisko@gmail.com> writes:
>>
>> >> > I just committed the regenerated powerpc-ieee1275.mk to CVS.
>> >> >
>> >>
>> >> Does this mean that I can pull a new download from CVS and then build
>> >> on PowerPC without issue now ?
>> >>
>> >
>> > Should work [it did for me :) on Peg with Gentoo]
>>
>> How does it work for you on your pegasos and what kind of pegasos do
>> you have?  We receive quite little feedback and I don't know many
>> people using GRUB 2 on the pegasos.  So I'm quite interested in bug
>> reports, missing features, etc. (also for other systems of course)
>
> It compiles (under Linux) and boots into GRUB prompt. I didn't play
> with loading Linux kernel yet. Frankly speaking my primary interest
> is loading Solaris (unfortunately we are quite far from it yet), so I never
> invested too much time into loadin Linux with it.

How is solaris booted?  Are you a solaris developer?  If so it might
be interesting to find a group of people interested in multiboot,
assuming solaris developers are interested in that.

--
Marco



