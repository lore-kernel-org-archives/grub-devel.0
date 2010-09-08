Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtMr1-0000Gc-B7
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 11:46:31 -0400
Received: from [140.186.70.92] (port=56047 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtMqu-0000EG-Lb
	for grub-devel@gnu.org; Wed, 08 Sep 2010 11:46:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OtMqc-00054n-Gz
	for grub-devel@gnu.org; Wed, 08 Sep 2010 11:46:24 -0400
Received: from smarthost03.mail.zen.net.uk ([212.23.3.142]:33533)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OtMqc-00054c-B2
	for grub-devel@gnu.org; Wed, 08 Sep 2010 11:46:06 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost03.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OtMqa-0003xe-Pb
	for grub-devel@gnu.org; Wed, 08 Sep 2010 15:46:04 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OtMqZ-0001aX-00; Wed, 08 Sep 2010 16:46:03 +0100
Date: Wed, 8 Sep 2010 16:46:03 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100908154603.GN21862@riva.ucam.org>
References: <20100907234220.54cf8040@gmail.com>
	<4C87AB87.2070508@googlemail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C87AB87.2070508@googlemail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost03-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: LiveCD bootloader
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
X-List-Received-Date: Wed, 08 Sep 2010 15:46:30 -0000

On Wed, Sep 08, 2010 at 05:28:07PM +0200, Andreas Born wrote:
> There are some issues though:
>  - Black border displayed around the initial splash screen (maybe fixed  
> in trunk, haven't read so on the maillist)

Not fixed.  See:

  http://lists.gnu.org/archive/html/grub-devel/2010-07/msg00057.html

>  - Starting Grub2 fails on my pretty new desktop (the only such report  
> as far as I'm concerned)

Fails how?

>  - Graphics are pretty slow

Might be related to:

  http://lists.gnu.org/archive/html/grub-devel/2010-06/msg00129.html

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

