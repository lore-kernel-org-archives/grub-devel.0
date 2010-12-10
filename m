Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PR3Hc-0007Jj-Be
	for mharc-grub-devel@gnu.org; Fri, 10 Dec 2010 08:45:12 -0500
Received: from [140.186.70.92] (port=42979 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PR3Ha-0007Jc-Ro
	for grub-devel@gnu.org; Fri, 10 Dec 2010 08:45:11 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PR3HZ-0005Y7-HA
	for grub-devel@gnu.org; Fri, 10 Dec 2010 08:45:10 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:41862)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <cjwatson@ubuntu.com>) id 1PR3HZ-0005Xr-6V
	for grub-devel@gnu.org; Fri, 10 Dec 2010 08:45:09 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1PR3HX-0002Xe-3p
	for grub-devel@gnu.org; Fri, 10 Dec 2010 13:45:07 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1PR3HW-0006px-00; Fri, 10 Dec 2010 13:45:06 +0000
Date: Fri, 10 Dec 2010 13:45:06 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20101210134505.GY21862@riva.ucam.org>
References: <20101209215549.GW21862@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20101209215549.GW21862@riva.ucam.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] gettext ll_CC -> ll fallback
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
X-List-Received-Date: Fri, 10 Dec 2010 13:45:11 -0000

On Thu, Dec 09, 2010 at 09:55:51PM +0000, Colin Watson wrote:
> 2010-12-09  Colin Watson  <cjwatson@ubuntu.com>
> 
> 	* grub-core/gettext/gettext.c (grub_gettext_init_ext): Factor out
> 	.mo/.mo.gz opening sequence to ...
> 	(grub_mofile_open_lang): ... here.
> 	(grub_gettext_init_ext): If opening ll_CC fails, try ll.
> 	* util/grub.d/00_header.in (grub_lang): Include country part of
> 	locale.

Committed following an ack on IRC from Vladimir.

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

