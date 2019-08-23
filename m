Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1i17J6-0006tf-PV
	for mharc-grub-devel@gnu.org; Fri, 23 Aug 2019 07:00:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39983)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <cjwatson@ubuntu.com>) id 1i17J4-0006pJ-Mr
 for grub-devel@gnu.org; Fri, 23 Aug 2019 07:00:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <cjwatson@ubuntu.com>) id 1i17J3-0007uu-Ja
 for grub-devel@gnu.org; Fri, 23 Aug 2019 07:00:34 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:52967)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1i17J3-0007sl-Dk
 for grub-devel@gnu.org; Fri, 23 Aug 2019 07:00:33 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
 helo=riva.pelham.vpn.ucam.org)
 by youngberry.canonical.com with esmtpsa (TLS1.0:RSA_AES_256_CBC_SHA1:32)
 (Exim 4.76) (envelope-from <cjwatson@ubuntu.com>)
 id 1i17J1-0000Mo-BO; Fri, 23 Aug 2019 11:00:31 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
 by riva.pelham.vpn.ucam.org with esmtp (Exim 4.92)
 (envelope-from <cjwatson@ubuntu.com>)
 id 1i17J0-0001ue-Nv; Fri, 23 Aug 2019 12:00:30 +0100
Date: Fri, 23 Aug 2019 12:00:30 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Cc: Aaron Schaal <112358@gmx.net>, 935504-forwarded@bugs.debian.org
Subject: [PATCH] grub-mkconfig: Fix typo in --help output
Message-ID: <20190823110030.GE3829@riva.ucam.org>
References: <156655645176.3763.2912999334835138278.reportbug@server1.aaron-schaal.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <156655645176.3763.2912999334835138278.reportbug@server1.aaron-schaal.de>
User-Agent: Mutt/1.10.1 (2018-07-13)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 23 Aug 2019 11:00:35 -0000

The short form of "--version" that grub-mkconfig accepts is "-V", not
"-v".

Fixes Debian bug #935504.

Signed-off-by: Colin Watson <cjwatson@ubuntu.com>
---
 util/grub-mkconfig.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
index 9f477ff05..7660016b3 100644
--- a/util/grub-mkconfig.in
+++ b/util/grub-mkconfig.in
@@ -59,7 +59,7 @@ usage () {
     echo
     print_option_help "-o, --output=$(gettext FILE)" "$(gettext "output generated config to FILE [default=stdout]")"
     print_option_help "-h, --help" "$(gettext "print this message and exit")"
-    print_option_help "-v, --version" "$(gettext "print the version information and exit")"
+    print_option_help "-V, --version" "$(gettext "print the version information and exit")"
     echo
     gettext "Report bugs to <bug-grub@gnu.org>."; echo
 }
-- 
2.17.1

