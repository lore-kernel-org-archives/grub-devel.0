Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CITHA-00034U-P6
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2004 10:41:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CITH9-00034I-DC
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:41:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CITH8-00033p-B4
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:41:46 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CITH8-00033f-88
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:41:46 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CIT9w-0003OX-6h
	for grub-devel@gnu.org; Fri, 15 Oct 2004 10:34:20 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id B5B7B8F70
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 16:34:19 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 10839-07 for <grub-devel@gnu.org>;
	Fri, 15 Oct 2004 16:34:16 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id D2E6389B5
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 16:34:16 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 8E9CAC04B
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 16:34:16 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <878ya8144h.fsf@marco.marco-g.com> <416FDAB3.9020504@ogun.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 15 Oct 2004 14:34:18 +0000
In-Reply-To: <416FDAB3.9020504@ogun.org> (Johan Grip's message of "Fri, 15
	Oct 2004 16:12:03 +0200")
Message-ID: <874qkw1251.fsf@marco.marco-g.com>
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
X-List-Received-Date: Fri, 15 Oct 2004 14:41:47 -0000

Johan Grip <ogun@ogun.org> writes:

> Marco Gerards wrote:
> <SNIP>
>> Does this make sense or does this just suck?  I hope many people will
>> reply on this so I can start hacking ASAP.
>>
> This does indeed make sense. For the project I am involved in, AROS,
> we already use a patched version of GRUB with vesa support in it.
>
> Our patch allows GRUB to set a vesa mode before handing over control
> to the OS, so we do not need to mess with realmode stuff in our code.

This is a bit of a different discussion, I think (although related).
What you are suggesting is that the VESA part of the multiboot
specification should be implemented, right?  IIRC it is possible to
set a VESA mode just before booting the kernel if I remember the
multiboot spec correctly.  The code for that and the framebuffer can
be shared somehow.

Both a complete multiboot (or a new multiboot specification) and a
framebuffer for GRUB 2 are important to have IMHO.

Thanks,
Marco



