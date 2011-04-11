Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Q9H3d-00059T-Jb
	for mharc-grub-devel@gnu.org; Mon, 11 Apr 2011 09:21:33 -0400
Received: from [140.186.70.92] (port=39587 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Q9H3V-00050d-Sr
	for grub-devel@gnu.org; Mon, 11 Apr 2011 09:21:31 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q9H3U-00006P-8Z
	for grub-devel@gnu.org; Mon, 11 Apr 2011 09:21:25 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:60220)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q9H3U-00005e-45
	for grub-devel@gnu.org; Mon, 11 Apr 2011 09:21:24 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q9H3R-0002Hn-KA
	for grub-devel@gnu.org; Mon, 11 Apr 2011 13:21:21 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1Q9H3P-0001zA-SY
	for grub-devel@gnu.org; Mon, 11 Apr 2011 14:21:19 +0100
Date: Mon, 11 Apr 2011 14:21:19 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20110411132119.GY9163@riva.ucam.org>
References: <EX2Kv518QpFEqOrnxfc00001de0@ex2.zuv.uni-muenchen.de>
	<239CEBDEE83EB949A48B6DB812AA19F602E379BA@ex2.zuv.uni-muenchen.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <239CEBDEE83EB949A48B6DB812AA19F602E379BA@ex2.zuv.uni-muenchen.de>
User-Agent: Mutt/1.5.20 (2009-06-14)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Received-From: 212.23.3.141
Subject: Re: Documentation: Installation ?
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
X-List-Received-Date: Mon, 11 Apr 2011 13:21:31 -0000

On Mon, Apr 11, 2011 at 01:51:28PM +0200, Treutwein Bernhard wrote:
> the current grub manual says (in the last paragraph of Chap 3, just
> before Chap. 3.1):
> 
> > GRUB comes with boot images, which are normally put in the
> > directory '/usr/lib/grub/i386-pc'. Hereafter, the directory where
> > GRUB images are initially placed (normally '/usr/lib/grub/i386-pc')
> > will be called the image directory, and the directory where the boot
> > loader needs to find them (usually '/boot/grub') will be called 
> > the boot directory.
> 
> this appears to me that it is left over from Grub Legacy documentation.
> 
> Can some of the developers confirm that this is still true for Grub 2
> or can/should this paragraph be completely deleted.

The paragraph above is still true for GRUB 2, and should not be deleted.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

