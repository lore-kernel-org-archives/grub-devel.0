Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7FXS-0000qg-Bj
	for mharc-grub-devel@gnu.org; Tue, 14 Sep 2004 11:48:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7FXQ-0000pq-CG
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:48:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7FXO-0000pE-S8
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:48:11 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7FXO-0000ox-Oh
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:48:10 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7FRg-00079c-Li
	for grub-devel@gnu.org; Tue, 14 Sep 2004 11:42:16 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id D6A4598D2
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:36:56 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 07066-03 for <grub-devel@gnu.org>;
	Tue, 14 Sep 2004 17:36:55 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 37AC298CC
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:36:55 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id E8012C045
	for <grub-devel@gnu.org>; Tue, 14 Sep 2004 17:36:54 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <7415032A-05F3-11D9-8F77-000A95A0560C@penguinppc.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Tue, 14 Sep 2004 15:36:56 +0000
In-Reply-To: <7415032A-05F3-11D9-8F77-000A95A0560C@penguinppc.org> (Hollis
	Blanchard's message of "Mon, 13 Sep 2004 21:11:56 -0500")
Message-ID: <87u0u0q2uf.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] trap on abort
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
X-List-Received-Date: Tue, 14 Sep 2004 15:48:12 -0000

Hollis Blanchard <hollis@penguinppc.org> writes:

> for (;;) is really only useful if one has a hardware debugger, which I
> do not. By executing a "trap" instruction, Open Firmware's exception
> handler is called and we have some limited debug ability, which is
> better than what we get from an infinite loop.

I agree.

> Similarly I think grub_stop() should call grub_ieee1275_exit(), but I
> omit that for now because we should also free up all the memory we've
> claimed first, and I don't have code for that yet.

Right.  I will add this to the TODO because it should not be
forgotten.

Thanks,
Marco

BTW, is it possible to send your patches inline?  That makes it easier
to comment on them when it is required.  Or did I ask you about this
already and forgot what you said? :/



