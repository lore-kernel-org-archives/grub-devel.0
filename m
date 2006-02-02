Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F4nmS-00049Q-Gq
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2006 18:22:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F4nmQ-00048o-Br
	for grub-devel@gnu.org; Thu, 02 Feb 2006 18:22:22 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F4nmO-00047a-HK
	for grub-devel@gnu.org; Thu, 02 Feb 2006 18:22:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F4nmO-00047N-A8
	for grub-devel@gnu.org; Thu, 02 Feb 2006 18:22:20 -0500
Received: from [66.111.43.50] (helo=ns2.zorus.com)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.52) id 1F4nlI-0005Ob-Lv
	for grub-devel@gnu.org; Thu, 02 Feb 2006 18:21:12 -0500
Received: (from apache@localhost)
	by ns2.zorus.com (8.11.6/8.11.6) id k12NebP17188;
	Thu, 2 Feb 2006 18:40:37 -0500
X-Authentication-Warning: ns2.zorus.com: apache set sender to jon@raiford.org
	using -f
Received: from mauve.labware.com ([208.253.125.2])
	(SquirrelMail authenticated user jon@raiford.org)
	by www.raiford.org with HTTP; Thu, 2 Feb 2006 18:40:37 -0500 (EST)
Message-ID: <15465.208.253.125.2.1138923637.squirrel@www.raiford.org>
Date: Thu, 2 Feb 2006 18:40:37 -0500 (EST)
From: jon@raiford.org
To: grub-devel@gnu.org
User-Agent: SquirrelMail/1.4.0-1.7.ct
MIME-Version: 1.0
Content-Type: text/plain;charset=iso-8859-1
X-Priority: 3
Importance: Normal
Subject: Requirements for Grub2 PPC install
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
X-List-Received-Date: Thu, 02 Feb 2006 23:22:22 -0000

I'm sorry for posting to the list, but I've had some trouble tracking down
the answers I need..

I've tried following the instructions on the Wiki for installing grub2/ppc
on a clean, basic (working) Gentoo install with yaboot.  My partitions
were set up as:

p1: Apple partition map
p2: Apple bootloader
p3: 512MB Swap
p4: 40GB ext3 as /

When I tried to boot against it, I saw the initial Grub welcome message,
but it immediately gave an error message.  I don't have the error message
to show as I've rebuilt the machine with extra partitions this
time.  I can now try dedicating one for /boot and possibly one for grub
itself (running the grub-install seemed to insist on one).

My question isn't so much why my original try failed, but what are the
requirements for setting up grub2 on ppc's?  (req'd partitions,
filesystems, sizes, initrd? etc.)  I'd appreciate if someone could work
with me on setting this up offline.  Once I understand what is needed and
can get it reliably installed, I will happily update the documentation to
help the next guy (or gal).

Alternatively, is there a description of the layout of the grub2 code so I
can follow the process myself to figure it out?  I'm a developer, but I'm
having some difficulty figuring out the organization as I poke around.
Would the documentation for grub legacy help?  Is there some general
information floating around that I haven't found yet?

Thanks.. (and sorry again for the noob questions)

Jon



