Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D2vp9-0006AH-Pb
	for mharc-grub-devel@gnu.org; Sun, 20 Feb 2005 13:28:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D2vp7-00068r-Vm
	for grub-devel@gnu.org; Sun, 20 Feb 2005 13:28:54 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D2vp6-00067s-Kt
	for grub-devel@gnu.org; Sun, 20 Feb 2005 13:28:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D2vjh-0004F7-Iu
	for grub-devel@gnu.org; Sun, 20 Feb 2005 13:23:17 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D2vC0-0000EV-Lc
	for grub-devel@gnu.org; Sun, 20 Feb 2005 12:48:28 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id 8F1C28F40
	for <grub-devel@gnu.org>; Sun, 20 Feb 2005 18:45:23 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 06813-05 for <grub-devel@gnu.org>;
	Sun, 20 Feb 2005 18:45:21 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6F2D28EAD
	for <grub-devel@gnu.org>; Sun, 20 Feb 2005 18:45:21 +0100 (CET)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 3C5DDC046
	for <grub-devel@gnu.org>; Sun, 20 Feb 2005 18:45:21 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200502192209.26660.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 20 Feb 2005 17:45:42 +0000
In-Reply-To: <200502192209.26660.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 19 Feb 2005 22:09:26 +0100")
Message-ID: <877jl3yvjt.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: menu entry editor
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
X-List-Received-Date: Sun, 20 Feb 2005 18:28:54 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> I have committed the first version of a menu entry editor right now. 
> Please test it and say whether you like it or not.

That is really nice!  I am really happy to see this. :)

If it is possible, I will try to test this before I go to FOSDEM next
week...

> Next, I'm going to add some important but missing commands (such as 
> timeout). Once this is done, I will be able to use GRUB 2 in my 
> laptop. :)

The timeout might be a problem with grub-emu.  Just like the key
support, but I see you have worked on this so it might be fixed now.
I found this out last week and I will try to produce a nice bug
report.

Thanks,
Marco




