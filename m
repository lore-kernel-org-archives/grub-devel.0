Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEkvW-0005K4-FR
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 07:29:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEkvU-0005GN-Bz
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:29:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEkvS-0005EF-So
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:29:55 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEkvS-0005E5-KU
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:29:54 -0500
Received: from smtp-vbr11.xs4all.nl ([194.109.24.31])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mgerards@xs4all.nl>) id 1JEkvR-0001sb-L8
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:29:54 -0500
Received: from localhost.localdomain (249-174.surfsnel.dsl.internl.net
	[145.99.174.249])
	by smtp-vbr11.xs4all.nl (8.13.8/8.13.8) with ESMTP id m0FCTqJ0083916
	for <grub-devel@gnu.org>; Tue, 15 Jan 2008 13:29:52 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
From: Marco Gerards <mgerards@xs4all.nl>
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20080113203041.GA25702@thorin>
Mail-Copies-To: mgerards@xs4all.nl
Date: Tue, 15 Jan 2008 13:30:48 +0100
In-Reply-To: <20080113203041.GA25702@thorin> (Robert Millan's message of "Sun, 
	13 Jan 2008 21:30:41 +0100")
Message-ID: <87lk6r1daf.fsf@xs4all.nl>
User-Agent: Gnus/5.110006 (No Gnus v0.6) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
X-detected-kernel: by monty-python.gnu.org: FreeBSD 4.6-4.9
Subject: Re: [PATCH] fix endianess in IEEE-1275 integer properties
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
X-List-Received-Date: Tue, 15 Jan 2008 12:29:56 -0000

Robert Millan <rmh@aybabtu.com> writes:

> Integer properties are always in big endian.  This (incomplete) patch is my
> suggested approach to deal with this.  I'd like to receive input about it
> before I complete it (checking all calls to grub_ieee1275_get_property
> through GRUB and replacing with grub_ieee1275_get_integer_property when
> appropiate).

It looks fine to me.  The Changelog entry is still missing.

> Again, some testing on Apple/IBM/Genesi hardware would be nice.

All my PPC boxes do not like themselves.  One died and the other also
has some problems... :-/

--
Marco



