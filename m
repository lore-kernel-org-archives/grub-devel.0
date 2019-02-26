Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gyeP1-0000Ak-7b
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2019 10:12:15 -0500
Received: from eggs.gnu.org ([209.51.188.92]:39566)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyeOy-00008p-Ic
	for grub-devel@gnu.org; Tue, 26 Feb 2019 10:12:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyeOw-0004Av-RC
	for grub-devel@gnu.org; Tue, 26 Feb 2019 10:12:12 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:35622)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1gyeOw-00047U-GB
	for grub-devel@gnu.org; Tue, 26 Feb 2019 10:12:10 -0500
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyeOt-0004Vd-Bb
	for grub-devel@gnu.org; Tue, 26 Feb 2019 15:12:07 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyeOs-0000df-Et
	for grub-devel@gnu.org; Tue, 26 Feb 2019 15:12:06 +0000
Date: Tue, 26 Feb 2019 15:12:06 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: [PATCH 0/1] Fix partition offset for EBR partitions on FreeBSD
Message-ID: <20190226151206.mumini7szkihgrvf@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 91.189.89.112
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 26 Feb 2019 15:12:13 -0000

Here's a patch from James Clarke to fix a FreeBSD partition calculation
bug, originally sent to https://bugs.debian.org/923253; I've only
reformatted the commit message slightly.

James Clarke (1):
  Fix partition offset for EBR partitions on FreeBSD

 grub-core/osdep/freebsd/getroot.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

-- 
2.20.1

