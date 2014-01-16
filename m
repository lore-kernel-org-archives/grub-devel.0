Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1W3oKR-0001KC-9Z
	for mharc-grub-devel@gnu.org; Thu, 16 Jan 2014 09:53:55 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45048)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W3oKO-0001JT-9V
	for grub-devel@gnu.org; Thu, 16 Jan 2014 09:53:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W3oKN-0003x0-8B
	for grub-devel@gnu.org; Thu, 16 Jan 2014 09:53:52 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:51393
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1W3oKN-0003wv-2K
	for grub-devel@gnu.org; Thu, 16 Jan 2014 09:53:51 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com) id 1W3oKL-0007nW-WA
	for grub-devel@gnu.org; Thu, 16 Jan 2014 14:53:50 +0000
Received: from ns1.pelham.vpn.ucam.org ([172.20.153.2] helo=riva.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtps
	(TLS1.2:DHE_RSA_AES_128_CBC_SHA1:128) (Exim 4.80)
	(envelope-from <cjwatson@ubuntu.com>) id 1W3oKK-0007an-Pu
	for grub-devel@gnu.org; Thu, 16 Jan 2014 14:53:48 +0000
Date: Thu, 16 Jan 2014 14:53:47 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub-shell: Pass -no-pad to xorriso when building floppy images
Message-ID: <20140116145347.GA28616@riva.ucam.org>
References: <20140116124937.GP5883@riva.ucam.org>
	<701645057540198427@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <701645057540198427@scdbackup.webframe.org>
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
X-List-Received-Date: Thu, 16 Jan 2014 14:53:53 -0000

On Thu, Jan 16, 2014 at 03:05:44PM +0100, Thomas Schmitt wrote:
> Hi,
> 
> > +    mkrescue_args="${mkrescue_args} -- -no-pad"
> 
> This "--" is most probably not what you want.
[...]
>   mkrescue_args="${mkrescue_args} -no-pad"

This doesn't work for me:

  + pkgdatadir=. ./grub-mkrescue --output=/tmp/tmp.NiHozwqHYv --override-directory=./grub-core --rom-directory=/tmp/tmp.Z4Kx63yul8 --themes-directory=../../themes --compress=xz --fonts= --locales= --themes= -no-pad /boot/grub/grub.cfg=/tmp/tmp.pEYe6QbufK /boot/grub/testcase.cfg=/tmp/tmp.8OxC8koxHb
  ./grub-mkrescue: invalid option -- 'n'
  Try 'grub-mkrescue --help' or 'grub-mkrescue --usage' for more information.

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

