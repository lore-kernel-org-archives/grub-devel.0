Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h7U9T-0004CF-6n
	for mharc-grub-devel@gnu.org; Fri, 22 Mar 2019 20:04:43 -0400
Received: from eggs.gnu.org ([209.51.188.92]:50727)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h7U9R-0004AM-47
	for grub-devel@gnu.org; Fri, 22 Mar 2019 20:04:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1h7U9I-0003RC-K3
	for grub-devel@gnu.org; Fri, 22 Mar 2019 20:04:35 -0400
Received: from youngberry.canonical.com ([91.189.89.112]:35218)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <cjwatson@ubuntu.com>) id 1h7U9D-000221-Ut
	for grub-devel@gnu.org; Fri, 22 Mar 2019 20:04:30 -0400
Received: from 139.35.155.90.in-addr.arpa ([90.155.35.139]
	helo=riva.pelham.vpn.ucam.org)
	by youngberry.canonical.com with esmtpsa
	(TLS1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.76)
	(envelope-from <cjwatson@ubuntu.com>) id 1h7Tzs-0003SO-L2
	for grub-devel@gnu.org; Fri, 22 Mar 2019 23:54:48 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.89)
	(envelope-from <cjwatson@ubuntu.com>) id 1h7Tzp-0003Th-Lg
	for grub-devel@gnu.org; Fri, 22 Mar 2019 23:54:45 +0000
Date: Fri, 22 Mar 2019 23:54:45 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] kern/emu/misc.c: Don't include config-util.h when
	running as GRUB_BUILD
Message-ID: <20190322235445.sa7gpf2t7okrrxqt@riva.ucam.org>
References: <CAEaD8JOv8Z26BPLwP2Fmm7hthKaSfhSt2_dMmDywboFs+Pnvsg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JOv8Z26BPLwP2Fmm7hthKaSfhSt2_dMmDywboFs+Pnvsg@mail.gmail.com>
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
X-List-Received-Date: Sat, 23 Mar 2019 00:04:42 -0000

Ah, this explains some strangeness I was seeing.  Thanks.

Reviewed-by: Colin Watson <cjwatson@ubuntu.com>

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

