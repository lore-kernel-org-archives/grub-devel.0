Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1ByXAC-0005zc-BR
	for mharc-grub-devel@gnu.org; Sat, 21 Aug 2004 10:48:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1ByXAA-0005zA-3o
	for grub-devel@gnu.org; Sat, 21 Aug 2004 10:48:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1ByXA8-0005yi-5w
	for grub-devel@gnu.org; Sat, 21 Aug 2004 10:48:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1ByXA8-0005yf-3m
	for grub-devel@gnu.org; Sat, 21 Aug 2004 10:48:08 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1ByX5b-0006er-Pj
	for grub-devel@gnu.org; Sat, 21 Aug 2004 10:43:27 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 9E0FA8932
	for <grub-devel@gnu.org>; Sat, 21 Aug 2004 16:31:58 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 03827-10 for <grub-devel@gnu.org>;
	Sat, 21 Aug 2004 16:31:56 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 352D0886A
	for <grub-devel@gnu.org>; Sat, 21 Aug 2004 16:31:56 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 3ED17C046
	for <grub-devel@gnu.org>; Sat, 21 Aug 2004 15:31:58 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200408211356.47603.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sat, 21 Aug 2004 16:32:24 +0200
In-Reply-To: <200408211356.47603.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sat, 21 Aug 2004 13:56:47 +0200")
Message-ID: <871xi0v9xj.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: warnings when compiling minix and hfs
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
X-List-Received-Date: Sat, 21 Aug 2004 14:48:10 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> I get these warnings when compiming minix.c and hfs.c:

[...]

> Marco, can you fix them?

Sure.  I think this happened because for grub-emu other compile
options are used then for the modules.  I will have a look at this as
well.

--
Marco



