Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h6DF3-0003GK-Tb
	for mharc-grub-devel@gnu.org; Tue, 19 Mar 2019 07:49:13 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60776)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h6DF1-0003Fw-Mm
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:49:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h6DF1-0005lh-4e
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:49:11 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:50377)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1h6DF0-0005l0-Ql
	for grub-devel@gnu.org; Tue, 19 Mar 2019 07:49:11 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1h6DEv-0003Wu-SI; Tue, 19 Mar 2019 11:49:05 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1h6DEv-00043u-2L; Tue, 19 Mar 2019 11:49:05 +0000
Date: Tue, 19 Mar 2019 11:49:05 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Cc: alexander.burmashev@oracle.com, phcoder@gmail.com, grub-devel@gnu.org
Subject: Re: i386 emu build is broken
Message-ID: <20190319114904.wmjipvl4564p3o3g@riva.ucam.org>
References: <20190319110245.xlbr2dlu6ug5pvjy@tomti.i.net-space.pl>
	<20190319112720.bpsc3vo5xtqem5vz@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190319112720.bpsc3vo5xtqem5vz@tomti.i.net-space.pl>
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
X-List-Received-Date: Tue, 19 Mar 2019 11:49:13 -0000

On Tue, Mar 19, 2019 at 12:27:20PM +0100, Daniel Kiper wrote:
> Hmmm... Last week it built correctly. Do we use latest Gnulib from master?
> Should not we use specific tag/commit which works for us?

We already pin a particular commit.  See GNULIB_REVISION in
bootstrap.conf.  docs/grub-dev.texi explains what to do when you need to
upgrade that.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

