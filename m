Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Dpkyy-0003FA-0S
	for mharc-grub-devel@gnu.org; Tue, 05 Jul 2005 06:48:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Dpkyp-0003D4-1O
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:48:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Dpkym-0003CB-W6
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:48:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Dpkym-0003BK-Rj
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:48:40 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Dpl2K-0004cP-QV
	for grub-devel@gnu.org; Tue, 05 Jul 2005 06:52:20 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id E1DAC86D7
	for <grub-devel@gnu.org>; Tue,  5 Jul 2005 12:46:08 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024)
	with ESMTP id 09504-10; Tue,  5 Jul 2005 11:51:30 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP
	id CA3688495; Tue,  5 Jul 2005 12:46:06 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP
	id 7808CC046; Tue,  5 Jul 2005 12:46:06 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42C84FF8.8020102@yahoo.fr> <877jg5vako.fsf@student.han.nl>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 05 Jul 2005 12:46:06 +0200
In-Reply-To: <877jg5vako.fsf@student.han.nl> (Marco Gerards's message of
	"Tue, 05 Jul 2005 11:58:15 +0200")
Message-ID: <87fyutttsh.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Cc: 
Subject: Re: [PATCH] Small unicode problem fix in normal/menu.c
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
X-List-Received-Date: Tue, 05 Jul 2005 10:48:44 -0000

Marco Gerards <metgerards@student.han.nl> writes:

> Vincent Pelletier <subdino2004@yahoo.fr> writes:
>
>> There is an alignment problem when menu is drawn with Unicode chars in
>> titles : there aren't enough spaces written on the right to make the
>> hilight fill horizontaly the menu.
>
> This sounds like a bug in the terminal to me.  In that case it has to
> be fixed in the terminal and not corrected in the menu.

It seems I was confused.  Okuji, thanks for explaining about unicode.
As you all know, unicode, i18n, etc still confuse me a lot. :)

--
Marco



