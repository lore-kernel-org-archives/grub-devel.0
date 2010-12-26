Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PWxyX-0001EQ-1y
	for mharc-grub-devel@gnu.org; Sun, 26 Dec 2010 16:17:57 -0500
Received: from [140.186.70.92] (port=52881 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PWxyU-0001Dg-EZ
	for grub-devel@gnu.org; Sun, 26 Dec 2010 16:17:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ehem@m5p.com>) id 1PWxyT-0006Se-Bs
	for grub-devel@gnu.org; Sun, 26 Dec 2010 16:17:54 -0500
Received: from 207-172-210-101.c3-0.hdp-ubr1.sbo-hdp.ma.static.cable.rcn.com
	([207.172.210.101]:53766 helo=mailhost.m5p.com)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <ehem@m5p.com>)
	id 1PWxyT-0006SI-8Z
	for grub-devel@gnu.org; Sun, 26 Dec 2010 16:17:53 -0500
Received: from m5p.com (ssh.m5p.com [IPv6:2001:418:3fd::fb])
	by mailhost.m5p.com (8.14.3/8.14.3) with ESMTP id oBQLHlYe090694
	for <grub-devel@gnu.org>; Sun, 26 Dec 2010 16:17:52 -0500 (EST)
	(envelope-from ehem@m5p.com)
Received: (from ehem@localhost)
	by m5p.com (8.14.4/8.13.7/Submit) id oBQLHl6h072463
	for grub-devel@gnu.org; Sun, 26 Dec 2010 13:17:47 -0800 (PST)
Message-Id: <201012262117.oBQLHl6h072463@m5p.com>
In-Reply-To: <201012262115.oBQLFpQL072419@m5p.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Date: Sun, 26 Dec 2010 13:17:47 -0800 (PST)
Sender: ehem@m5p.com
From: ehem+grub@m5p.com
X-Mailer: ELM [version 2.4ME+ PL124d (25)]
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="ELM1293398267-72439-0_"
Content-Transfer-Encoding: 7bit
X-Scanned-By: MIMEDefang 2.67 on IPv6:2001:418:3fd::f7
X-Greylist: Sender IP whitelisted, not delayed by milter-greylist-4.0
	(mailhost.m5p.com [IPv6:2001:418:3fd::f7]);
	Sun, 26 Dec 2010 16:17:53 -0500 (EST)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Two Small Patches (x86 VolId & Sun Label Checking)
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 26 Dec 2010 21:17:55 -0000


--ELM1293398267-72439-0_
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset="US-ASCII"

>From: ehem+grub@m5p.com
> Take a look at the attached file, it is ment as a header for a 512KB
> image (`dd if=/dev/zero count=1023 2>/dev/null | cat sample /dev/stdin >
> full_sample`). The only reason it will be correctly detected as a
> SunOS-style disk label is that routine gets tried first, the MSDOS-style
> detection would take it as valid.

Erk, pressed return too early, see attached.


-- 
(\___(\___(\______          --=> 8-) EHM <=--          ______/)___/)___/)
 \BS (    |         EHeM@gremlin.m5p.com PGP F6B23DE0         |    )   /
  \_CS\   |  _____  -O #include <stddisclaimer.h> O-   _____  |   /  _/
2477\___\_|_/DC21 03A0 5D61 985B <-PGP-> F2BE 6526 ABD2 F6B2\_|_/___/3DE0



--ELM1293398267-72439-0_
Content-Transfer-Encoding: base64
Content-Type: application/octet-stream
Content-Disposition: attachment; filename=sample
Content-Description: 

BtRudXggY3lsIDEgYWx0IDIgaGQgMSBzZWMgMQAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAABAAAAAAAAAAAACACDAAAAgwAAAAUAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAABgDd7uAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA
AAAAAAAAAAAAAAAAAAAAAAAAAAAAFRgAAQAAAAAAAAABAAEAAgABAAEAAAAAAAAAAAAAAAAAAAAA
AAAAAQAAAAAAAAABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAANq+Vao=


--ELM1293398267-72439-0_--

