Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1C7bC6-0007Ax-ON
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2004 10:55:38 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1C7bC4-00078m-8N
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:55:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1C7bC3-00078Y-Gg
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:55:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1C7bC3-00078H-CD
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:55:35 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1C7b60-0001Ov-Qy
	for grub-devel@gnu.org; Wed, 15 Sep 2004 10:49:20 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id BC76BA0D9
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:44:18 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 07989-02 for <grub-devel@gnu.org>;
	Wed, 15 Sep 2004 16:44:14 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id B40BCA0D5
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:44:12 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 779E1C045
	for <grub-devel@gnu.org>; Wed, 15 Sep 2004 16:44:12 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <29337B5F-05EB-11D9-8F77-000A95A0560C@penguinppc.org>
	<873c1kri3q.fsf@marco.marco-g.com>
	<1095182110.16722.8.camel@localhost>
	<200409151138.19050.okuji@enbug.org>
	<7AD23C34-0722-11D9-9BF3-000A95A0560C@penguinppc.org>
	<20040915143713.GA15563@openbios.org>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 15 Sep 2004 14:44:14 +0000
In-Reply-To: <20040915143713.GA15563@openbios.org> (Stefan Reinauer's
	message of "Wed, 15 Sep 2004 16:37:13 +0200")
Message-ID: <87wtyvh9s1.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: [ppc patch] add "enter" command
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
X-List-Received-Date: Wed, 15 Sep 2004 14:55:36 -0000

Stefan Reinauer <stepan@openbios.org> writes:

> * Hollis Blanchard <hollis@penguinppc.org> [040915 16:21]:
>> Sure. However Marco pointed out that this should live in commands/ , 
>> and also should be a module... so I will resubmit later. I guess there 
>> should be a commands/powerpc/ieee1275 directory though, to allow 
>> multiple commands to implement "suspend" for different archs without 
>> conflicting?
>
> what about a generic commands/ieee1275 directory? These commands should
> be the same on all openfirmware based platforms, ie sparc, arm, ...

That sounds sane.  Perhaps things that currently are in
foo/powerpc/ieee1275 can be moved to foo/ieee1275.  When GRUB is
ported to the sparc this is one of the main things to take care of.

Thanks,
Marco




