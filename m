Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C6Tqm-0007YY-Si
	for mharc-grub-devel@gnu.org; Sun, 12 Sep 2004 08:53:00 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C6Tqk-0007Wr-OU
	for grub-devel@gnu.org; Sun, 12 Sep 2004 08:52:58 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C6Tqi-0007WG-Qg
	for grub-devel@gnu.org; Sun, 12 Sep 2004 08:52:58 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C6Tqi-0007WD-Nx
	for grub-devel@gnu.org; Sun, 12 Sep 2004 08:52:56 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C6Tkt-0004TZ-IA
	for grub-devel@gnu.org; Sun, 12 Sep 2004 08:46:55 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 1F2748FFD
	for <grub-devel@gnu.org>; Sun, 12 Sep 2004 14:46:55 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 25137-09 for <grub-devel@gnu.org>;
	Sun, 12 Sep 2004 14:46:53 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 52C018FEB
	for <grub-devel@gnu.org>; Sun, 12 Sep 2004 14:46:53 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id B9E82C048
	for <grub-devel@gnu.org>; Sun, 12 Sep 2004 14:46:52 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Sun, 12 Sep 2004 12:46:52 +0000
In-Reply-To: <20040623115827.GA13787@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Wed, 23 Jun 2004 13:58:27 +0200")
Message-ID: <87hdq3zmbn.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: normal mode chainloader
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
X-List-Received-Date: Sun, 12 Sep 2004 12:52:58 -0000

ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:

> Okay, here is the patch without dependency symbol. (I hope it is GCS
> compliant now.)
>
> Changelog:
> 2004-06-21  Tomas Ebenlendr  <ebik@ucw.cz>
>
> 	Added normal mode command `chainloader' as module chain.mod,
> 	which depends on normal.mod and _chain.mod.
>
> 	* conf/i386-pc.rmk (pkgdata_MODULES): Add chain.mod
> 	(chain_mod_SOURCES, chain_mod_CFLAGS): New module.
> 	chain.mod is build from chainloader_normal.c
> 	* include/grub/i386/pc/chainloader.h: New file. Exports
> 	body of chainloader command.
> 	* include/grub/i386/pc/loader.h (grub_rescue_cmd_chainloader):
> 	Deleted prototype.
> 	* loader/i386/pc/chainloader.c (grub_rescue_cmd_chainloader):
> 	all but arguments parsing moved to ...
> 	(grub_chainloader_cmd): ... this.
> 	* loader/i386/pc/chainloader_normal.c: New file. Defines the
> 	command chainloader.

Because no one objected when I said I would commit the patch (and
Okuji told us a long time ago this is the right way), I have committed
this patch with some minor cleanups in the patch and changelog entry.
I am sorry I kept you waiting this long.

Later this week I will do the same as you did for the other loaders
(linux, initrd and multiboot).

Tomas, do you have any pending patches that still need to be applied?
I have the feeling I lost track of some.

Thanks,
Marco



