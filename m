Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4s1M-0002Rc-Ld
	for mharc-grub-devel@gnu.org; Sat, 20 Mar 2004 20:45:00 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4s1F-0002Nw-OU
	for grub-devel@gnu.org; Sat, 20 Mar 2004 20:44:53 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4s0j-00028A-Iq
	for grub-devel@gnu.org; Sat, 20 Mar 2004 20:44:52 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B4s0j-000285-85
	for grub-devel@gnu.org; Sat, 20 Mar 2004 20:44:21 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id BDD8F8288
	for <grub-devel@gnu.org>; Sun, 21 Mar 2004 02:44:22 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 05395-04 for <grub-devel@gnu.org>;
	Sun, 21 Mar 2004 02:44:21 +0100 (CET)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id A26558227
	for <grub-devel@gnu.org>; Sun, 21 Mar 2004 02:44:21 +0100 (CET)
Received: from marco.marco-g.com (1Cust154.tnt29.rtm1.nld.da.uu.net
	[213.116.152.154]) by mail.han.nl (Postfix) with ESMTP id 7518EC045
	for <grub-devel@gnu.org>; Sun, 21 Mar 2004 02:44:14 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <40595AA3.6000800@ciam.ru> <200403181331.51694.okuji@enbug.org>
	<405B64FB.4020109@ciam.ru> <87ish0cy4z.fsf@marco.marco-g.com>
	<405B6C8E.8070108@ciam.ru> <87ad2ccwaf.fsf@marco.marco-g.com>
	<405B812C.7080301@ciam.ru> <87wu5gbddz.fsf@marco.marco-g.com>
	<405B942B.4000001@ciam.ru> <20040320102929.GA1525@dekkers.cx>
	<405C8DAF.5050705@ciam.ru> <87brmr1eyq.fsf@marco.marco-g.com>
	<405CED3B.4090407@ciam.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 21 Mar 2004 02:45:49 +0100
In-Reply-To: <405CED3B.4090407@ciam.ru> (Sergey Matveychuk's message of
	"Sun, 21 Mar 2004 04:17:47 +0300")
Message-ID: <877jxf0y7m.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: GRUB2: *BSD and more patch
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://mail.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://mail.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Mar 2004 01:44:59 -0000

Sergey Matveychuk <sem@ciam.ru> writes:

> Marco Gerards wrote:
>
>> Does pupa-emu work for you after this patch is applied?
>
> Oops. A little typo in the last patch (#ifdev instead of #ifdef).
> It's all right now.

Was that a reply to my question if pupa-emu works or not? :)

> Really I still need a little hack for Makefiles to build grub2 on
> FreeBSD out of box (for -I and -L switches). I guess it should be done
> with autotools but I don't know how yet. And I'd like to make notice
> in README file for dd command differs for FreeBSD (may be for all
> BSD?).
> So I plan to send once more patch.

Yes, I thought about that too. :)

Let's do that later.

--
Marco



