Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJHBg-0004i5-8J
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 15:59:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJHBe-0004hy-MK
	for grub-devel@gnu.org; Sun, 17 Oct 2004 15:59:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJHBe-0004hm-9K
	for grub-devel@gnu.org; Sun, 17 Oct 2004 15:59:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJHBe-0004hj-6S
	for grub-devel@gnu.org; Sun, 17 Oct 2004 15:59:26 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJH3z-0000DB-6Y
	for grub-devel@gnu.org; Sun, 17 Oct 2004 15:51:31 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id F41698346
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 21:41:53 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 01602-03 for <grub-devel@gnu.org>;
	Sun, 17 Oct 2004 21:41:50 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 0AFD180EA
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 21:41:50 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id B4524C046
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 21:41:49 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87pt3kj56d.fsf@marco.marco-g.com>
	<20041015002042.GB1434@artax.karlin.mff.cuni.cz>
	<877jpsaiho.fsf@night.trouble.net>
	<200410151040.13611.okuji@enbug.org>
	<20041017184953.GA24688@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 17 Oct 2004 19:41:52 +0000
In-Reply-To: <20041017184953.GA24688@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Sun, 17 Oct 2004 20:49:53 +0200")
Message-ID: <878ya5nncv.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: NESTED_FUNC_ATTR (was: Re: iso9660 support)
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
X-List-Received-Date: Sun, 17 Oct 2004 19:59:26 -0000

Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> writes:

>> On Friday 15 October 2004 03:16, Johan Rydberg wrote:
>> > So why not just stop using -mregparm=3?  I'm pretty sure it isn't
>> > needed in GRUB, since a boot loader doesn't have very high
>> > performance constrains.
>> 
>> It is necessary for the size constraint. Note that we don't need to use 
>> the same binary between the real GRUB and the emulated one. And, the 
>> emulation is only useful for debugging. So if grub-emu is difficult to 
>> maintain, I vote for just dropping it.
>> 
>> Okuji
>
> No, it isn't. I think grub-emu is important for example for saving
> default menu entry mechanism or so. I also thought that grub-setup will
> be replaced by install mechanism which will be in grub (and grub-emu).
> And I think, that in such case will be less confusing, when there will
> be one binary (module) for both grub-emu and grub (boottime).

The main reason why I made grub-emu is because it is convenient when
I am debugging things.  So please do not drop it.

As for module support, it is really important for me to have in
grub-emu.  But I do not care too much about compatibility between the
normal modules and those of grub-emu.

Perhaps it would be even best if grub-emu is disabled when GRUB is
built by normal users.  And it is the best that a debugging tool like
this does not have any impact of GRUB itself.  Therefore I agree with
Okuji.

I really hope install mechanisms will not be added to grub-emu in a
way people will all start using it.  But that is just a matter of
personal taste.

Thanks,
Marco



