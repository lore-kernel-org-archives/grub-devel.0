Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKuoz-000431-Uf
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2010 10:30:18 -0500
Received: from [140.186.70.92] (port=48497 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKuod-0003qi-NM
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:30:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PKuoR-0003T6-M4
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:29:55 -0500
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:46347)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PKuoR-0003Sg-Bt
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:29:43 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PKuoM-0001Cl-Cq
	for grub-devel@gnu.org; Tue, 23 Nov 2010 15:29:38 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PKuoL-0004Yb-00; Tue, 23 Nov 2010 15:29:37 +0000
Date: Tue, 23 Nov 2010 15:29:37 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20101123152936.GF21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: ACPI halt failures in tests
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
X-List-Received-Date: Tue, 23 Nov 2010 15:30:16 -0000

I occasionally get "ACPI shutdown failed" in qemu during tests.  Since
this is printed with grub_printf rather than with grub_dprintf or
whatever, it shows up in the test output and causes tests to fail.  It
only fails some of the time on my system (less than half).  I've tried
to insert 'set debug=acpi' into the grub-shell test setup, but it
stubbornly succeeds when I do that, so I'm not really sure what else to
try.

The system seems to shut down happily anyway, presumably because it goes
on to try other boot methods.  Should we maybe downgrade this to a debug
message?

I've only seen this on Ubuntu, not on Debian, but I have no idea what's
different about our qemu packaging.

2010-11-23  Colin Watson  <cjwatson@ubuntu.com>

	* grub-core/commands/acpihalt.c (grub_acpi_halt): Downgrade "ACPI
	shutdown failed" to a debug message, since it can cause spurious
	test failures.

=== modified file 'grub-core/commands/acpihalt.c'
--- grub-core/commands/acpihalt.c	2010-10-16 18:01:30 +0000
+++ grub-core/commands/acpihalt.c	2010-11-23 15:27:41 +0000
@@ -324,6 +324,6 @@ grub_acpi_halt (void)
 	}
     }
 
-  grub_printf ("ACPI shutdown failed\n");
+  grub_dprintf ("acpi", "ACPI shutdown failed\n");
 }
 #endif

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

