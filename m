Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QMNfY-0005vA-9p
	for mharc-grub-devel@gnu.org; Tue, 17 May 2011 13:02:52 -0400
Received: from eggs.gnu.org ([140.186.70.92]:57852)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QMNfW-0005qT-3r
	for grub-devel@gnu.org; Tue, 17 May 2011 13:02:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QMNfV-0002Sq-5x
	for grub-devel@gnu.org; Tue, 17 May 2011 13:02:50 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:44958)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QMNfV-0002Sg-21
	for grub-devel@gnu.org; Tue, 17 May 2011 13:02:49 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1QMNfT-00043F-2j
	for grub-devel@gnu.org; Tue, 17 May 2011 17:02:47 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1QMNf8-0001IY-Rb
	for grub-devel@gnu.org; Tue, 17 May 2011 18:02:30 +0100
Date: Tue, 17 May 2011 18:02:01 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Subject: Re: Why is grub-bin2h installed?
Message-ID: <20110517170156.GA4871@riva.ucam.org>
References: <20110421140025.GX9163@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20110421140025.GX9163@riva.ucam.org>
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
X-List-Received-Date: Tue, 17 May 2011 17:02:51 -0000

On Thu, Apr 21, 2011 at 03:00:25PM +0100, Colin Watson wrote:
> Do we need to install grub-bin2h as part of 'make install'?  Right now
> it goes in @prefix@/bin - but as far as I can see it's only used during
> the build process to build ascii.h and widthspec.h.
> 
> (Noticed while wondering how on earth to document the thing properly.)
> 
> 2011-04-21  Colin Watson  <cjwatson@ubuntu.com>
> 
> 	* Makefile.util.def (grub-bin2h): Don't install.
> 	* docs/man/grub-bin2h.h2m: Remove.

Committed now.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

