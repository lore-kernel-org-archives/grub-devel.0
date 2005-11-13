Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EbQUO-0005Rm-Sv
	for mharc-grub-devel@gnu.org; Sun, 13 Nov 2005 17:38:20 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EbQUO-0005Rh-3J
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:38:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EbQUF-0005RH-FZ
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:38:19 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EbQUF-0005RC-8c
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:38:11 -0500
Received: from [213.165.64.20] (helo=mail.gmx.net)
	by monty-python.gnu.org with smtp (Exim 4.34) id 1EbQUD-0003Dc-MG
	for grub-devel@gnu.org; Sun, 13 Nov 2005 17:38:10 -0500
Received: (qmail 24940 invoked by uid 0); 13 Nov 2005 22:38:05 -0000
Received: from 62.206.117.201 by www36.gmx.net with HTTP;
	Sun, 13 Nov 2005 23:38:05 +0100 (MET)
Date: Sun, 13 Nov 2005 23:38:05 +0100 (MET)
From: "Alita Friedrichsen" <x-alita@gmx.net>
To: The development of GRUB 2 <grub-devel@gnu.org>
MIME-Version: 1.0
References: <200511132226.20182.T.E.Baldwin99@members.leeds.ac.uk>
X-Priority: 3 (Normal)
X-Authenticated: #24363424
Message-ID: <19673.1131921485@www36.gmx.net>
X-Mailer: WWW-Mail 1.6 (Global Message Exchange)
X-Flags: 0001
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Subject: Re: Multiboot-compliant x84-64 Kernel?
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
X-List-Received-Date: Sun, 13 Nov 2005 22:38:20 -0000

Hallo Timothy!

> Your kernel will have to switch to 64 bit mode itself, if using GRUB
> Legacy.

Sure, but what is the best way to link the 64-Bit Code in to the 32-Bit ELF?
Or is it better to use a.out?

cu
Alita

-- 
Highspeed-Freiheit. Bei GMX supergünstig, z.B. GMX DSL_Cityflat,
DSL-Flatrate für nur 4,99 Euro/Monat*  http://www.gmx.net/de/go/dsl


