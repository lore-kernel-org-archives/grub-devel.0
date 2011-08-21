Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QvFza-0002Cf-BU
	for mharc-grub-devel@gnu.org; Sun, 21 Aug 2011 17:55:42 -0400
Received: from eggs.gnu.org ([140.186.70.92]:51513)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QvFzX-00029i-QA
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:55:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QvFzW-00081Z-N1
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:55:39 -0400
Received: from chiark.greenend.org.uk ([212.13.197.229]:34004)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1QvFzW-00081S-Is
	for grub-devel@gnu.org; Sun, 21 Aug 2011 17:55:38 -0400
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.69 #1) with esmtp
	(return-path cjwatson@ubuntu.com)
	id 1QvFzV-0007us-0U; Sun, 21 Aug 2011 22:55:37 +0100
Received: from sarantium.wl.pelham.vpn.ucam.org
	([2001:470:95d9:0:21c:26ff:fe49:dd4d]
	helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1QvFzU-0001DN-8G; Sun, 21 Aug 2011 22:55:36 +0100
Received: from riva.dynamic.greenend.org.uk (sarantium.wl.pelham.vpn.ucam.org
	[172.20.153.152])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id B1D7D3E4240; 
	Sun, 21 Aug 2011 22:55:31 +0100 (BST)
Date: Sun, 21 Aug 2011 22:55:30 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Request for review of attached patches for hybrid GPT/MBR
Message-ID: <20110821215530.GA15807@riva.dynamic.greenend.org.uk>
References: <20110821213019.GA17168@leaf>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20110821213019.GA17168@leaf>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 212.13.197.229
Cc: bianca.uranus@gmail.com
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
X-List-Received-Date: Sun, 21 Aug 2011 21:55:40 -0000

On Sun, Aug 21, 2011 at 02:30:21PM -0700, Josh Triplett wrote:
> Do you know if the approach you use for hybrid images could also work
> (with adaptation) for the existing hybrid images bootable via USB or CD
> .iso?  I'd love to create combination images which can work via all the
> methods you mention and also work as a CD .iso.

While that would indeed be really useful, I think the work for that
needs to be done in xorriso (in addition to the work Matthew Garrett has
been doing in isohybrid).

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

