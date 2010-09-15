Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ovk7Z-0005pa-VO
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2010 01:01:25 -0400
Received: from [140.186.70.92] (port=60283 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ovk7V-0005nn-3N
	for grub-devel@gnu.org; Wed, 15 Sep 2010 01:01:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Ovk7T-0001u3-BE
	for grub-devel@gnu.org; Wed, 15 Sep 2010 01:01:20 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:35944)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1Ovk7T-0001tv-4r
	for grub-devel@gnu.org; Wed, 15 Sep 2010 01:01:19 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1Ovk7P-0004Oo-Gu
	for grub-devel@gnu.org; Wed, 15 Sep 2010 05:01:17 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1Ovk7H-00064p-00; Wed, 15 Sep 2010 06:01:07 +0100
Date: Wed, 15 Sep 2010 06:01:06 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100915050106.GJ21862@riva.ucam.org>
References: <20100914221507.5af5666a@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100914221507.5af5666a@gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-install on unmounted partitions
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
X-List-Received-Date: Wed, 15 Sep 2010 05:01:22 -0000

On Tue, Sep 14, 2010 at 10:15:07PM -0300, Teresa e Junior wrote:
> grub-install man page doesn't mention whether the device needs to be
> mounted or not. Any ideas?

With EFI firmware, it does, but otherwise (including in the common case
of PC BIOS systems) it doesn't matter.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

