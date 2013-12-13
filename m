Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VrROB-0007ru-Bu
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2013 06:58:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54658)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrRO5-0007oR-85
	for grub-devel@gnu.org; Fri, 13 Dec 2013 06:58:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrRO0-0008Vj-Iq
	for grub-devel@gnu.org; Fri, 13 Dec 2013 06:58:33 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:39412
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrRO0-0008Vf-DA
	for grub-devel@gnu.org; Fri, 13 Dec 2013 06:58:28 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1VrRNz-0005il-RR
	for grub-devel@gnu.org; Fri, 13 Dec 2013 11:58:27 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrRNy-0006AY-QA
	for grub-devel@gnu.org; Fri, 13 Dec 2013 11:58:26 +0000
Date: Fri, 13 Dec 2013 11:58:25 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [Xen-devel] [PATCH 4/4] Improve installation on Xen.
Message-ID: <20131213115825.GK1431@riva.ucam.org>
References: <20131212153643.GA1431@riva.ucam.org>
	<20131212153755.GE1431@riva.ucam.org>
	<CAEaD8JM=+FaDwi7H5A5o1tBeNrZ3TKX_7oNXYU=GyeRjmEiwbw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JM=+FaDwi7H5A5o1tBeNrZ3TKX_7oNXYU=GyeRjmEiwbw@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 13 Dec 2013 11:58:38 -0000

On Thu, Dec 12, 2013 at 05:23:10PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> This patch would make 32-bit and 64-bit GRUB conflict. This is a valid
> usecase as it's possible to make biarch image by having both kernels and
> 32-bit userspace

Agreed.  Indeed the Debian packaging would naturally work out that way
by default as I've put both i386-xen and x86_64-xen in the same package
as previously discussed, so the postinst would want to run "grub-install
--target=i386-xen && grub-install --target=x86_64-xen".

I'll make sure that the next version of this patch series uses
architecture-specific paths.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

