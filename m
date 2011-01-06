Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Papbb-0003c5-8B
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 08:10:15 -0500
Received: from [140.186.70.92] (port=34019 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PapbY-0003bg-K3
	for grub-devel@gnu.org; Thu, 06 Jan 2011 08:10:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PapbX-0004vy-CG
	for grub-devel@gnu.org; Thu, 06 Jan 2011 08:10:12 -0500
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:38621)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PapbX-0004vn-7b
	for grub-devel@gnu.org; Thu, 06 Jan 2011 08:10:11 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PapbU-0004Kq-NU
	for grub-devel@gnu.org; Thu, 06 Jan 2011 13:10:08 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1PapbT-0002uj-Px
	for grub-devel@gnu.org; Thu, 06 Jan 2011 13:10:07 +0000
Date: Thu, 6 Jan 2011 13:10:07 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20110106131007.GP15515@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: terminfo test regression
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
X-List-Received-Date: Thu, 06 Jan 2011 13:10:13 -0000

Hi Vladimir,

Your terminfo_cls change has regressed 'make check', because now all the
shell output has \e[H\e[J in front of it.  How do you want to go about
fixing that?  This looks plausible and passes the tests:

2011-01-06  Colin Watson  <cjwatson@ubuntu.com>

	* tests/util/grub-shell.in: Set serial terminfo type to `dumb', to
	avoid causing test failures by clearing the screen.

=== modified file 'tests/util/grub-shell.in'
--- tests/util/grub-shell.in	2010-12-23 11:51:18 +0000
+++ tests/util/grub-shell.in	2011-01-06 13:06:25 +0000
@@ -119,6 +119,7 @@ cat <<EOF >${cfgfile}
 grubshell=yes
 insmod serial
 serial
+terminfo serial dumb
 terminal_input serial
 terminal_output serial
 EOF

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

