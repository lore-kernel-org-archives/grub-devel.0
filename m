Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ubske-00088T-7N
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 09:25:16 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37419)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UbskX-0007vZ-AB
	for grub-devel@gnu.org; Mon, 13 May 2013 09:25:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UbskO-0001Pr-Kg
	for grub-devel@gnu.org; Mon, 13 May 2013 09:25:09 -0400
Received: from collab.rosalab.ru ([195.19.76.181]:37825)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <vladimir.testov@rosalab.ru>) id 1UbskO-0001Pn-Dn
	for grub-devel@gnu.org; Mon, 13 May 2013 09:25:00 -0400
Received: from localhost (localhost.localdomain [127.0.0.1])
	by collab.rosalab.ru (Postfix) with ESMTP id BDFCC29C233
	for <grub-devel@gnu.org>; Mon, 13 May 2013 17:24:59 +0400 (MSK)
X-Virus-Scanned: amavisd-new at rosalab.ru
Received: from collab.rosalab.ru ([127.0.0.1])
	by localhost (collab.rosalab.ru [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id xRenbeu1XDAX for <grub-devel@gnu.org>;
	Mon, 13 May 2013 17:24:59 +0400 (MSK)
Received: from icedphoenix.localnet (unknown [217.199.216.178])
	by collab.rosalab.ru (Postfix) with ESMTPSA id 7B1BB29C231
	for <grub-devel@gnu.org>; Mon, 13 May 2013 17:24:59 +0400 (MSK)
From: Vladimir Testov <vladimir.testov@rosalab.ru>
To: grub-devel@gnu.org
Subject: please fix typo in the changelog
Date: Mon, 13 May 2013 17:24:58 +0400
Message-ID: <2078710.n9kWfv2t7O@icedphoenix>
User-Agent: KMail/4.10.2 (Linux/3.8.0-19-generic; KDE/4.10.2; x86_64; ; )
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="iso-8859-1"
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
X-List-Received-Date: Mon, 13 May 2013 13:25:14 -0000

2013-04-29  Vladimir Testov <vladimir.testov@rosalab.ru>

        * grub-core/gfxmenu/circular_progress.c: Set start_angle in deg=
rees
        with syntax "XXX deg"/"XXX =B0".

should be gui_circular_progress.c (not circular_progress.c)

--=20
With best regards,
_______________________________
Vladimir Testov, ROSA Laboratory.
www.rosalab.ru

