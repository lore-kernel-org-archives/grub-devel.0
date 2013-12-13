Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VrSdk-00050r-PF
	for mharc-grub-devel@gnu.org; Fri, 13 Dec 2013 08:18:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44939)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrSdh-000501-Kx
	for grub-devel@gnu.org; Fri, 13 Dec 2013 08:18:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrSdg-0000c6-G5
	for grub-devel@gnu.org; Fri, 13 Dec 2013 08:18:45 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:43987
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1VrSdg-0000by-AD
	for grub-devel@gnu.org; Fri, 13 Dec 2013 08:18:44 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1VrSdf-0007HE-C2; Fri, 13 Dec 2013 13:18:43 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1VrSde-0006Zr-7a; Fri, 13 Dec 2013 13:18:42 +0000
Date: Fri, 13 Dec 2013 13:18:41 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: Vladimir =?utf-8?Q?'=CF=86-coder=2Fphcoder'?= Serbinenko
	<phcoder@gmail.com>
Subject: Re: [Xen-devel] [PATCH 1/4] Add an option to exclude devices from
	search results.
Message-ID: <20131213131841.GW5883@riva.ucam.org>
References: <20131212153643.GA1431@riva.ucam.org>
	<20131212153706.GB1431@riva.ucam.org> <52AAFD39.6000501@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <52AAFD39.6000501@gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
Cc: The development of GRUB 2 <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 13 Dec 2013 13:18:46 -0000

On Fri, Dec 13, 2013 at 01:27:37PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> This is complex problem and I'm unsure how to solve it.

Yes, you're right.  None of this would have been a problem at all except
that the memdisk config had to be /boot/grub/grub.cfg.  Maybe we could
just dodge the problem by making it easier to rename that?  We could
take either or both of two approaches:

 1) add an environment variable that lets you change the name of
    grub.cfg as well as its directory (as prefix does)
 2) make it possible for grub-mkstandalone to build images with the
    prefix set to something other than (memdisk)/boot/grub

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

