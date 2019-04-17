Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hGeGY-0005qu-AN
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2019 02:41:54 -0400
Received: from eggs.gnu.org ([209.51.188.92]:34518)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeGW-0005qo-T3
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:41:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeGV-0008Fy-VO
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:41:52 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:35967)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1hGeGV-0008FA-OC
	for grub-devel@gnu.org; Wed, 17 Apr 2019 02:41:51 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeGU-00088c-Rh
	for grub-devel@gnu.org; Wed, 17 Apr 2019 06:41:50 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1hGeGT-0005AW-Vo
	for grub-devel@gnu.org; Wed, 17 Apr 2019 07:41:50 +0100
Date: Wed, 17 Apr 2019 07:41:49 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: GRUB fails to load kernel on linux-sparc64
Message-ID: <20190417064149.5onzvc4ickti2psp@riva.ucam.org>
References: <b8c6749b-acec-d290-72aa-1996e0d0d200@physik.fu-berlin.de>
	<29D460D6-FD5B-43ED-928A-8225056DB640@oracle.com>
	<3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3f93dee9-dcf9-407e-2d45-110f4371786b@physik.fu-berlin.de>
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
X-List-Received-Date: Wed, 17 Apr 2019 06:41:54 -0000

On Tue, Apr 16, 2019 at 09:38:34PM +0200, John Paul Adrian Glaubitz wrote:
> On 4/16/19 9:27 PM, Eric Snowberg wrote:
> >> @Eric: Does GRUB 2.04~rc1 work fine for you on sparc64?
> > 
> > I boot with an uncompressed kernel and do not see a problem. If I try with a compressed kernel I do see the error you have above.  But this is a known platform limitation: https://www.gnu.org/software/grub/manual/grub/grub.html#Platform-limitations
> 
> That would indeed explain the problem. However, Debian's GRUB version
> does support compressed kernels on sparc64. I wonder whether we have
> a local modification that makes this possible.

I'm not aware of anything specific; I think if it works it'll be a
matter of divergence between patch sets rather than an explicit patch to
make it work, if you see what I mean.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

