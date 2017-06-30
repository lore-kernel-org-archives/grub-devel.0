Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dQvNR-0001jv-6k
	for mharc-grub-devel@gnu.org; Fri, 30 Jun 2017 08:50:25 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38852)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1dQvNL-0001jm-CB
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:50:24 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@debian.org>) id 1dQvNG-0003CU-Mr
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:50:19 -0400
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:44655)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <cjwatson@debian.org>) id 1dQvNG-0003At-GN
	for grub-devel@gnu.org; Fri, 30 Jun 2017 08:50:14 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.84_2)
	(envelope-from <cjwatson@debian.org>)
	id 1dQvNB-0006pA-B2; Fri, 30 Jun 2017 13:50:13 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@debian.org>)
	id 1dQvN4-0001g7-BY; Fri, 30 Jun 2017 13:50:02 +0100
Date: Fri, 30 Jun 2017 13:50:02 +0100
From: Colin Watson <cjwatson@debian.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: 866603-forwarded@bugs.debian.org,
	Thorsten =?utf-8?B?VMO8bGxtYW5u?= <tuellmann@kit.edu>
Subject: Re: [tuellmann@kit.edu: Bug#866603: grub-common: enabling
	metadata_csum_seed feature on ext4 renders system unbootable]
Message-ID: <20170630125002.tmmx77tzcdtng5xs@riva.ucam.org>
References: <20170630123349.24if2itj43sw7wpr@riva.ucam.org>
	<CAEaD8JPFj-CwM9MxVgqvBpdMw-_LxRr6v9KFH7fqUTmpq2y9_A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JPFj-CwM9MxVgqvBpdMw-_LxRr6v9KFH7fqUTmpq2y9_A@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Painless-Spam-Score: 0.6
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 81.187.30.52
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
X-List-Received-Date: Fri, 30 Jun 2017 12:50:24 -0000

On Fri, Jun 30, 2017 at 12:43:02PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> пт, 30 июн. 2017 г., 14:38 Colin Watson <cjwatson@debian.org>:
> > Could we possibly just ignore this feature for GRUB?  For better or
> > worse we don't implement metadata checksumming, and we're only doing
> > read-only access, so I think it would be reasonably safe to ignore
> > metadata_csum_seed since we wouldn't do anything with it anyway.
> 
> Is it incompat rather than ro_compat? If so, why?

It's incompat, and I don't know.  Maybe it's incompat but only if you
implement metadata_csum (which would make sense).

-- 
Colin Watson                                       [cjwatson@debian.org]

