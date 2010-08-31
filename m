Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqYLH-0007If-Oi
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 17:26:07 -0400
Received: from [140.186.70.92] (port=59653 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqYLB-0006wR-5L
	for grub-devel@gnu.org; Tue, 31 Aug 2010 17:26:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OqYFI-0001QO-8m
	for grub-devel@gnu.org; Tue, 31 Aug 2010 17:19:57 -0400
Received: from smarthost01.mail.zen.net.uk ([212.23.3.140]:58551)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OqYFI-0001QF-2a
	for grub-devel@gnu.org; Tue, 31 Aug 2010 17:19:56 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost01.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1OqYFG-0002EK-D3
	for grub-devel@gnu.org; Tue, 31 Aug 2010 21:19:54 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1OqYFF-0004OB-00; Tue, 31 Aug 2010 22:19:53 +0100
Date: Tue, 31 Aug 2010 22:19:52 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100831211952.GE21862@riva.ucam.org>
References: <AANLkTinT=JKEahHZ0tnN7NRq8OuqMCvki68CTjvsvGOn@mail.gmail.com>
	<4C7D674F.1060703@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4C7D674F.1060703@oracle.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost01-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: GRUB2 and libzfs on Solaris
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
X-List-Received-Date: Tue, 31 Aug 2010 21:26:06 -0000

On Tue, Aug 31, 2010 at 01:34:23PM -0700, Seth Goldberg wrote:
>  On Solaris, libzfs also requires libdlpi (from /usr/lib) and libdladm  
> (from /lib), so adding some stuff to configure to detect Solaris and add  
> the missing libraries is needed.

I don't suppose we're lucky enough that there's a pkg-config file,
rather than having to manually track all of libzfs' dependencies (which
are presumably subject to change)?

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

