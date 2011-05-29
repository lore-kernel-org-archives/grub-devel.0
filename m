Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QQnaB-0004aA-Kn
	for mharc-grub-devel@gnu.org; Sun, 29 May 2011 17:31:35 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39786)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QQna9-0004a3-RC
	for grub-devel@gnu.org; Sun, 29 May 2011 17:31:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QQna8-00023P-Ms
	for grub-devel@gnu.org; Sun, 29 May 2011 17:31:33 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:36484)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QQna8-00023J-Gh
	for grub-devel@gnu.org; Sun, 29 May 2011 17:31:32 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtps
	(TLS-1.0:RSA_AES_256_CBC_SHA1:32) (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1QQna6-0007Hs-JJ
	for grub-devel@gnu.org; Sun, 29 May 2011 21:31:30 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>) id 1QQna5-0002WV-9h
	for grub-devel@gnu.org; Sun, 29 May 2011 22:31:29 +0100
Date: Sun, 29 May 2011 22:31:29 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Minor GRUB manul issue
Message-ID: <20110529213129.GU23533@riva.ucam.org>
References: <4DE2857A.5020700@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4DE2857A.5020700@gmail.com>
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
X-List-Received-Date: Sun, 29 May 2011 21:31:35 -0000

On Sun, May 29, 2011 at 12:42:18PM -0500, Bruce Dubbs wrote:
> http://www.gnu.org/software/grub/manual/grub.html#Obtaining-and-Building-GRUB
> 
> Needs to be updated for new GRUB location.
> 
> s/alpha/ftp/ in two places.

Fixed, thanks.  We may have to remember to change this back for the next
pre-release, though.

(Release management note: I committed this change to trunk, and then
realised there were already other post-1.99 manual changes on trunk that
perhaps shouldn't be pushed to www.gnu.org yet.  I therefore created a
release_1_99 branch and cherry-picked that change onto it, and built the
manual from that.  Vladimir, feel free to rename this branch to
something else if you feel my naming was inappropriate.)

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

