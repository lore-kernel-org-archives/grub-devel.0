Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CefvZ-0007Vr-C0
	for mharc-grub-devel@gnu.org; Wed, 15 Dec 2004 15:39:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CefvX-0007VI-BV
	for grub-devel@gnu.org; Wed, 15 Dec 2004 15:39:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CefvW-0007V6-UU
	for grub-devel@gnu.org; Wed, 15 Dec 2004 15:39:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CefvW-0007V3-Rl
	for grub-devel@gnu.org; Wed, 15 Dec 2004 15:39:14 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CefjT-0004yl-JX
	for grub-devel@gnu.org; Wed, 15 Dec 2004 15:26:47 -0500
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id AEE3A99D9
	for <grub-devel@gnu.org>; Wed, 15 Dec 2004 21:24:16 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 10605-03 for <grub-devel@gnu.org>;
	Wed, 15 Dec 2004 21:24:14 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 0C4ED99FD
	for <grub-devel@gnu.org>; Wed, 15 Dec 2004 21:24:14 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id CB050C04C
	for <grub-devel@gnu.org>; Wed, 15 Dec 2004 21:24:13 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <41C09555.80701@cisco.com>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 15 Dec 2004 20:23:19 +0000
In-Reply-To: <41C09555.80701@cisco.com> (Joseph Swaminathan's message of
	"Wed, 15 Dec 2004 11:49:41 -0800")
Message-ID: <87mzwf9uq0.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: Newbie Questions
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
X-List-Received-Date: Wed, 15 Dec 2004 20:39:15 -0000

Joseph Swaminathan <jswamina@cisco.com> writes:

>     Iam new to grub. I have few basic questions.
> Please let me know if this not the right forum
> for such questions.

For GRUB 2, it is.

>     1. Does Grub/Grub 2, support iSCSI / FC HBA,
>        for loading from SAN.


For iSCSI: GRUB 2 does not have networking support yet.  I have no
knowledge about FC HBA, I don't even know what it is, but it is save
to assume it is not supported by GRUB 2.

>     2. Is there a document on Grub 2.

Only the wiki, documentation has to be written and it is an important
item on the todo list.

>     3. I couldnt access the GRUB wiki page,
>        http://www.autistici.org/grub, given
>        in the GNU Grub web site. It says
>        connection refused. Is this site down,
>        or I need some access permission to
>        visit this site.

Right, it seems to be down.  AFAIK you do not need special
permission...

--
Marco



