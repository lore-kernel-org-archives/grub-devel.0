Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QKXKL-0007pQ-2d
	for mharc-grub-devel@gnu.org; Thu, 12 May 2011 10:57:21 -0400
Received: from eggs.gnu.org ([140.186.70.92]:49273)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QKXKG-0007oI-0b
	for grub-devel@gnu.org; Thu, 12 May 2011 10:57:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QKXKA-0003wR-KO
	for grub-devel@gnu.org; Thu, 12 May 2011 10:57:15 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:59715)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QKXKA-0003wB-G8
	for grub-devel@gnu.org; Thu, 12 May 2011 10:57:10 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1QKXK8-0000bz-If
	for grub-devel@gnu.org; Thu, 12 May 2011 14:57:08 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1QKXK5-0001B4-79
	for grub-devel@gnu.org; Thu, 12 May 2011 15:57:05 +0100
Date: Thu, 12 May 2011 15:57:03 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Include os-prober in Grub2 builds
Message-ID: <20110512145703.GZ23533@riva.ucam.org>
References: <BANLkTimQvy0=xZ78sEOFaY4=E4ejz+pM4g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <BANLkTimQvy0=xZ78sEOFaY4=E4ejz+pM4g@mail.gmail.com>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.141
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
X-List-Received-Date: Thu, 12 May 2011 14:57:19 -0000

On Thu, May 12, 2011 at 09:10:03AM -0500, VastOne wrote:
> os-prober is a fork of the same in debian.  It is now included in Fedora
> Repos ...
> 
> The Home page is listed here
> 
> http://kitenet.net/~joey/code/os-prober/

Er, that is not a fork of the Debian package!  Joey Hess is a Debian
installer developer, and the link he posted simply goes to the Debian
package.

If there is a fork, then please point to the patch (which, per Fedora
policy, should have already been sent to the Debian BTS).

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

