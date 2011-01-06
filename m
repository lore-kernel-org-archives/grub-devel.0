Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pau4r-0002H1-Ps
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 12:56:45 -0500
Received: from [140.186.70.92] (port=37859 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pau4p-0002EU-Op
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:56:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Pau4o-0004s1-GG
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:56:43 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:43692)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Pau4o-0004re-90
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:56:42 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Pau4m-0006Ul-Uj
	for grub-devel@gnu.org; Thu, 06 Jan 2011 17:56:41 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Pau4m-0004Ty-0t
	for grub-devel@gnu.org; Thu, 06 Jan 2011 17:56:40 +0000
Date: Thu, 6 Jan 2011 17:56:39 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110106175639.GR15515@riva.ucam.org>
References: <4D25FEC8.7020500@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4D25FEC8.7020500@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Build failure on NetBSD
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 06 Jan 2011 17:56:44 -0000

On Thu, Jan 06, 2011 at 06:41:28PM +0100, Grégoire Sutre wrote:
> Trunk does not build on NetBSD (it's 5.99.41 in case that matters).
>
> $ (./autogen.sh ; ./configure ; gmake) > /tmp/grub-build.log 2>&1
>
> gives, at the end of the log:
>
> grub-core/kern/emu/hostdisk.c:102:27: error: libdevmapper.h: No such file 
> or directory
> grub-core/kern/emu/misc.c:46:27: error: libdevmapper.h: No such file or  
> directory
> gmake: *** [libgrub.pp] Error 1

Can you post a configure log?  This indicates that HAVE_DEVICE_MAPPER
was defined by configure.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

