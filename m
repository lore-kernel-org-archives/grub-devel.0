Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BchFi-0004wK-Uf
	for mharc-grub-devel@gnu.org; Tue, 22 Jun 2004 05:07:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BchFh-0004vm-5O
	for grub-devel@gnu.org; Tue, 22 Jun 2004 05:07:37 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BchFf-0004v1-HS
	for grub-devel@gnu.org; Tue, 22 Jun 2004 05:07:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BchFf-0004uy-Eh
	for grub-devel@gnu.org; Tue, 22 Jun 2004 05:07:35 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BchCs-0001Gz-6Y
	for grub-devel@gnu.org; Tue, 22 Jun 2004 05:04:42 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 2D4569867
	for <grub-devel@gnu.org>; Tue, 22 Jun 2004 11:03:23 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 03384-02 for <grub-devel@gnu.org>;
	Tue, 22 Jun 2004 11:03:20 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 79772994A
	for <grub-devel@gnu.org>; Tue, 22 Jun 2004 11:00:15 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 425EFC045
	for <grub-devel@gnu.org>; Tue, 22 Jun 2004 10:00:14 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: grub-devel@gnu.org
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 22 Jun 2004 11:00:17 +0200
In-Reply-To: <20040621180005.GA11079@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Mon, 21 Jun 2004 20:00:05 +0200")
Message-ID: <87u0x4c6hq.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: normal mode chainloader
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.4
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
X-List-Received-Date: Tue, 22 Jun 2004 09:07:37 -0000

ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:

> Here is patch that implements command chainloader in normal mode. It may be
> done wrong way, but it is something to talk about. I successfully tested it
> on bochs. (In fact it is so simple, that it must work.). I added an artifical
> symbol to boot.mod to get dependency of normal mode loader commands on the
> boot command.

That is really nice!

Why is the dependency of the on boot.mod required?

> P.P.S. I saw somewhere (in archive) that I should probably subscribe
> 	something for FSF. I don't understand this legal stuff, I
> 	subscribe anything good for this piece of sw if needed.
> 	(But I have no electronic signature yet :-(, I didn't need any.)

That is right.  We need copyright assignments for GRUB.  It is
required so the FSF can defend copyright violations and prevent other
legal problems (remember SCO? ;)).

> Notes on architecture dependent files:
> 	I dislike how architecture dependent files (headers, conf/*.rmk)
> 	are copied or cut&pasted between architectures. In fact my opinion
> 	is that	body of function may be architecture dependent, then it
> 	should be in architecture dir. But the interface (the prototype of
> 	the function) is architecture independent and so it shouldn't be
> 	in architecture dir (now I'm talking about loader.h).

Well, that is correct.  It needs to be cleaned up a bit.  I will do
that when I will continue the work on the PPC port.

> 	Files are same probably because powerpc is not too far from
> 	ibm-pc. But I think they shouldn't be copied. They should be
> 	somehow shared. (Ok, it is not easy to find `name' for common
> 	code (directory), but I think that same files should be linked
> 	and nearly same files should include common part.)

Most files will be changed.  The port is not complete yet.  I think we
can better discuss that later.

> 	Folowing patch modifies only i386/pc architecture, but I think
> 	that exactly same changes should be done in powerpc files.

I can do that.


From this point the comments on your patch will follow.  The patch
looked quite good.  Most comments were GCS related, I hope you
understand that a consistent coding style is important to me.

Can you please read the GCS?  I don' like commenting much on a patch
that looks quite good. ;)

> 	* commands/boot.c: Add symbol grub_boot_dependency, used for
> 	semantic dependency of commands.

Please include the function (or whatever you modify).  In this case:

 	* commands/boot.c (GRUB_MOD_INIT): Add symbol
        grub_boot_dependency, used for semantic dependency of
        commands.

> 	* include/grub/i386/pc/loader.h: added FIXME, deleted prototype
> 	of rescue command chainloader.

Please use correct punctuation.  Start your sentences with a
capital.  A better way of describing this would be:

 	* include/grub/i386/pc/loader.h (prototype_name): Deleted
 	prototype of rescue command chainloader.

> 	* loader/i386/pc/chainloader_normal.c: New file. Defines the
> 	command chainloader.

For comments and entries in the changelog start sentences with a
capital, end with a dot and add two spaces after the dot.  For
example:

/* This is a comment.  Blah blah blah.  Foo.  */

This is in the GCS.  The main reason we want this is because emacs
expects this when using auto-fill-mode.

> +/* common function for normal and rescue mode commands*/

See what I said about comments.

> +    grub_chainloader_cmd(args[0],flags);

Please use:
grub_chainloader_cmd (args[0], flags);

> +  grub_boot_dependency = 1; /* To be dependent on boot command
> +			       (don't let gcc optimize off this symbol) */

I think it is cleaner to move this comment to the line above this one.

> +  grub_register_command ("chainloader", chainloader_command, GRUB_COMMAND_FLAG_BOTH,
> +			 "chainloader [options] FILE", "Prepare to boot another boot loader", options);
> +}

Please don't use such long lines.  Many people use 80 character wide
terminals.

Thanks,
Marco



