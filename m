Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VekZy-0004WI-Fv
	for mharc-grub-devel@gnu.org; Fri, 08 Nov 2013 06:50:22 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35475)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1VekZq-0004VC-S8
	for grub-devel@gnu.org; Fri, 08 Nov 2013 06:50:21 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1VekZk-0006LY-UM
	for grub-devel@gnu.org; Fri, 08 Nov 2013 06:50:14 -0500
Received: from collab.rosalab.ru ([195.19.76.181]:49053)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1VekZk-0006KF-Lk
	for grub-devel@gnu.org; Fri, 08 Nov 2013 06:50:08 -0500
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id AEA9D29C27D;
	Fri,  8 Nov 2013 15:50:03 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id QUUbzPrKXix1; Fri,  8 Nov 2013 15:50:02 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [217.199.216.178])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 0FFCA29C13E;
	Fri,  8 Nov 2013 15:50:02 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org, legendary_bibo@hotmail.com
Subject: RE: Weird theme issue when using an image object
Date: Fri, 08 Nov 2013 15:50:03 +0400
Message-ID: <3773275.0AQmQGNYx7@icedphoenix>
User-Agent: KMail/4.10.5 (Linux/3.8.0-30-generic; KDE/4.10.5; x86_64; ; )
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="us-ascii"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 195.19.76.181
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
X-List-Received-Date: Fri, 08 Nov 2013 11:50:21 -0000

Fixed in the trunk.

The problem was about intersecting elements and their redraw.

Now we can use intersecting, overlaying etc elements, they will be correctly 
redrawn.

-- 
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru

