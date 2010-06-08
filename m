Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLvQH-0006lg-BW
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 05:48:41 -0400
Received: from [140.186.70.92] (port=55619 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLvQD-0006kY-E1
	for grub-devel@gnu.org; Tue, 08 Jun 2010 05:48:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OLvQ5-0007ji-DK
	for grub-devel@gnu.org; Tue, 08 Jun 2010 05:48:37 -0400
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:57329)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <cjwatson@ubuntu.com>) id 1OLvQ5-0007jQ-6g
	for grub-devel@gnu.org; Tue, 08 Jun 2010 05:48:29 -0400
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>)
	id 1OLvQ3-0005sP-Bt; Tue, 08 Jun 2010 09:48:27 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) id 1OLvQ2-0006Eg-00; Tue, 08 Jun 2010 10:48:26 +0100
Date: Tue, 8 Jun 2010 10:48:26 +0100
From: Colin Watson <cjwatson@ubuntu.com>
To: grub-devel@gnu.org
Message-ID: <20100608094826.GA23950@riva.ucam.org>
References: <20100518163328.13011.58043.reportbug@localhost>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100518163328.13011.58043.reportbug@localhost>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Sergio Perticone <g4ll0ws@gmail.com>, 582142-forwarded@bugs.debian.org
Subject: Re: 915resolution doesn't work with 945GME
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
X-List-Received-Date: Tue, 08 Jun 2010 09:48:38 -0000

On Tue, May 18, 2010 at 06:33:28PM +0200, Sergio Perticone wrote:
> Package: grub2
> Version: 1.98-1
> Severity: normal
> Tags: sid patch
> 
> There's a problem with 915resolution module.
> When I try to set a video mode with 945GME chipset, grub just hangs up.
> The problem is in unlock_vbios(), here's the fix:
> 
> --- a/915resolution.c   2010-05-18 18:05:32.965790414 +0200
> +++ b/915resolution.c   2010-05-18 18:05:49.674790137 +0200
> @@ -518,6 +518,7 @@
>      case CT_915GM:
>      case CT_945G:
>      case CT_945GM:
> +    case CT_945GME:
>      case CT_946GZ:
>      case CT_G965:
>      case CT_Q965:

This seems reasonable to me, but I don't know 915resolution at all well.
grub-devel, does this look OK to apply?

Thanks,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]

