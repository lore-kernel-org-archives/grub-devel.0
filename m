Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ddFTk-00049j-0u
	for mharc-grub-devel@gnu.org; Thu, 03 Aug 2017 08:43:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45479)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ddFTi-00049P-6h
	for grub-devel@gnu.org; Thu, 03 Aug 2017 08:43:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1ddFTe-00022k-Et
	for grub-devel@gnu.org; Thu, 03 Aug 2017 08:43:50 -0400
Received: from b-painless.mh.aa.net.uk ([81.187.30.52]:59259)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1ddFTe-00021J-9E
	for grub-devel@gnu.org; Thu, 03 Aug 2017 08:43:46 -0400
Received: from
	3.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.4.1.b.e.2.f.f.b.0.b.8.0.1.0.0.2.ip6.arpa
	([2001:8b0:bff2:eb14::3] helo=riva.pelham.vpn.ucam.org)
	by b-painless.mh.aa.net.uk with esmtps
	(TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256) (Exim 4.84_2)
	(envelope-from <cjwatson@ubuntu.com>) id 1ddFTd-0004B7-7e
	for grub-devel@gnu.org; Thu, 03 Aug 2017 13:43:45 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1ddFTY-0003pR-6v
	for grub-devel@gnu.org; Thu, 03 Aug 2017 13:43:40 +0100
Date: Thu, 3 Aug 2017 13:43:40 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: grub installer question
Message-ID: <20170803124340.nv7hqfqhx3b3ln2o@riva.ucam.org>
References: <CAHc9PUSCUrWi2OTa1YFRq4nFkATHcMfoGeP8rvvugHUYseTbug@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAHc9PUSCUrWi2OTa1YFRq4nFkATHcMfoGeP8rvvugHUYseTbug@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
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
X-List-Received-Date: Thu, 03 Aug 2017 12:43:51 -0000

On Tue, Aug 01, 2017 at 04:45:12PM +0430, faezeh dehghan wrote:
> I am a newie in grub and kernel development. I want to change the grub
> package (grub-installer(1.117+deb8u1))

grub-installer is part of the Debian installer, and is not part of GRUB.
Note that it is not the same as the grub-install program, which is part
of GRUB.

> and source so that it install modules like LVM instead of making
> modules and load them in grub shell after install. Is there any way of
> doing this ?

I think you first need to explain clearly exactly what your situation
is.

The intention of grub-install is that it generally works out which
modules GRUB needs to read files from /boot/grub/ and builds those into
the image automatically; further modules can then be loaded from
/boot/grub/ at run-time.  While it is possible to change this using the
--modules option to grub-install, you ought to first establish why you
need to do this, as it should generally be unnecessary.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

