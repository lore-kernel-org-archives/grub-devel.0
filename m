Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CJIFq-0001R8-RT
	for mharc-grub-devel@gnu.org; Sun, 17 Oct 2004 17:07:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CJIFp-0001Oa-B2
	for grub-devel@gnu.org; Sun, 17 Oct 2004 17:07:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CJIFo-0001OI-Tl
	for grub-devel@gnu.org; Sun, 17 Oct 2004 17:07:49 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CJIFo-0001OF-R3
	for grub-devel@gnu.org; Sun, 17 Oct 2004 17:07:48 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CJI8A-0000P7-Cw
	for grub-devel@gnu.org; Sun, 17 Oct 2004 16:59:54 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id ECDDD8433
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:59:53 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 07234-03 for <grub-devel@gnu.org>;
	Sun, 17 Oct 2004 22:59:52 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4983084C4
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:59:52 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 13348C045
	for <grub-devel@gnu.org>; Sun, 17 Oct 2004 22:59:52 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <878ya8144h.fsf@marco.marco-g.com>
	<200410172228.03575.okuji@enbug.org>
	<874qktnkxp.fsf@marco.marco-g.com>
	<200410172248.54772.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 17 Oct 2004 20:59:55 +0000
In-Reply-To: <200410172248.54772.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 17 Oct 2004 22:48:54 +0200")
Message-ID: <87r7nxm56c.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Framebuffer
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
X-List-Received-Date: Sun, 17 Oct 2004 21:07:49 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> On Sunday 17 October 2004 22:34, Marco Gerards wrote:
>> The same idea but the other way around.  A library is fine for me.
>> The main idea why I suggested videodrivers is that you really
>> implement drivers and not a terminal.
>
> Well, if you can use two framebuffer terminals, how do you choose one, 
> if you use a single terminal called "framebuffer"?
>
> For example, on a SiS chipset, it might be possible to use a VESA driver 
> and a SiS-specific driver. If GRUB has "vesa" and "sisfb", we can just 
> use "terminal vesa" or "terminal sisfb".

What I had in mind was using "framebuffer vesa" in that case.  But
I will use the library approach so it is not relevant anymore.  Unless
someone thinks it is?

I am afraid I can not work on this this week.  I will be gone for a
week and can not answer my emails.  But I intend to work on this for a
complete week (next week I think).  So I hope people will not work on
these things in the meanwhile, if you intend to do so, please contact
me really soon...

Thanks,
Marco



