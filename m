Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EXMGR-0007g1-Rn
	for mharc-grub-devel@gnu.org; Wed, 02 Nov 2005 12:19:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EXMGQ-0007fi-Ts
	for grub-devel@gnu.org; Wed, 02 Nov 2005 12:19:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EXMGP-0007e6-7j
	for grub-devel@gnu.org; Wed, 02 Nov 2005 12:19:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EXMGN-0007ds-Hy
	for grub-devel@gnu.org; Wed, 02 Nov 2005 12:19:04 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EXMGN-0004JZ-GY
	for grub-devel@gnu.org; Wed, 02 Nov 2005 12:19:03 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id CF89484EA
	for <grub-devel@gnu.org>; Wed,  2 Nov 2005 18:19:02 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 21560-01 for <grub-devel@gnu.org>;
	Wed,  2 Nov 2005 18:19:01 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 348868379
	for <grub-devel@gnu.org>; Wed,  2 Nov 2005 18:19:01 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id DBA94C045
	for <grub-devel@gnu.org>; Wed,  2 Nov 2005 18:19:00 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <a6265da20511020701g2aead913h3ac719ddf03dcf32@mail.gmail.com>
	<87acgnhwpn.fsf@student.han.nl>
	<a6265da20511020851o996121bm118db2625840cb05@mail.gmail.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 02 Nov 2005 18:19:04 +0100
In-Reply-To: <a6265da20511020851o996121bm118db2625840cb05@mail.gmail.com>
	(Dennis Clarke's message of "Wed, 2 Nov 2005 11:51:04 -0500")
Message-ID: <87u0evge7r.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Fix for strange characters in GRUB 1.91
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
X-List-Received-Date: Wed, 02 Nov 2005 17:19:07 -0000

Dennis Clarke <blastwave@gmail.com> writes:

> Do you know anything about the possibility for support of a background
> graphic image also or is that still a major leap with many
> ramifications ?

For that we need to have framebuffer support.  Framebuffer support is
planned for GRUB 2.  After that new features like a background image
can be added.

On the pegasos the firmware does not support a framebuffer.  But I
think if we add an ATI driver, most pegasos users will have a
framebuffer.  If there is a framebuffer the menu borders will always
look nice.

--
Marco




