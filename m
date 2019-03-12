Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h3gXY-0004x4-CC
	for mharc-grub-devel@gnu.org; Tue, 12 Mar 2019 08:29:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41323)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h3gXW-0004vM-Mb
	for grub-devel@gnu.org; Tue, 12 Mar 2019 08:29:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h3gXW-0005s1-06
	for grub-devel@gnu.org; Tue, 12 Mar 2019 08:29:50 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:49149)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1h3gXV-0005qG-On
	for grub-devel@gnu.org; Tue, 12 Mar 2019 08:29:49 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1h3gXU-0005fz-C7; Tue, 12 Mar 2019 12:29:48 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1h3gXT-0005JP-JR; Tue, 12 Mar 2019 12:29:47 +0000
Date: Tue, 12 Mar 2019 12:29:47 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, Steve McIntyre <93sam@debian.org>,
	Matthew Garrett <matthewgarrett@google.com>
Subject: Re: [PATCH 1/2] Add %X to grub_vsnprintf_real and friends
Message-ID: <20190312122947.ko556b6mav2rtnfm@riva.ucam.org>
References: <20190311150449.zs6rb54xqoknvrvb@riva.ucam.org>
	<20190311150519.htbwhyvguchvwh4d@riva.ucam.org>
	<20190312121909.babp2223ycjgslxt@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190312121909.babp2223ycjgslxt@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 12 Mar 2019 12:29:51 -0000

On Tue, Mar 12, 2019 at 01:19:09PM +0100, Daniel Kiper wrote:
> On Mon, Mar 11, 2019 at 03:05:19PM +0000, Colin Watson wrote:
> > This is needed for UEFI Boot* variables, which the standard says are
> > named using upper-case hexadecimal.
> 
> Missing SOB. I assume that I can add yours. If yes then
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Sorry, yes - please do.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

