Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAEsE-0006co-Nf
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2004 17:42:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAEsB-0006cG-Qp
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:41:59 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAEs8-0006bs-7G
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:41:59 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAEs8-0006bi-4Z
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:41:56 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAElp-0000zt-Dd
	for grub-devel@gnu.org; Wed, 22 Sep 2004 17:35:25 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id EAE3C8467
	for <grub-devel@gnu.org>; Wed, 22 Sep 2004 23:35:24 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 06354-08 for <grub-devel@gnu.org>;
	Wed, 22 Sep 2004 23:35:23 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 6194C8454
	for <grub-devel@gnu.org>; Wed, 22 Sep 2004 23:35:23 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id 23518C045
	for <grub-devel@gnu.org>; Wed, 22 Sep 2004 23:35:23 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20040922204335.GA13571@artax.karlin.mff.cuni.cz>
	<20040922232541.1548e7ee.jrydberg@night.trouble.net>
From: Marco Gerards <metgerards@student.han.nl>
Date: Wed, 22 Sep 2004 21:35:29 +0000
In-Reply-To: <20040922232541.1548e7ee.jrydberg@night.trouble.net> (Johan
	Rydberg's message of "Wed, 22 Sep 2004 23:25:41 +0200")
Message-ID: <87pt4em1ge.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: hostfs patch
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
X-List-Received-Date: Wed, 22 Sep 2004 21:42:00 -0000

Johan Rydberg <jrydberg@night.trouble.net> writes:

> Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> wrote:
>
> : So here is the promised hosfs patch.
>
> One idea: What about adding support from hostfs to, say Bochs, or 
> a PCC simulator? Then you can run GRUB in its "correct" environment,
> and still access the host file system.

That would be really nice and not too hard to do, I guess.

In that case it should be possible to access fakedisk from outside
grub-emu in some cases.

--
Marco



