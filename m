Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CrNTe-0005f2-LO
	for mharc-grub-devel@gnu.org; Wed, 19 Jan 2005 16:34:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CrNTc-0005e8-Pt
	for grub-devel@gnu.org; Wed, 19 Jan 2005 16:34:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CrNTb-0005dX-Vj
	for grub-devel@gnu.org; Wed, 19 Jan 2005 16:34:56 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CrNMJ-0003JJ-Na
	for grub-devel@gnu.org; Wed, 19 Jan 2005 16:27:24 -0500
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CrMvl-00006i-9D
	for grub-devel@gnu.org; Wed, 19 Jan 2005 15:59:57 -0500
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id 0EA423FE0; Wed, 19 Jan 2005 21:59:55 +0100 (CET)
Date: Wed, 19 Jan 2005 21:59:55 +0100
From: Tomas Ebenlendr <ebik@artax.karlin.mff.cuni.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20050119205955.GA30440@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1CpUhp-000IYX-00.grub-devel-bounces+serbinenko-vova=list-ru-gnu-org@mx11.mail.ru>
	<41ED6964.9010102@list.ru> <87oeflwp1n.fsf@marco.marco-g.com>
	<200501192104.41983.okuji@enbug.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200501192104.41983.okuji@enbug.org>
User-Agent: Mutt/1.5.6i
Subject: Re: Pre-alpha scripting engine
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
X-List-Received-Date: Wed, 19 Jan 2005 21:34:57 -0000

> So a scripting language should fit into the semantics of the 
> command-line interface. For example, Lisp is not acceptable, because it 
> is too difficult to use as a shell. I don't know if PHP-like syntax 
> fulfills this requirement, but I don't like it very much, because PHP 
> is really similar to Perl (which is known as a maker of write-only 
> code).
> 
> I'd like to hear others' opinions. I have been thinking this issue for 
> some years, but I still don't know a good answer.
> 
> Okuji

PHP-like thing (or embedding LUA language) seems good to me because it
can be very small (#lines, #bytes - binary). On the other hand
shell-like thing will know many people (but it will not be regular bash,
with command `[', sed, and arrays and many other things that are need, when
you want to write a complex script), so I don't know if the shell-like
language will not be confusing because of not exactly same as sh. I'm
woting for simple shell-like language as primal language, and for
modules with extended languages, that can `compute' more complicated
things. I.e. grub-commands are same for both, but in the extended
language you can simply use asociative arrays and other advanced tools,
that are not needed in standard (=simple) scenario.
-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2005.05180384323



