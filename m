Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TvsFA-0002eF-96
	for mharc-grub-devel@gnu.org; Thu, 17 Jan 2013 11:23:08 -0500
Received: from eggs.gnu.org ([208.118.235.92]:43845)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TvsF5-0002dO-Vm
	for grub-devel@gnu.org; Thu, 17 Jan 2013 11:23:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TvsF4-0006Jv-TP
	for grub-devel@gnu.org; Thu, 17 Jan 2013 11:23:03 -0500
Received: from v6.chiark.greenend.org.uk ([2001:ba8:1e3::]:59704
	helo=chiark.greenend.org.uk) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1TvsF4-0006Jc-NT
	for grub-devel@gnu.org; Thu, 17 Jan 2013 11:23:02 -0500
Received: from [172.20.153.9] (helo=riva.pelham.vpn.ucam.org)
	by chiark.greenend.org.uk (Debian Exim 4.72 #1) with esmtps
	(return-path cjwatson@ubuntu.com)
	id 1TvsF3-0002VK-CB; Thu, 17 Jan 2013 16:23:01 +0000
Received: from localhost ([127.0.0.1] helo=sarantium.pelham.vpn.ucam.org)
	by riva.pelham.vpn.ucam.org with esmtp (Exim 4.72)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1TvsF2-0005Sl-BX; Thu, 17 Jan 2013 16:23:00 +0000
Received: from riva.dynamic.greenend.org.uk (localhost [127.0.0.1])
	by sarantium.pelham.vpn.ucam.org (Postfix) with ESMTPS id 058DF3E40C1; 
	Thu, 17 Jan 2013 16:22:58 +0000 (GMT)
Date: Thu, 17 Jan 2013 16:22:56 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: Multi-boot multiple Windows O/Ses and Linux
Message-ID: <20130117162256.GA22827@riva.dynamic.greenend.org.uk>
References: <20832576.1358389177985.JavaMail.root@elwamui-rubis.atl.sa.earthlink.net>
	<20130117151819.GF1767@csclub.uwaterloo.ca>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20130117151819.GF1767@csclub.uwaterloo.ca>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2001:ba8:1e3::
Cc: help-grub@gnu.org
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
X-List-Received-Date: Thu, 17 Jan 2013 16:23:06 -0000

On Thu, Jan 17, 2013 at 10:18:19AM -0500, Lennart Sorensen wrote:
> It might be possible to use partition hiding and other tricks with grub
> to make each windows totally unaware of the other and just have grub be
> the boot menu, but I have never played with that.

https://www.gnu.org/software/grub/manual/grub.html#DOS_002fWindows has
documentation of this if you do find yourself needing it.  It does sound
as though chaining to a Windows boot menu would be simpler, though.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

