Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gzhTz-0005jc-PM
	for mharc-grub-devel@gnu.org; Fri, 01 Mar 2019 07:41:43 -0500
Received: from eggs.gnu.org ([209.51.188.92]:48965)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gzhTv-0005AV-W2
	for grub-devel@gnu.org; Fri, 01 Mar 2019 07:41:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gzhEp-0002G0-1J
	for grub-devel@gnu.org; Fri, 01 Mar 2019 07:26:03 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:50394)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1gzhEo-0002FN-Rj
	for grub-devel@gnu.org; Fri, 01 Mar 2019 07:26:02 -0500
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1gzhEn-0003Lw-KZ; Fri, 01 Mar 2019 12:26:01 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1gzhEm-0007rB-SW; Fri, 01 Mar 2019 12:26:00 +0000
Date: Fri, 1 Mar 2019 12:26:00 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v2 1/1] Upgrade Gnulib; switch to bootstrap tool
Message-ID: <20190301122600.rh6m4vmpjsa4ny4d@riva.ucam.org>
References: <20190227100258.42vx2sbt4whznm6d@riva.ucam.org>
	<20190227100354.tz4lsk44pzkhoog6@riva.ucam.org>
	<20190301120726.3pfehbcsbncm7eqs@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190301120726.3pfehbcsbncm7eqs@tomti.i.net-space.pl>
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
X-List-Received-Date: Fri, 01 Mar 2019 12:41:41 -0000

On Fri, Mar 01, 2019 at 01:07:26PM +0100, Daniel Kiper wrote:
> But you forgot to update Autoconf and Automake required version in INSTALL
> file. If it is not a problem for you I will update it before pushing
> this patch.

Ah yes, good catch.  Yes, of course, please do.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

