Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gyhdE-0008Ju-V2
	for mharc-grub-devel@gnu.org; Tue, 26 Feb 2019 13:39:08 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyhdD-0008Jk-8e
	for grub-devel@gnu.org; Tue, 26 Feb 2019 13:39:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyhdA-0003W6-Vq
	for grub-devel@gnu.org; Tue, 26 Feb 2019 13:39:07 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:40161)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1gyhd8-0003MD-V3
	for grub-devel@gnu.org; Tue, 26 Feb 2019 13:39:03 -0500
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyhd0-0006x6-PO
	for grub-devel@gnu.org; Tue, 26 Feb 2019 18:38:54 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1gyhd0-0007hV-6G
	for grub-devel@gnu.org; Tue, 26 Feb 2019 18:38:54 +0000
Date: Tue, 26 Feb 2019 18:38:54 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/1] Fix partition offset for EBR partitions on FreeBSD
Message-ID: <20190226183854.wsx24dmx4hyssjz2@riva.ucam.org>
References: <20190226151206.mumini7szkihgrvf@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190226151206.mumini7szkihgrvf@riva.ucam.org>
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
X-List-Received-Date: Tue, 26 Feb 2019 18:39:08 -0000

On Tue, Feb 26, 2019 at 03:12:06PM +0000, Colin Watson wrote:
> Here's a patch from James Clarke to fix a FreeBSD partition calculation
> bug, originally sent to https://bugs.debian.org/923253; I've only
> reformatted the commit message slightly.

I botched the commit message a bit.  I'll send a v2.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

