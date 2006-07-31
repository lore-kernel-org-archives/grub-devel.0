Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1G7gf2-0005V0-8l
	for mharc-grub-devel@gnu.org; Mon, 31 Jul 2006 18:54:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1G7gf0-0005UV-TX
	for grub-devel@gnu.org; Mon, 31 Jul 2006 18:54:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1G7gex-0005So-2W
	for grub-devel@gnu.org; Mon, 31 Jul 2006 18:54:54 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1G7gew-0005Si-Ry
	for grub-devel@gnu.org; Mon, 31 Jul 2006 18:54:50 -0400
Received: from [213.165.64.21] (helo=mail.gmx.net)
	by monty-python.gnu.org with smtp (Exim 4.52) id 1G7ghh-0002xH-IL
	for grub-devel@gnu.org; Mon, 31 Jul 2006 18:57:41 -0400
Received: (qmail invoked by alias); 31 Jul 2006 22:54:49 -0000
Received: from p508E7B47.dip.t-dialin.net (EHLO desktop) [80.142.123.71]
	by mail.gmx.net (mp031) with SMTP; 01 Aug 2006 00:54:49 +0200
X-Authenticated: #3886167
From: Sven Jaborek <sven.lug-dorsten@gmx.de>
To: grub-devel@gnu.org
X-Flags: 1001
X-GMX-UID: wL/9cGspTXs9NyQoWmQ59DFPRzdyMgPV
Content-Type: text/plain
Date: Tue, 01 Aug 2006 00:54:47 +0200
Message-Id: <1154386487.7285.21.camel@desktu>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.1 
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
Subject: static configuration flag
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
X-List-Received-Date: Mon, 31 Jul 2006 22:54:55 -0000

Hello grub devels,

i've got a question about grubs role in the security of a computer boot
up.

I recently learned that i can gather root-previlidges without a root
password on allmost every linux default installation out there. Just
pressing e and edit the kernel commands and add init=/bin/bash.
I also was told that the way to avoid this is a grub password.

Now, i think that the grub password is not a appropriate solution to the
problem, every user needs to know it and timeout is not possible.

Lets talk about a notebook, i dont want someone to get root-previledges
that easy. But i dont want to enter 2 oder 3 passwords on start up, i
believe the login screen is good enough for me.
Therefore i set the bios to only boot from hd and protect this with a
bios-setup password.
Then i would expect grub to have one or two features that i could not
find yet.
I call the first one "static configuration flag", the config should have
a flag that makes grubs menu static. I can boot all the systems with the
options in the menu.lst but not modify them. Just menu, not more.

The second one is "changes get password protected", as name says. I can
use the menu with the options in menu.lst, but editing them requires a
password.
I could even imagine setting a password as an option of every single
entry in grub, but not the default one.

Have i overlooked such features and they are allready there? Or are
there constraints that cause them to not be there?

regards, Sven Jaborek





