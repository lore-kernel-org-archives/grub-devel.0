Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EAY9I-0007XT-Lx
	for mharc-grub-devel@gnu.org; Wed, 31 Aug 2005 15:21:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EAY9F-0007Vv-2x
	for grub-devel@gnu.org; Wed, 31 Aug 2005 15:21:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EAY9C-0007V0-Us
	for grub-devel@gnu.org; Wed, 31 Aug 2005 15:21:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EAY9C-0007Ud-Rf
	for grub-devel@gnu.org; Wed, 31 Aug 2005 15:21:22 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EAY6L-0001qS-Ht
	for grub-devel@gnu.org; Wed, 31 Aug 2005 15:18:25 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id D46448B21
	for <grub-devel@gnu.org>; Wed, 31 Aug 2005 21:15:38 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 20291-01 for <grub-devel@gnu.org>;
	Wed, 31 Aug 2005 21:15:36 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 64C2C89FE
	for <grub-devel@gnu.org>; Wed, 31 Aug 2005 21:15:36 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 804DDC04A
	for <grub-devel@gnu.org>; Wed, 31 Aug 2005 21:15:35 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <C0AF5979-96CD-4B46-B88E-5B78EB9D9839@charter.net>
	<7a75840e7c61058ac62e6ac08de1bddf@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 31 Aug 2005 21:15:35 +0200
In-Reply-To: <7a75840e7c61058ac62e6ac08de1bddf@penguinppc.org> (Hollis
	Blanchard's message of "Tue, 30 Aug 2005 18:35:03 -0500")
Message-ID: <8764tludd4.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Creating serial output without losing keyboard control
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
X-List-Received-Date: Wed, 31 Aug 2005 19:21:26 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Actually, why shouldn't we just send output to all registered
> terminals, and accept input from any of them? That doesn't look
> difficult either.

It would be nice if we could have multiple terminals I think.  Or at
least accept input from terminals we don't use for output.

Using all terminals for output would be hard because each terminal has
another dimension.  For example a framebuffer of 100x40 and a serial
console which defaults to 80x25.  Should we use the dimensions of the
smallest terminal in that case?

--
Marco



