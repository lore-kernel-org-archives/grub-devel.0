Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHyFS-0004UF-1n
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 04:19:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHyFP-0004S5-Ab
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:19:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHyFM-0004RK-5k
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:19:46 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHyFL-0004RB-Ib
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:19:43 -0500
Received: from smtp-vbr12.xs4all.nl ([194.109.24.32])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JHyFL-000307-4i
	for grub-devel@gnu.org; Thu, 24 Jan 2008 04:19:43 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr12.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0O9JgWl020839
	for <grub-devel@gnu.org>; Thu, 24 Jan 2008 10:19:42 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1201161252.20596.95.camel@solid.paris.klabs.be>
	<87ir1jzkn9.fsf@xs4all.nl>
	<1201165138.20596.104.camel@solid.paris.klabs.be>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 24 Jan 2008 10:21:01 +0100
In-Reply-To: <1201165138.20596.104.camel@solid.paris.klabs.be> (Franklin
	PIAT's message of "Thu, 24 Jan 2008 09:58:58 +0100")
Message-ID: <871w87ziiq.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: menu's "default=saved" is need for hibernation on multi-os
	systems.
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
X-List-Received-Date: Thu, 24 Jan 2008 09:19:47 -0000

Franklin PIAT <fpiat@bigfoot.com> writes:

Hi,

> On Thu, 2008-01-24 at 09:35 +0100, Marco Gerards wrote:
>> Franklin PIAT <fpiat@bigfoot.com> writes:
>> > Grub2 doesn't seems to have a feature similar to grub1 "default=saved"
>> > in menu.lst, does it ?
>> 
>> Not yet, but we want it.  Do you want to work on this?
>
> I wish I could ;) I haven't written any C code for years.

Too bad.  If I just ask enough people, someone will eventually work on
this ;-)

Robert, do you know if Guillem is still willing to work on this?  I
thought you know him quite well, so I start asking you here.  He had
some code two years ago when I met him at FOSDEM.  IIRC the problem
was that we didn't have an elf.mod.  We do have this now.

> I'll stick to writing grub "manpages" or shell improvements.
> I think documentation is really needed today, in order to get a 
> wider adoption of grub2.
> ... that's why I'll come-up with a few more questions ;)

:-)

How about writing a manual just like GRUB Legacy has?  It would be
nice to have a good info manual that covers GRUB 2.  It's one of the
most important things that is missing.  And you do not need to know C
to write one :-)

--
Marco



