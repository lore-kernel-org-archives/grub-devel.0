Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DzY63-00006Z-Ge
	for mharc-grub-devel@gnu.org; Mon, 01 Aug 2005 07:04:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DzY5y-0008UW-0F
	for grub-devel@gnu.org; Mon, 01 Aug 2005 07:04:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DzY5s-0008S9-Pi
	for grub-devel@gnu.org; Mon, 01 Aug 2005 07:04:32 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DzY5p-0008Jg-Hb
	for grub-devel@gnu.org; Mon, 01 Aug 2005 07:04:26 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DzYCQ-0007Fy-7R
	for grub-devel@gnu.org; Mon, 01 Aug 2005 07:11:14 -0400
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 41BF7859C
	for <grub-devel@gnu.org>; Mon,  1 Aug 2005 12:58:43 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 21117-10 for <grub-devel@gnu.org>;
	Mon,  1 Aug 2005 12:07:49 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B8536908F
	for <grub-devel@gnu.org>; Mon,  1 Aug 2005 12:58:40 +0200 (CEST)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 7904BC047
	for <grub-devel@gnu.org>; Mon,  1 Aug 2005 12:58:40 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <42EDF536.90108@list.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Mon, 01 Aug 2005 12:58:40 +0200
In-Reply-To: <42EDF536.90108@list.ru> (Serbinenko Vladimir's message of
	"Mon, 01 Aug 2005 12:11:02 +0200")
Message-ID: <871x5ddiu7.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Bug-fixing and keystroke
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
X-List-Received-Date: Mon, 01 Aug 2005 11:04:36 -0000

Serbinenko Vladimir <serbinenko.vova@list.ru> writes:

> 2) How can user call the help? Especially how can user know the
> available keys? Perhaps this question is more general and we have to
> extend "help" command?

How about something like `sendkeys --list-keys'.  Does that make
sense?

--
Marco



