Received: from mailman by lists.gnu.org with archive (Exim 4.33)
	id 1BdXla-0004E6-KT
	for mharc-grub-devel@gnu.org; Thu, 24 Jun 2004 13:12:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.33)
	id 1BdXlZ-0004Dt-EA
	for grub-devel@gnu.org; Thu, 24 Jun 2004 13:12:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.33)
	id 1BdXlY-0004Dh-Lb
	for grub-devel@gnu.org; Thu, 24 Jun 2004 13:12:01 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.33) id 1BdXlY-0004De-Id
	for grub-devel@gnu.org; Thu, 24 Jun 2004 13:12:00 -0400
Received: from [195.113.31.125] (helo=artax.karlin.mff.cuni.cz)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1BdXk6-0001bL-LQ
	for grub-devel@gnu.org; Thu, 24 Jun 2004 13:10:30 -0400
Received: by artax.karlin.mff.cuni.cz (Postfix, from userid 17122)
	id C56E74230; Thu, 24 Jun 2004 19:10:29 +0200 (CEST)
Date: Thu, 24 Jun 2004 19:10:29 +0200
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20040624171029.GA19940@artax.karlin.mff.cuni.cz>
Mail-Followup-To: The development of GRUB 2 <grub-devel@gnu.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.6i
From: ebik@artax.karlin.mff.cuni.cz (Tomas Ebenlendr)
Subject: Documentation.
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
X-List-Received-Date: Thu, 24 Jun 2004 17:12:01 -0000


I think that there is terribly missing a documentation of grub
internals. I want to write documentation at least for parts which I'm
patching. Otherwise everyone who wants to hack for grub:
    a) slowly figures out how things are workinkg.
    b) hacks in way which _he_ supposes to be consistent with other
    parts.
This can be fixed by documentation. Programmer then can read apropriate
part of documentation and learn how things are _intended_ to be.

So here is the question: what format? (and what names?).

I'm used on doxygen, but I think it is piece of crap (because text
processing shouln't be written in C).

It can be plain text (it is only for programmer's), but there should be
written how grub works (and is intended to work), so programmer can
easily figure out what he wants to patch.


-- 
                                 Tomas 'ebi' Ebenlendr
                                 http://get.to/ebik
                                 PF 2004.48028928861



