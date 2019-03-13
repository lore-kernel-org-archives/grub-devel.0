Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h40sF-0000Mp-HD
	for mharc-grub-devel@gnu.org; Wed, 13 Mar 2019 06:12:35 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33576)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h40sC-0000Jl-74
	for grub-devel@gnu.org; Wed, 13 Mar 2019 06:12:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h40sB-0008GX-71
	for grub-devel@gnu.org; Wed, 13 Mar 2019 06:12:32 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:47460)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1h40sB-0008Fy-00
	for grub-devel@gnu.org; Wed, 13 Mar 2019 06:12:31 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1h40s8-0004q0-QH
	for grub-devel@gnu.org; Wed, 13 Mar 2019 10:12:29 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1h40s6-0003h9-Sa
	for grub-devel@gnu.org; Wed, 13 Mar 2019 10:12:26 +0000
Date: Wed, 13 Mar 2019 10:12:26 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] *** SUBJECT HERE ***
Message-ID: <20190313101226.i5cqrkbt2z3jdw5e@riva.ucam.org>
References: <20190311150449.zs6rb54xqoknvrvb@riva.ucam.org>
	<20190313095647.zjobjwimj2canlv5@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190313095647.zjobjwimj2canlv5@tomti.i.net-space.pl>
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
X-List-Received-Date: Wed, 13 Mar 2019 10:12:34 -0000

On Wed, Mar 13, 2019 at 10:56:47AM +0100, Daniel Kiper wrote:
> This looks like something for longer discussion. So, I am going to take
> the patchset after the release if you do not convince me that it should
> land in the GRUB 2.04.

While I think it's important and I expect to be applying some variation
of it to Debian for our upcoming release, it's also not in any way a new
issue, so I think it's more important to get more timely and frequent
GRUB releases happening than to push for this particular patch set to be
in 2.04.

> And I agree with Steve comments.

Yep - I'll deal with those soon and post a v2.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

