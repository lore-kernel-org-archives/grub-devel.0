Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BdBZm-0003Pn-Gz
	for mharc-grub-devel@gnu.org; Wed, 23 Jun 2004 13:30:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BdBZk-0003Ph-8x
	for grub-devel@gnu.org; Wed, 23 Jun 2004 13:30:21 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BdBZh-0003PU-CX
	for grub-devel@gnu.org; Wed, 23 Jun 2004 13:30:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BdBZh-0003PR-7z
	for grub-devel@gnu.org; Wed, 23 Jun 2004 13:30:17 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BdBXl-000561-UM
	for grub-devel@gnu.org; Wed, 23 Jun 2004 13:28:18 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 61CD185D0
	for <grub-devel@gnu.org>; Wed, 23 Jun 2004 19:28:17 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 29765-08 for <grub-devel@gnu.org>;
	Wed, 23 Jun 2004 19:28:15 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 25D1E8B83
	for <grub-devel@gnu.org>; Wed, 23 Jun 2004 18:49:14 +0200 (CEST)
Received: from marco.marco-g.com (a82-92-27-129.adsl.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 22AF7C046
	for <grub-devel@gnu.org>; Wed, 23 Jun 2004 17:49:13 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040621180005.GA11079@artax.karlin.mff.cuni.cz>
	<87u0x4c6hq.fsf@marco.marco-g.com>
	<20040622114156.GB21527@artax.karlin.mff.cuni.cz>
	<874qp3wda0.fsf@marco.marco-g.com>
	<20040623115827.GA13787@artax.karlin.mff.cuni.cz>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 23 Jun 2004 18:49:17 +0200
In-Reply-To: <20040623115827.GA13787@artax.karlin.mff.cuni.cz> (Tomas
	Ebenlendr's message of "Wed, 23 Jun 2004 13:58:27 +0200")
Message-ID: <87hdt2cj8y.fsf@marco.marco-g.com>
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
X-List-Received-Date: Wed, 23 Jun 2004 17:30:21 -0000

ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr) writes:

> Okay, here is the patch without dependency symbol. (I hope it is GCS
> compliant now.)

Great.

I have still some questions about the patch.  How do both loaders
(that is both in normal mode and rescue mode) find the generic
chainloader?  If I understand it correctly, the chain.mod depends on
_chain.mod, but how does this work?

Does it load _normal.mod and use those symbols?  Or does it really
share the code? (so there is not dependency on the rescue mode
chainloader at all, even when it is not part of core.mod).

Perhaps it would be better to just use one sourcecode file,
chainloader.c, like this:

#ifdef GRUB_NORMAL_MODE
  the normalmode code
#else
  rescue mode code
#endif

And just put -DGRUB_NORMAL_MODE in the CFLAGS when compiling the
normal mode module.  That will make it possible to use one sourcefile
for both modes.

Perhaps I just misunderstood your patch, if that is the case, please
tell me.  Next time I try to read your entire patch a bit earlier.
Same for the other patches, I try to apply them (after cleaning them
up a bit) this weekend.  Now I am still busy with school, it is taking
longer than I have expected.  I hope you understand.

Thanks,
Marco



