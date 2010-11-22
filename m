Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKRp0-0004Wt-Qe
	for mharc-grub-devel@gnu.org; Mon, 22 Nov 2010 03:32:22 -0500
Received: from [140.186.70.92] (port=39151 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKRox-0004Vr-HA
	for grub-devel@gnu.org; Mon, 22 Nov 2010 03:32:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PKRow-0005it-Bf
	for grub-devel@gnu.org; Mon, 22 Nov 2010 03:32:19 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:42867)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PKRow-0005ii-7D
	for grub-devel@gnu.org; Mon, 22 Nov 2010 03:32:18 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PKRot-0001dj-Uw
	for grub-devel@gnu.org; Mon, 22 Nov 2010 08:32:16 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PKRos-00020r-00; Mon, 22 Nov 2010 08:32:14 +0000
Date: Mon, 22 Nov 2010 08:32:13 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20101122083212.GW21862@riva.ucam.org>
References: <AANLkTikzTkZ+dAEq4xNoe1aOB_qiS-L7VVB-btdrcTwQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <AANLkTikzTkZ+dAEq4xNoe1aOB_qiS-L7VVB-btdrcTwQ@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Regarding "strstr in bsd is not defined" compilation error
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
X-List-Received-Date: Mon, 22 Nov 2010 08:32:20 -0000

On Mon, Nov 22, 2010 at 01:16:09PM +0530, Gnanasekar Loganathan wrote:
>    I'm newly joined in this group.
>    I'm want to booting system from network/usb/harddisk by giving command.
>    So modifying the grub as well in loader/i386/bsd.c.
> 
>    I used strstr function  from string.h at the end of compilation i'm
>    getting the following error.
> 
>    strstr in bsd is not defined

strstr is a libc (standard C library) function, and you can't use those
in most parts of GRUB because the GRUB boot loader is a restricted
environment where libc is not available.  Use grub_strstr instead.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

