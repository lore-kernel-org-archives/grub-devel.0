Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGeDc-0005HI-Ur
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2019 02:38:52 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeDa-0005H2-Fa
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:38:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeDX-0004aV-TY
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:38:50 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:35945)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1hGeDV-0004X8-Vn
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:38:47 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeDT-0007x8-Nt
	for grub-devel@gnu.org; Wed, 17 Apr 2019 06:38:43 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeDS-000534-NL
	for grub-devel@gnu.org; Wed, 17 Apr 2019 07:38:42 +0100
Date: Wed, 17 Apr 2019 07:38:42 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: GRUB fails to load kernel on linux-sparc64
Message-ID: <20190417063842.xobe7d3igodwibgt@riva.ucam.org>
References: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
	<29D460D6-FD5B-43ED-928A-8225056DB640@oracle.com>
	<3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
	<16d73b14-4279-3ba6-99b8-cd811fe10a45@slint.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <16d73b14-4279-3ba6-99b8-cd811fe10a45@slint.fr>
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
X-List-Received-Date: Wed, 17 Apr 2019 06:38:51 -0000

On Tue, Apr 16, 2019 at 09:51:07PM +0200, Didier Spaier wrote:
> On 16/04/2019 21:38, John Paul Adrian Glaubitz wrote:
> > That would indeed explain the problem. However, Debian's GRUB version
> > does support compressed kernels on sparc64. I wonder whether we have
> > a local modification that makes this possible.
> 
> Which makes me ask this OT question:
> with the release of GRUB 2.04, will Debian be able to get rid of the 136 patches currently applied in SID?

As is usual with new upstream releases, we'll be able to get rid of many
of them but not all.

> More generally will distributors be able get rid of the patches they apply?

Same answer.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

