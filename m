Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aBxIV-00059L-7b
	for mharc-grub-devel@gnu.org; Wed, 23 Dec 2015 23:14:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1aBxIS-00058s-TI
	for grub-devel@gnu.org; Wed, 23 Dec 2015 23:14:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1aBxIP-0002aA-Mx
	for grub-devel@gnu.org; Wed, 23 Dec 2015 23:14:36 -0500
Received: from b.a.painless.aa.net.uk ([81.187.30.65]:60260)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1aBxIP-0002Zx-H8
	for grub-devel@gnu.org; Wed, 23 Dec 2015 23:14:33 -0500
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by a.painless.aa.net.uk with esmtps (TLSv1:AES128-SHA:128)
	(Exim 4.77) (envelope-from <cjwatson@ubuntu.com>)
	id 1aBxIF-0005fR-9P; Thu, 24 Dec 2015 04:14:30 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.84)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1aBxID-0006q9-Nt; Thu, 24 Dec 2015 04:14:21 +0000
Date: Thu, 24 Dec 2015 04:14:20 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: [PATCH] arm64: build with -mcmodel=large
Message-ID: <20151224041420.GA26276@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 81.187.30.65
Cc: Leif Lindholm <leif.lindholm@linaro.org>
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
X-List-Received-Date: Thu, 24 Dec 2015 04:14:37 -0000

This fixes a build failure with very current GCC versions, such as the one
in Ubuntu xenial.  Leif (or anyone with suitable arm64 systems), would you
mind testing that this doesn't break things?  I've tested that it builds
cleanly now, but I don't have a particularly convenient way to do any
run-time tests.

Colin Watson (1):
  arm64: build with -mcmodel=large

 configure.ac | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

-- 
2.6.4

