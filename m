Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Csly4-0006Tj-Uu
	for mharc-grub-devel@gnu.org; Sun, 23 Jan 2005 12:56:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Cslxw-0006Rs-5K
	for grub-devel@gnu.org; Sun, 23 Jan 2005 12:56:01 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Cslxm-0006NY-7j
	for grub-devel@gnu.org; Sun, 23 Jan 2005 12:55:52 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Cslxl-0006GG-2s
	for grub-devel@gnu.org; Sun, 23 Jan 2005 12:55:49 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CslSh-0005om-JR
	for grub-devel@gnu.org; Sun, 23 Jan 2005 12:23:43 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 202CEA3E4
	for <grub-devel@gnu.org>; Sun, 23 Jan 2005 18:23:43 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 14417-03 for <grub-devel@gnu.org>;
	Sun, 23 Jan 2005 18:23:41 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 4D63CA3D2
	for <grub-devel@gnu.org>; Sun, 23 Jan 2005 18:23:41 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 14D90C046
	for <grub-devel@gnu.org>; Sun, 23 Jan 2005 18:23:41 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200501231528.59397.okuji@enbug.org> <41F3D46E.7060007@nic.fi>
	<41F3D6FA.60302@yahoo.fr>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 23 Jan 2005 17:23:31 +0000
In-Reply-To: <41F3D6FA.60302@yahoo.fr> (Vincent Pelletier's message of "Sun,
	23 Jan 2005 17:55:22 +0100")
Message-ID: <87651o5ab0.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: config file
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
X-List-Received-Date: Sun, 23 Jan 2005 17:56:03 -0000

Vincent Pelletier <subdino2004@yahoo.fr> writes:

> chaac wrote:
> |     menuback "Back to mainmenu"
>
> Maybe that could be handled automaticaly (on each menu, add an entry to
> go to the previous menu level) as we have a "nested" arg in menu
> functions to know wether we are on root level or not.

On GRUB Legacy I just used configfile to get nested menus.

--
Marco



