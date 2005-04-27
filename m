Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DQmEE-0006hx-KE
	for mharc-grub-devel@gnu.org; Wed, 27 Apr 2005 09:05:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DQmEC-0006hV-8c
	for grub-devel@gnu.org; Wed, 27 Apr 2005 09:05:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DQmE9-0006hJ-JG
	for grub-devel@gnu.org; Wed, 27 Apr 2005 09:05:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DQmE9-0006KU-B2
	for grub-devel@gnu.org; Wed, 27 Apr 2005 09:05:17 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DQmGV-0005uT-He
	for grub-devel@gnu.org; Wed, 27 Apr 2005 09:07:43 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id AFC37875A
	for <grub-devel@gnu.org>; Wed, 27 Apr 2005 14:59:07 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 28407-07 for <grub-devel@gnu.org>;
	Wed, 27 Apr 2005 14:59:05 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C1EDB9170
	for <grub-devel@gnu.org>; Wed, 27 Apr 2005 14:59:05 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 809C3C04A
	for <grub-devel@gnu.org>; Wed, 27 Apr 2005 14:59:05 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1114551626.14788.14.camel@bauerbob.hirsch.lan>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 27 Apr 2005 14:59:06 +0200
In-Reply-To: <1114551626.14788.14.camel@bauerbob.hirsch.lan> (Thorsten
	Hirsch's message of "Tue, 26 Apr 2005 23:40:26 +0200")
Message-ID: <87oec0cr51.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: invalid storage class for some functions in grub_ls_list_files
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
X-List-Received-Date: Wed, 27 Apr 2005 13:05:20 -0000

Thorsten Hirsch <t.hirsch@web.de> writes:

> I couldn't find much in the archive about that one, so here's a
> compilation error of grub2 (gcc (GCC) 4.0.0 (Gentoo Linux 4.0.0)):

Thanks a lot for your report.  We figured out how to fix this, it just
that it needs to be checked in.  This has not yet been done yet
because of some non-technical problems.

--
Marco



