Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbOzk-0003kh-6u
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 16:02:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbOzi-0003ji-72
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:02:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbOzd-0003h9-Ke
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:02:33 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbOzd-0003gu-C8
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:02:29 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EbOzc-00067p-6b
	for grub-devel@gnu.org; Sun, 13 Nov 2005 16:02:28 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 036568644
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:02:26 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 05072-05 for <grub-devel@gnu.org>;
	Sun, 13 Nov 2005 22:02:25 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C4F4185BD
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:02:24 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 90AE6C045
	for <grub-devel@gnu.org>; Sun, 13 Nov 2005 22:02:24 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <15496.1131912078@www87.gmx.net> <18209.1131912827@www87.gmx.net>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 13 Nov 2005 22:02:25 +0100
In-Reply-To: <18209.1131912827@www87.gmx.net> (Alita Friedrichsen's message of
	"Sun, 13 Nov 2005 21:13:47 +0100 (MET)")
Message-ID: <87ek5kgt26.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Multiboot-compliant x84-64 Kernel?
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
X-List-Received-Date: Sun, 13 Nov 2005 21:02:34 -0000

"Alita Friedrichsen" <x-alita@gmx.net> writes:

Hi Alita,

> I want to write a little Multiboot-compliant x84-64 Kernel. Is there any
> good way to boot it with GRUB Legacy? What are the plans for the future?

There are plans for a new multiboot.  You could have a look at the
plans on the wiki:

http://grub.enbug.org/

This is all for GRUB 2.  For GRUB Legacy this just won't happen, I
think.

--
Marco



