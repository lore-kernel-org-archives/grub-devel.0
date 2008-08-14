Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTXkO-0002zt-DW
	for mharc-grub-devel@gnu.org; Thu, 14 Aug 2008 03:59:52 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTXkL-0002zT-VN
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:59:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTXkI-0002yE-TY
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:59:49 -0400
Received: from [199.232.76.173] (port=60700 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTXkI-0002y7-Q4
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:59:46 -0400
Received: from smtp-vbr4.xs4all.nl ([194.109.24.24]:2619)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1KTXkI-0006TH-9Y
	for grub-devel@gnu.org; Thu, 14 Aug 2008 03:59:46 -0400
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr4.xs4all.nl (8.13.8/8.13.8) with ESMTP id m7E7xiCX095079
	for <grub-devel@gnu.org>; Thu, 14 Aug 2008 09:59:45 +0200 (CEST)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1218555015.1604.6.camel@fz.local> <87ljz1b6gc.fsf@xs4all.nl>
	<1218648926.9951.12.camel@fz.local> <87ljz021w9.fsf@xs4all.nl>
	<1218654844.10474.13.camel@fz.local> <87zlngyszj.fsf@xs4all.nl>
	<1218699584.4065.26.camel@fz.local>
Mail-Copies-To: mgerards@xs4all.nl
Date: Thu, 14 Aug 2008 10:03:27 +0200
In-Reply-To: <1218699584.4065.26.camel@fz.local> (Felix Zielcke's message of
	"Thu, 14 Aug 2008 09:39:44 +0200")
Message-ID: <87r68syqeo.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [RFC] change grub_print_error to use stderr for the utils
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
X-List-Received-Date: Thu, 14 Aug 2008 07:59:50 -0000

Felix Zielcke <fzielcke@z-51.de> writes:

> Am Donnerstag, den 14.08.2008, 09:07 +0200 schrieb Marco Gerards:
>
> Honourly I want that whole topic discussed with everyone who is
> subscribed here and not just with you Marco, but it's very kind that at
> least you reply :)

Hey, at least you get a reply.  I can't say the same about many topics
I start :P

>> Well, ok.  So thus we are indeed fixing a problem in Lenny inside
>> GRUB?  On IRC someone said this was *not* the case.  I am very
>> confused...
>
> Yeah sorry it is very confusing.
> I want (wanted ?) to have that problem _for_ lenny fixed.

And I do not want to compromise the code quality because of a release
schedule ;-)

> The problem (in current SVN without Bean's RAID rewrite, this won't be
> in lenny anway) is:
>
> As soon as real GRUB _sees_ one disk wich has a mdraid raid level 6 (or
> e.g. 10, it's not supported either) super block then it goes to rescue
> mode.
>
> First patch from me: <1218454936.4035.19.camel@fz.local>

[...]

Ah! ;-)

--
Marco



