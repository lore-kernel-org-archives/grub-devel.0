Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ICbfo-0008Rc-CM
	for mharc-grub-devel@gnu.org; Sun, 22 Jul 2007 09:40:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1ICbfm-0008R2-Q9
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:40:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1ICbfl-0008QA-3V
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:40:34 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ICbfk-0008Q3-Pr
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:40:32 -0400
Received: from smtp-vbr9.xs4all.nl ([194.109.24.29])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1ICbfk-0000qY-8n
	for grub-devel@gnu.org; Sun, 22 Jul 2007 09:40:32 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr9.xs4all.nl (8.13.8/8.13.8) with ESMTP id l6MDeUQc089132
	for <grub-devel@gnu.org>; Sun, 22 Jul 2007 15:40:30 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <E1I3HtK-0002VE-0l@uruk.org>
Mail-Copies-To: mgerards@xs4all.nl
Date: Sun, 22 Jul 2007 15:42:04 +0200
In-Reply-To: <E1I3HtK-0002VE-0l@uruk.org> (Erich Boleyn's message of "Tue, 26
	Jun 2007 13:44:02 -0700")
Message-ID: <874pjwftcj.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: FreeBSD 4.6-4.9
Subject: Re: Contribute to GRUB 2 ?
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
X-List-Received-Date: Sun, 22 Jul 2007 13:40:35 -0000

Erich Boleyn <erich@uruk.org> writes:

Hi Erich,

> I've been becoming more interested (and having some more time) to look
> seriously into GRUB development again, and have been following the email
> list for a bit.  I've been working at AMD in CPU architecture/instruction
> set extensions and virtualization, but GRUB calls to me at times, in no
> small part because I still use it extensively in my work.

That would be really great!

> Many have done a bunch of work on GRUB 2 and before I annoy some people
> by coming in and commenting on things (my current pet item is the fact
> that there seem to be 2 different config files, one that requires pre-
> processing to make the other, which I kept away from like the plague in
> my old design...  ok, I guess I just made an annoying comment ;-), I
> thought I'd ask what some of the core developers think would be useful
> for me to contribute on...  or who I could talk to about some of the
> core GRUB architectural issues and how/if they are in the plan to be
> resolved, etc.

What do you mean by two configfiles?

Did you have a look at the wiki?  The best way to start is just
installing and add what you consider missing.

Most current issues are in how scripting should function and fix some
issues there.  The sparc port is far from complete.  For a full
overview, please have a look at the wiki.

--
Marco




