Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CITxf-00057P-Rt
	for mharc-grub-devel@gnu.org; Fri, 15 Oct 2004 11:25:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CITxe-000570-Bw
	for grub-devel@gnu.org; Fri, 15 Oct 2004 11:25:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CITxc-000569-TY
	for grub-devel@gnu.org; Fri, 15 Oct 2004 11:25:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CITxc-000565-Lm
	for grub-devel@gnu.org; Fri, 15 Oct 2004 11:25:40 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CITq8-000355-Gd
	for grub-devel@gnu.org; Fri, 15 Oct 2004 11:17:56 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 7899E9093
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 17:15:46 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 15719-04 for <grub-devel@gnu.org>;
	Fri, 15 Oct 2004 17:15:43 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C9AA5908C
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 17:15:43 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 7B51BC048
	for <grub-devel@gnu.org>; Fri, 15 Oct 2004 17:15:43 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <878ya8144h.fsf@marco.marco-g.com> <416FDAB3.9020504@ogun.org>
	<874qkw1251.fsf@marco.marco-g.com> <416FE160.7070707@ogun.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 15 Oct 2004 15:15:45 +0000
In-Reply-To: <416FE160.7070707@ogun.org> (Johan Grip's message of "Fri, 15
	Oct 2004 16:40:32 +0200")
Message-ID: <87zn2oypum.fsf@marco.marco-g.com>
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
X-List-Received-Date: Fri, 15 Oct 2004 15:25:43 -0000

Johan Grip <ogun@ogun.org> writes:

> I think our code does not follow the multiboot spec though, as we want
> to be able to select a screenmode from the grub menu. The multiboot
> spec states that the kernel image should have info in it regarding
> screen mode etc.

And IMHO that sucks.  It would be better to improve the multiboot spec
at this point.  It would be better if it was possible somehow for the
user to configure all kinds of things.

But I will come back with ideas for an improved multiboot spec, one
that is portable, another time.

Thanks,
Marco



