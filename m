Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CGjqn-0007Tr-S8
	for mharc-grub-devel@gnu.org; Sun, 10 Oct 2004 15:59:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CGjql-0007RE-N3
	for grub-devel@gnu.org; Sun, 10 Oct 2004 15:59:23 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CGjqk-0007QS-Jj
	for grub-devel@gnu.org; Sun, 10 Oct 2004 15:59:23 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CGjqk-0007Ps-Cy
	for grub-devel@gnu.org; Sun, 10 Oct 2004 15:59:22 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CGjiz-0004C7-Ln
	for grub-devel@gnu.org; Sun, 10 Oct 2004 15:51:21 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 703A9A5AE
	for <grub-devel@gnu.org>; Sun, 10 Oct 2004 21:11:20 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 24346-07 for <grub-devel@gnu.org>;
	Sun, 10 Oct 2004 21:11:18 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id ABD9DA5A7
	for <grub-devel@gnu.org>; Sun, 10 Oct 2004 21:11:18 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 72C80C046
	for <grub-devel@gnu.org>; Sun, 10 Oct 2004 21:11:18 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <Pine.LNX.4.44.0410101348580.15447-100000@localhost.localdomain>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 10 Oct 2004 19:11:34 +0000
In-Reply-To: <Pine.LNX.4.44.0410101348580.15447-100000@localhost.localdomain>
	(Hollis
	Blanchard's message of "Sun, 10 Oct 2004 13:54:35 -0500 (CDT)")
Message-ID: <87lleeie1l.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] grub_ieee1275_claim error checking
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
X-List-Received-Date: Sun, 10 Oct 2004 19:59:24 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> Calling "claim" could fail in two different ways:
> 1) the "claim" word did not exist
> 2) the address range overlapped with an existing claim
>
> Right now grub_ieee1275_claim just checks for condition 1, leaving it up
> to callers to check condition 2. (The only current caller,
> grub_load_linux, does not in fact check condition 2.) This is a bit
> awkward, so I think both checks should be done here. Ok?

You are right.  The error checking is far from perfect in the PPC port.

> 2004-10-10  Hollis Blanchard  hollis@penguinppc.org
>
> 	* boot/powerpc/ieee1275/ieee1275.c (grub_ieee1275_claim):
> 	return -1 if args.base was -1.

Please start a sentence with a capital letter, "Return" in this case.
If you have multiple sentences put two spaces in between.  This is
what is in the GCS about this:

"Please put two spaces after the end of a sentence in your comments,
 so that the Emacs sentence commands will work.  Also, please write
 complete sentences and capitalize the first word.  If a lower-case
 identifier comes at the beginning of a sentence, don't capitalize it!
 Changing the spelling makes it a different identifier.  If you don't
 like starting a sentence with a lower case letter, write the sentence
 differently (e.g., "The identifier lower-case is ...")."

Here comments are discussed, but the same is true for Changelog entries.

Thanks,
Marco



