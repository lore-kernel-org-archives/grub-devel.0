Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W31vX-0006uc-5m
	for mharc-grub-devel@gnu.org; Tue, 14 Jan 2014 06:12:59 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51318)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W31vU-0006tQ-GU
	for grub-devel@gnu.org; Tue, 14 Jan 2014 06:12:57 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W31vT-0001lY-Ey
	for grub-devel@gnu.org; Tue, 14 Jan 2014 06:12:56 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:42785
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W31vT-0001lU-9I
	for grub-devel@gnu.org; Tue, 14 Jan 2014 06:12:55 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1W31vS-0006w2-Ht
	for grub-devel@gnu.org; Tue, 14 Jan 2014 11:12:54 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1W31vR-0001a8-P0
	for grub-devel@gnu.org; Tue, 14 Jan 2014 11:12:53 +0000
Date: Tue, 14 Jan 2014 11:12:52 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: conflicting types for 'grub_list_push' on MinGW (include loop)
Message-ID: <20140114111252.GA6072@riva.ucam.org>
References: <20140113221705.4fa58f60@opensuse.site>
	<20140113183341.GA16811@riva.ucam.org> <52D461F6.8000702@gmail.com>
	<20140114064912.57d4c484@opensuse.site>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20140114064912.57d4c484@opensuse.site>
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
X-List-Received-Date: Tue, 14 Jan 2014 11:12:57 -0000

On Tue, Jan 14, 2014 at 06:49:12AM +0400, Andrey Borzenkov wrote:
> Unless there is some redefinition, it seems to be used almost only in
> core? Is it wrong?

Those matches are in grub-core, but are not in a typical core.img.
Vladimir meant the latter.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

