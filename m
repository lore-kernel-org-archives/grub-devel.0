Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W9BEy-0001Pu-I1
	for mharc-grub-devel@gnu.org; Fri, 31 Jan 2014 05:22:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47188)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W9BEw-0001Pd-Eb
	for grub-devel@gnu.org; Fri, 31 Jan 2014 05:22:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W9BEv-0000eg-FX
	for grub-devel@gnu.org; Fri, 31 Jan 2014 05:22:26 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:48700
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W9BEv-0000eL-9p
	for grub-devel@gnu.org; Fri, 31 Jan 2014 05:22:25 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1W9BEt-0001k8-92
	for grub-devel@gnu.org; Fri, 31 Jan 2014 10:22:23 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1W9BEs-0002QJ-Bs
	for grub-devel@gnu.org; Fri, 31 Jan 2014 10:22:22 +0000
Date: Fri, 31 Jan 2014 10:22:21 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: [PATCH] Determine the linux loader command at runtime
Message-ID: <20140131102221.GA9310@riva.ucam.org>
References: <1391070282-4841-1-git-send-email-lkundrak@v3.sk>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1391070282-4841-1-git-send-email-lkundrak@v3.sk>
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
X-List-Received-Date: Fri, 31 Jan 2014 10:22:27 -0000

On Thu, Jan 30, 2014 at 09:24:42AM +0100, Lubomir Rintel wrote:
> There are numerous ways to load Linux kernel depending on the platform customs.
> Pick the correct one at runtime, so that legacy platform interfaces don't break
> and newer platforms use their native ways of bootstrapping Linux.

We (Ubuntu) have been using the 32-bit entry point on i386-pc for quite
some time, and I'm fairly sure we rely on it to make gfxpayload work for
flicker-free boot.  It looks like this will break that; please don't.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

