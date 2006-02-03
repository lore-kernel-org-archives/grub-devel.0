Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F4xwU-00063A-45
	for mharc-grub-devel@gnu.org; Fri, 03 Feb 2006 05:13:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F4xvS-0005BQ-G0
	for grub-devel@gnu.org; Fri, 03 Feb 2006 05:12:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F4xsh-0003y4-Ju
	for grub-devel@gnu.org; Fri, 03 Feb 2006 05:09:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F4xp6-0002mo-OC
	for grub-devel@gnu.org; Fri, 03 Feb 2006 05:05:49 -0500
Received: from [199.232.41.67] (helo=mx20.gnu.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA:32)
	(Exim 4.52) id 1F4xo5-0007qY-Vw
	for grub-devel@gnu.org; Fri, 03 Feb 2006 05:04:46 -0500
Received: from [194.109.24.30] (helo=smtp-vbr10.xs4all.nl)
	by mx20.gnu.org with esmtp (Exim 4.52) id 1F4xls-0001UZ-W8
	for grub-devel@gnu.org; Fri, 03 Feb 2006 05:02:29 -0500
Received: from webmail.xs4all.nl (dovemail9.xs4all.nl [194.109.26.11])
	by smtp-vbr10.xs4all.nl (8.13.3/8.13.3) with ESMTP id k13A2StC067187;
	Fri, 3 Feb 2006 11:02:28 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Received: from 130.89.8.85 (SquirrelMail authenticated user mgerards)
	by webmail.xs4all.nl with HTTP; Fri, 3 Feb 2006 11:02:28 +0100 (CET)
Message-ID: <15519.130.89.8.85.1138960948.squirrel@webmail.xs4all.nl>
In-Reply-To: <15465.208.253.125.2.1138923637.squirrel@www.raiford.org>
References: <15465.208.253.125.2.1138923637.squirrel@www.raiford.org>
Date: Fri, 3 Feb 2006 11:02:28 +0100 (CET)
From: "Marco Gerards" <mgerards@xs4all.nl>
To: "The development of GRUB 2" <grub-devel@gnu.org>
Cc: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.5
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
Content-Transfer-Encoding: 8bit
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Requirements for Grub2 PPC install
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
X-List-Received-Date: Fri, 03 Feb 2006 10:13:22 -0000

> I'm sorry for posting to the list, but I've had some trouble tracking down
> the answers I need..

Don't worry about that. :-)

> I've tried following the instructions on the Wiki for installing grub2/ppc
> on a clean, basic (working) Gentoo install with yaboot.  My partitions
> were set up as:

Did you use GRUB 2 CVS?

> When I tried to boot against it, I saw the initial Grub welcome message,
> but it immediately gave an error message.  I don't have the error message
> to show as I've rebuilt the machine with extra partitions this
> time.  I can now try dedicating one for /boot and possibly one for grub
> itself (running the grub-install seemed to insist on one).

Right, the reason for that is that the firmware can't load from ext2 (or
whatever you use). So you need a HFS+ partition as /boot (assuming you use
an apple).

> My question isn't so much why my original try failed, but what are the
> requirements for setting up grub2 on ppc's?  (req'd partitions,
> filesystems, sizes, initrd? etc.)  I'd appreciate if someone could work
> with me on setting this up offline.  Once I understand what is needed and
> can get it reliably installed, I will happily update the documentation to
> help the next guy (or gal).

You need to have a new world apple or a pegasos II. Otherwise it just has to
work. If it doesn't, please describe exactly what you did and which errors
you encountered. It can certainly be the case that you found a bug; GRUB 2
is still not used that much and it changes and evolves rapidly.

> Alternatively, is there a description of the layout of the grub2 code so I
> can follow the process myself to figure it out?  I'm a developer, but I'm
> having some difficulty figuring out the organization as I poke around.
> Would the documentation for grub legacy help?  Is there some general
> information floating around that I haven't found yet?

I will write something for the wiki this evening or tomorrow, if nothing
is there about the organisation of the code. Otherwise I'll point you to
the
right documents.

--
Marco




