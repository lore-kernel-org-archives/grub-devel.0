Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1CAm3L-0005X0-DV
	for mharc-grub-devel@gnu.org; Fri, 24 Sep 2004 05:07:43 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1CAm3I-0005Vf-TZ
	for grub-devel@gnu.org; Fri, 24 Sep 2004 05:07:41 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1CAm3F-0005Uk-Nc
	for grub-devel@gnu.org; Fri, 24 Sep 2004 05:07:39 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1CAm3F-0005UA-GE
	for grub-devel@gnu.org; Fri, 24 Sep 2004 05:07:37 -0400
Received: from [145.74.66.11] (helo=mail-cn.han.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CAlx5-0000P1-LR
	for grub-devel@gnu.org; Fri, 24 Sep 2004 05:01:15 -0400
Received: from localhost (charlie.han.nl [145.74.66.9])
	by mail-cn.han.nl (Postfix) with ESMTP id 1FF2B85D5
	for <grub-devel@gnu.org>; Fri, 24 Sep 2004 11:01:15 +0200 (CEST)
Received: from mail-cn.han.nl ([145.74.66.11])
	by localhost (charlie.han.nl [145.74.66.9]) (amavisd-new, port 10024)
	with ESMTP id 29679-08 for <grub-devel@gnu.org>;
	Fri, 24 Sep 2004 11:01:13 +0200 (CEST)
Received: from mail1.han.nl (mail1.han.nl [145.74.103.11])
	by mail-cn.han.nl (Postfix) with ESMTP id 2FF018351
	for <grub-devel@gnu.org>; Fri, 24 Sep 2004 11:01:13 +0200 (CEST)
Received: from marco.marco-g.com (mgerards.xs4all.nl [82.92.27.129])
	by mail1.han.nl (Postfix) with ESMTP id D2B6CC046
	for <grub-devel@gnu.org>; Fri, 24 Sep 2004 11:01:12 +0200 (CEST)
Mail-Copies-To: metgerards@student.han.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200409231749.01954.lists@egidy.de>
	<20040923193027.GA20500@artax.karlin.mff.cuni.cz>
	<20040924020644.6c89aa25.jrydberg@night.trouble.net>
From: Marco Gerards <metgerards@student.han.nl>
Date: Fri, 24 Sep 2004 09:01:19 +0000
In-Reply-To: <20040924020644.6c89aa25.jrydberg@night.trouble.net> (Johan
	Rydberg's message of "Fri, 24 Sep 2004 02:06:44 +0200")
Message-ID: <87sm98kpls.fsf@marco.marco-g.com>
User-Agent: Gnus/5.1006 (Gnus v5.10.6) Emacs/21.3 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by amavisd-new@vscan-cn.han.nl
Subject: Re: booting another system from running linux (kexec)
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
X-List-Received-Date: Fri, 24 Sep 2004 09:07:41 -0000

Johan Rydberg <jrydberg@night.trouble.net> writes:

> Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz> wrote:
>
> : Scripting and dhcp are both issues that we want in grub2. [...]
>
> Have there been any discussion on how the scripting language will look
> like?  Will it be a simple language, specific to GRUB2, or will it
> some other language be re-used.

No, there was not much discussion about this.

> I would love to see a powerful scripting language, something like
> Scheme.  But I'm not sure how usefull it would be.  Scheme is a very
> simple, but yet powerful language that can very well be used for
> scripting.  I'm not sure, though, that it fits into the context of
> GRUB2.

IMHO something bash-like would be the best.  Everyone knows these kind
of languages.  And the config file will look a lot like the one of
GRUB Legacy.

That is the problem of scheme, most people don't know it.  For me it
is important that someone who wants a simple scripting feature don't
have to learn a completely new language.  I assume most uses of GRUB
are not programmers.

Thanks,
Marco





