Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C5vX0-0007Gl-9d
	for mharc-grub-devel@gnu.org; Fri, 10 Sep 2004 20:14:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C5vWy-0007Gf-Gd
	for grub-devel@gnu.org; Fri, 10 Sep 2004 20:14:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C5vWw-0007GI-5d
	for grub-devel@gnu.org; Fri, 10 Sep 2004 20:14:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C5vWw-0007GF-2K
	for grub-devel@gnu.org; Fri, 10 Sep 2004 20:14:14 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C5vRQ-0005bQ-9s
	for grub-devel@gnu.org; Fri, 10 Sep 2004 20:08:32 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id CEE218C8C
	for <grub-devel@gnu.org>; Sat, 11 Sep 2004 02:08:31 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 18582-07 for <grub-devel@gnu.org>;
	Sat, 11 Sep 2004 02:08:30 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 245488C9D
	for <grub-devel@gnu.org>; Sat, 11 Sep 2004 02:08:30 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id CAB24C048
	for <grub-devel@gnu.org>; Sat, 11 Sep 2004 02:08:29 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200409102249.52916.okuji@enbug.org>
	<87fz5pvmux.fsf@marco.marco-g.com>
	<200409102340.58376.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 11 Sep 2004 00:08:37 +0000
In-Reply-To: <200409102340.58376.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Fri, 10 Sep 2004 23:40:58 +0200")
Message-ID: <873c1pvf96.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: menu enchancement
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
X-List-Received-Date: Sat, 11 Sep 2004 00:14:16 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> BTW, I wrote a summary of commands in the wiki. If you find out anything 
> wrong, please fix it!
>
> http://www.autistici.org/grub/CommandList?action=show

Sure.  Just two things I noticed:

- help

Why do you want this?  Just use `ls --help' instead.  Or do you want
it to show the --usage of all commands?


- pager

I made a variable `pager' for this like we discussed a long time ago.
Or do you want this to be turned into a command?

--
Marco



