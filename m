Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Wzwiu-0001d5-Ec
	for mharc-grub-devel@gnu.org; Wed, 25 Jun 2014 19:35:28 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38671)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Wzwis-0001cn-Fh
	for grub-devel@gnu.org; Wed, 25 Jun 2014 19:35:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Wzwir-0005DW-2P
	for grub-devel@gnu.org; Wed, 25 Jun 2014 19:35:26 -0400
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:34337
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Wzwiq-0005AG-Tb
	for grub-devel@gnu.org; Wed, 25 Jun 2014 19:35:25 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1Wzwio-00077T-9M; Thu, 26 Jun 2014 00:35:23 +0100
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1Wzwig-00029h-0i; Thu, 26 Jun 2014 00:35:14 +0100
Date: Thu, 26 Jun 2014 00:35:12 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: help-grub@gnu.org, grub-devel@gnu.org
Subject: Re: GRUB 2 document
Message-ID: <20140625233512.GA8267@riva.ucam.org>
References: <CAL6_ogD9k1Z-e_ov8hpxqNc=uzB7pePdMTmyper4xXOG+cHv=Q@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAL6_ogD9k1Z-e_ov8hpxqNc=uzB7pePdMTmyper4xXOG+cHv=Q@mail.gmail.com>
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
X-List-Received-Date: Wed, 25 Jun 2014 23:35:27 -0000

On Wed, Jun 25, 2014 at 03:28:57PM -0700, Wenwei Weng wrote:
> hello, I'm new to GRUB 2, try to find some GRUB 2 design document to
> understand GRUB 2 source code structure and running context. Any pointer?
> Thanks. Wenwei

docs/grub-dev.texi in the source tree (built into docs/grub-dev.info) is
intended to be useful for this kind of thing.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

