Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Cw2Xp-0005s7-Vf
	for mharc-grub-devel@gnu.org; Tue, 01 Feb 2005 13:14:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cw2Xm-0005ov-3n
	for grub-devel@gnu.org; Tue, 01 Feb 2005 13:14:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cw2Xe-0005kR-P1
	for grub-devel@gnu.org; Tue, 01 Feb 2005 13:14:24 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cw2Xd-0005Z0-8Y
	for grub-devel@gnu.org; Tue, 01 Feb 2005 13:14:21 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cw27G-0000mf-Q6
	for grub-devel@gnu.org; Tue, 01 Feb 2005 12:47:06 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 310348922
	for <grub-devel@gnu.org>; Tue,  1 Feb 2005 18:47:05 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 22455-03 for <grub-devel@gnu.org>;
	Tue,  1 Feb 2005 18:47:03 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 41BD68D24
	for <grub-devel@gnu.org>; Tue,  1 Feb 2005 18:47:02 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E37EBC045
	for <grub-devel@gnu.org>; Tue,  1 Feb 2005 18:47:01 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20050201043258.GA3969@zulo.hadrons.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 01 Feb 2005 17:46:59 +0000
In-Reply-To: <20050201043258.GA3969@zulo.hadrons.org> (Guillem Jover's
	message of "Tue, 1 Feb 2005 05:32:58 +0100")
Message-ID: <87fz0gkwa4.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: multiboot module help fix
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
X-List-Received-Date: Tue, 01 Feb 2005 18:14:32 -0000

Guillem Jover <guillem@hadrons.org> writes:

> Hi,
>
> Just a trivial fix.
>
> 2005-02-01  Guillem Jover  <guillem@hadrons.org>
>
> 	* loader/i386/pc/multiboot_normal.c (GRUB_MOD_INIT): Fix module help
> 	info.

Thanks, I will check this patch in later this evening.

--
Marco



