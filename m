Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dsk0q-0002J1-4q
	for mharc-grub-devel@gnu.org; Wed, 13 Jul 2005 12:23:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dsk0l-0002GQ-NP
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:23:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dsk0i-0002E8-7k
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:23:00 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dsk0i-0002Dr-4X
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:23:00 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dsk6k-0001co-Ex
	for grub-devel@gnu.org; Wed, 13 Jul 2005 12:29:14 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 2703A8B7A
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:21:07 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 07902-03 for <grub-devel@gnu.org>;
	Wed, 13 Jul 2005 17:27:37 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id C3C488C7A
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:21:04 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 84577C045
	for <grub-devel@gnu.org>; Wed, 13 Jul 2005 18:21:04 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42D4129A.6010802@yahoo.fr> <42D4D714.5090405@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 13 Jul 2005 18:21:05 +0200
In-Reply-To: <42D4D714.5090405@yahoo.fr> (Vincent Pelletier's message of
	"Wed, 13 Jul 2005 10:55:48 +0200")
Message-ID: <878y0aad8u.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: [PATCH] sparc64 (common & specific files)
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
X-List-Received-Date: Wed, 13 Jul 2005 16:23:05 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

Hi Vincent,

> Something I forgot in previous patch : prototype change for grub_get_rtc
> in utils/misc.c .

This change is not required.  We can better leave it as it was.

Thanks,
Marco



