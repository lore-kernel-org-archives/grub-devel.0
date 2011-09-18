Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1R5EWN-0004jQ-67
	for mharc-grub-devel@gnu.org; Sun, 18 Sep 2011 06:22:47 -0400
Received: from eggs.gnu.org ([140.186.70.92]:33508)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <myLC@gmx.net>) id 1R5EWJ-0004eD-Rq
	for grub-devel@gnu.org; Sun, 18 Sep 2011 06:22:44 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <myLC@gmx.net>) id 1R5EWI-0003D1-SU
	for grub-devel@gnu.org; Sun, 18 Sep 2011 06:22:43 -0400
Received: from mailout-de.gmx.net ([213.165.64.23]:43182)
	by eggs.gnu.org with smtp (Exim 4.71) (envelope-from <myLC@gmx.net>)
	id 1R5EWI-0003Bg-DA
	for grub-devel@gnu.org; Sun, 18 Sep 2011 06:22:42 -0400
Received: (qmail invoked by alias); 18 Sep 2011 10:22:40 -0000
Received: from dslb-088-070-026-074.pools.arcor-ip.net (EHLO [192.168.2.155])
	[88.70.26.74]
	by mail.gmx.net (mp043) with SMTP; 18 Sep 2011 12:22:40 +0200
X-Authenticated: #461679
X-Provags-ID: V01U2FsdGVkX1+zprlTD7WzggVyAHC4qmVrzrhhnxuKYlWQdtRA12
	NOBmrWpMLOkIzr
Message-ID: <4E75C66F.3040105@gmx.net>
Date: Sun, 18 Sep 2011 12:22:39 +0200
From: "myLC@gmx.net" <myLC@gmx.net>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.21) Gecko/20110831 Mnenhy/0.8.0 Thunderbird/3.1.13
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: GRUB2 module for detecting OS in suspension?
X-Enigmail-Version: 1.1.2
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Y-GMX-Trusted: 0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 213.165.64.23
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 18 Sep 2011 10:22:44 -0000


Dear developers,


is there any planning for letting GRUB2 detect operating
systems in suspension (suspend to disk)?
I think this task should be delegated to GRUB and not to
some shell script which alters the configuration files.
Upon detection GRUB could boot the suspended system
automatically without prompting (as most users would want
it). It should also warn if there is more than one suspended
system (which could be dangerous).

So far I have seen no solution for a happy coexistence of
Linux and Windows. If both have access to the other's file-
system and suspend to disk is being used one can run into a
pile of **** if accidentally booting the wrong OS...


Keep up the good work,
                             LC (myLC@gmx.net)



