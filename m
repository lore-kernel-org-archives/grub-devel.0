Received: from list by monty-python.gnu.org with archive (Exim 4.30)
	id 1B4mNH-0004HD-ER
	for mharc-grub-devel@gnu.org; Sat, 20 Mar 2004 14:43:15 -0500
Received: from list by monty-python.gnu.org with tmda-scanned (Exim 4.30)
	id 1B4mNB-0004Bh-Jf
	for grub-devel@gnu.org; Sat, 20 Mar 2004 14:43:09 -0500
Received: from mail by monty-python.gnu.org with spam-scanned (Exim 4.30)
	id 1B4mMY-00044C-01
	for grub-devel@gnu.org; Sat, 20 Mar 2004 14:43:01 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.30) id 1B4mMX-00043f-Es
	for grub-devel@gnu.org; Sat, 20 Mar 2004 14:42:29 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 11D748234
	for <grub-devel@gnu.org>; Sat, 20 Mar 2004 20:42:31 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 21158-10 for <grub-devel@gnu.org>;
	Sat, 20 Mar 2004 20:42:30 +0100 (CET)
Received: from mail.han.nl (mail.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id F2768821F
	for <grub-devel@gnu.org>; Sat, 20 Mar 2004 20:42:29 +0100 (CET)
Received: from marco.marco-g.com (1Cust154.tnt29.rtm1.nld.da.uu.net
	[213.116.152.154]) by mail.han.nl (Postfix) with ESMTP id D4349C045
	for <grub-devel@gnu.org>; Sat, 20 Mar 2004 20:42:22 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <40595AA3.6000800@ciam.ru> <200403181331.51694.okuji@enbug.org>
	<405B64FB.4020109@ciam.ru> <87ish0cy4z.fsf@marco.marco-g.com>
	<405B6C8E.8070108@ciam.ru> <87ad2ccwaf.fsf@marco.marco-g.com>
	<405B812C.7080301@ciam.ru> <87wu5gbddz.fsf@marco.marco-g.com>
	<405B942B.4000001@ciam.ru> <20040320102929.GA1525@dekkers.cx>
	<405C8DAF.5050705@ciam.ru>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 20 Mar 2004 20:43:57 +0100
In-Reply-To: <405C8DAF.5050705@ciam.ru> (Sergey Matveychuk's message of
	"Sat, 20 Mar 2004 21:30:07 +0300")
Message-ID: <87brmr1eyq.fsf@marco.marco-g.com>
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
X-List-Received-Date: Sat, 20 Mar 2004 19:43:10 -0000

Sergey Matveychuk <sem@ciam.ru> writes:

> I'm not sure here. Developer who will add using of pupa_memalign() on
> linux could never see the message. So he'll silently break utils on
> some other platforms.

All GRUB hackers know about this issue.  If we had a bug tracker we
could mention it there somehow.

> PS. My first patch was quite draft. I was not sure in many details so
> I wanted to see your comments. I did. Thanks to all. Here is a next
> patch. (The last one I hope :)

Luckily you can handle the comments just as they were meant,
constructive.  Thanks a lot for your patch!

Does pupa-emu work for you after this patch is applied?

--
Marco



