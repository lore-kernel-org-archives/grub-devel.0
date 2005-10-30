Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EWACW-00083n-LC
	for mharc-grub-devel@gnu.org; Sun, 30 Oct 2005 05:14:08 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EWACT-00080G-Mr
	for grub-devel@gnu.org; Sun, 30 Oct 2005 05:14:05 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EWACS-0007yd-Hu
	for grub-devel@gnu.org; Sun, 30 Oct 2005 05:14:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EWACR-0007xr-Ju
	for grub-devel@gnu.org; Sun, 30 Oct 2005 05:14:03 -0500
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EWACR-000245-Fh
	for grub-devel@gnu.org; Sun, 30 Oct 2005 05:14:03 -0500
Received: from vscan-cn.han.nl (venus.han.nl [145.74.65.6])
	by mail-cn.han.nl (Postfix) with ESMTP id E095E84FF
	for <grub-devel@gnu.org>; Sun, 30 Oct 2005 11:14:02 +0100 (CET)
Received: from mail-cn.han.nl ([145.74.66.11])
	by vscan-cn.han.nl (venus.han.nl [145.74.65.6]) (amavisd-new,
	port 10024) with ESMTP id 30810-08 for <grub-devel@gnu.org>;
	Sun, 30 Oct 2005 11:14:02 +0100 (CET)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 32ABD83CC
	for <grub-devel@gnu.org>; Sun, 30 Oct 2005 11:14:02 +0100 (CET)
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E3614C04A
	for <grub-devel@gnu.org>; Sun, 30 Oct 2005 11:14:01 +0100 (CET)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87u0f0t30k.fsf@student.han.nl>
	<200510300625.22134.okuji@enbug.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 30 Oct 2005 11:14:01 +0100
In-Reply-To: <200510300625.22134.okuji@enbug.org> (Yoshinori K. Okuji's
	message of "Sun, 30 Oct 2005 07:25:21 +0200")
Message-ID: <87zmorjora.fsf@student.han.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new (2.2.0) at vscan-cn.han.nl
Subject: Re: Scripting support (PATCH)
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
X-List-Received-Date: Sun, 30 Oct 2005 10:14:06 -0000

"Yoshinori K. Okuji" <okuji@enbug.org> writes:

> Now, both Marco and Vladimir work on the scripting support separately, and I'm 
> glad to see the development going well. However, we must choose either of 
> them (or even none of them, if both are not good ;) to integrate a result 
> into the official code.

There is one important thing I forgot to mention in my last email.
Vladimir's newest patch is heavily based on my last week's patch.  My
new patch does only clean up some things I did wrong last week and it
adds an if statement and is better integrated with GRUB.

--
Marco



