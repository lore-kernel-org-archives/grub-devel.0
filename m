Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CuvTS-0005OT-HL
	for mharc-grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CuvTK-0005Ka-9F
	for grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:18 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CuvT9-0005ED-D3
	for grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:14 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CuvT6-0005BF-2D
	for grub-devel@gnu.org; Sat, 29 Jan 2005 11:29:04 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1Cuv77-0004pB-Hq
	for grub-devel@gnu.org; Sat, 29 Jan 2005 11:06:21 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id CD795A40E
	for <grub-devel@gnu.org>; Sat, 29 Jan 2005 17:04:24 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 27367-09 for <grub-devel@gnu.org>;
	Sat, 29 Jan 2005 17:04:23 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id ACCC5A40A
	for <grub-devel@gnu.org>; Sat, 29 Jan 2005 17:04:23 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 79A9DC046
	for <grub-devel@gnu.org>; Sat, 29 Jan 2005 17:04:23 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.58.0501121144040.9263@youzen.ext.b2.fi>
	<200501221618.27972.okuji@enbug.org>
	<Pine.LNX.4.58.0501221818460.18471@youzen.ext.b2.fi>
	<200501221835.25876.okuji@enbug.org> <41FB8D22.8030203@list.ru>
	<41FB98D9.1090309@list.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 29 Jan 2005 16:04:17 +0000
In-Reply-To: <41FB98D9.1090309@list.ru> (Serbinenko Vladimir's message of
	"Sat, 29 Jan 2005 15:08:25 +0100")
Message-ID: <871xc4rzlq.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Bash pre-alpha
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
X-List-Received-Date: Sat, 29 Jan 2005 16:29:20 -0000

Serbinenko Vladimir <serbinenko.vova@list.ru> writes:

> I'm sorry but I had some diff issues I confused run_menu and
> run_menu_entry. Here is a patch to correct this error and update
> i386.mk

Urgh... It seems that I do not get all my emails.  The one you sent
now appears to be a follow up on an email I never received.  The same
seems to be true for other emails on this list.  So if I don't reply
to an email, I most likely did not receive it...

It's our custom not to send in patches for generated files.  Perhaps
it is possible to use .cvsignore to make sure they are not added, it's
annoying that I always have to remove the files before making a patch.

So please just send in a patch for *.rmk next time. :)

> ./grub2pr/normal/menu.c ./grub2/normal/menu.c
> --- ./grub2pr/normal/menu.c    2005-01-29 14:55:55.000000000 +0100
> +++ ./grub2/normal/menu.c    2005-01-29 15:00:11.000000000 +0100

What does this patch do?  Because I missed your last email I missed
the description.  I don't see that email in the archives yet. :/

Anyway, this patch looks interesting at least. :)

Thanks,
Marco



