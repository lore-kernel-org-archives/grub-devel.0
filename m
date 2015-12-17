Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a9OgV-00049h-Dg
	for mharc-grub-devel@gnu.org; Wed, 16 Dec 2015 21:52:51 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58785)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <swl@freeode.co.uk>) id 1a9OgS-00048P-Tg
	for grub-devel@gnu.org; Wed, 16 Dec 2015 21:52:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <swl@freeode.co.uk>) id 1a9OgP-0003eC-Oa
	for grub-devel@gnu.org; Wed, 16 Dec 2015 21:52:48 -0500
Received: from mailscan7.extendcp.co.uk ([79.170.43.71]:47791
	helo=mailscan1.extendcp.co.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <swl@freeode.co.uk>) id 1a9OgP-0003e3-Ir
	for grub-devel@gnu.org; Wed, 16 Dec 2015 21:52:45 -0500
Received: from mailscanlb0.hi.local ([10.0.44.160] helo=mailscan6.hi.local)
	by mailscan-g66.hi.local with esmtp (Exim 4.80.1)
	(envelope-from <swl@freeode.co.uk>) id 1a9OgI-00010U-5o
	for grub-devel@gnu.org; Thu, 17 Dec 2015 02:52:38 +0000
Received: from mailscanlb0.hi.local ([10.0.44.160] helo=mail49.extendcp.co.uk)
	by mailscan6.hi.local with esmtps
	(UNKNOWN:DHE-RSA-AES256-GCM-SHA384:256) (Exim 4.80.1)
	(envelope-from <swl@freeode.co.uk>) id 1a9OgH-0008Mi-S7
	for grub-devel@gnu.org; Thu, 17 Dec 2015 02:52:38 +0000
Received: from cpc5-telf12-2-0-cust218.16-1.cable.virginm.net ([82.39.228.219]
	helo=z68) by mail49.extendcp.com with esmtpa (Exim 4.80.1)
	id 1a9OgH-0006JT-KI
	for grub-devel@gnu.org; Thu, 17 Dec 2015 02:52:37 +0000
Date: Thu, 17 Dec 2015 02:52:33 +0000
From: John Murphy <swl@freeode.co.uk>
To: grub-devel@gnu.org
Subject: Mouse support for just the wheel and left button.
Message-ID: <20151217025233.2fc91690@z68>
X-Mailer: Claws Mail 3.9.3 (GTK+ 2.24.23; i686-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authenticated-As: swl@freeode.co.uk
X-Extend-Src: mailout
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 79.170.43.71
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
X-List-Received-Date: Thu, 17 Dec 2015 02:52:49 -0000

Hello and thanks for Grub. I use it daily.

I've seen questions regarding mouse support, but the answers imply that an
on-screen pointer is requested. I would find it very useful to be able to
use the mouse scroll wheel (which is just two switch clicks if I understand
correctly) to move up and down between entries, and one click on the left
mouse button to emulate pressing Enter.

All that would seem necessary is for wheel up-button to do up arrow, wheel
down-button - down arrow and left-button - Enter.

I have my own reasons for wanting the feature, but, while searching for
information, I saw that some users are finding their USB keyboard isn't
supported and they may have found simple mouse button and wheel support
useful.

It could also help those who usually use on-screen keyboards like the
quite excellent OnBoard.

-- 
I've joined the list, so no need to CC, thanks.

