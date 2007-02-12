Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HGbF1-0007g8-2W
	for mharc-grub-devel@gnu.org; Mon, 12 Feb 2007 08:29:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HGbEz-0007eC-Vx
	for grub-devel@gnu.org; Mon, 12 Feb 2007 08:29:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HGbEz-0007dp-8h
	for grub-devel@gnu.org; Mon, 12 Feb 2007 08:29:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HGbEz-0007di-37
	for grub-devel@gnu.org; Mon, 12 Feb 2007 08:29:09 -0500
Received: from smtp-vbr14.xs4all.nl ([194.109.24.34])
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1HGbEy-0004fl-Fg
	for grub-devel@gnu.org; Mon, 12 Feb 2007 08:29:08 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr14.xs4all.nl (8.13.8/8.13.8) with ESMTP id l1CDT0xN068514
	for <grub-devel@gnu.org>; Mon, 12 Feb 2007 14:29:05 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <9f50a7a00702102327j239243a9k47a66ba5cc187e36@mail.gmail.com>
Mail-Copies-To: mgerards@xs4all.nl
Date: Mon, 12 Feb 2007 14:30:31 +0100
In-Reply-To: <9f50a7a00702102327j239243a9k47a66ba5cc187e36@mail.gmail.com>
	(Jerone Young's message of "Sun, 11 Feb 2007 01:27:13 -0600")
Message-ID: <87odnzlczs.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: grub config file reading is busted in CVS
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
X-List-Received-Date: Mon, 12 Feb 2007 13:29:10 -0000

"Jerone Young" <jerone@gmail.com> writes:

> Trying to get grub to read from grub.cfg file with the current code in
> CVS appears to be busted.  Release 1.95 works fine and can read the
> grub.cfg file without a problem automatically. But with code in CVS it
> nolonger reads it automatically (meaning no nice bootup menu), and if
> you do read it in via the "configfile" command you get to the menu,
> BUT it will not load the kernel from the configuration (this config
> file works fine with 1.95 release). If you try and load from the menu
> you get "error: You need to load the kernel first.". Any ideas what
> may be causing this in CVS, is there active development on some pieces
> not yet done ?

It is very likely my latest commit broke some things.  I did change
code related to all this.

Can you reproduce this somehow using grub-emu?

--
Marco



