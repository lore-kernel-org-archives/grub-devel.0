Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NFks0-0001Z2-Js
	for mharc-grub-devel@gnu.org; Wed, 02 Dec 2009 03:47:32 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NFkry-0001Y0-Ca
	for grub-devel@gnu.org; Wed, 02 Dec 2009 03:47:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NFkrt-0001Uv-6r
	for grub-devel@gnu.org; Wed, 02 Dec 2009 03:47:29 -0500
Received: from [199.232.76.173] (port=59547 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NFkrs-0001Uf-Vr
	for grub-devel@gnu.org; Wed, 02 Dec 2009 03:47:25 -0500
Received: from smarthost02.mail.zen.net.uk ([212.23.3.141]:49128)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <cjwatson@ubuntu.com>) id 1NFkrr-0003Xt-Kp
	for grub-devel@gnu.org; Wed, 02 Dec 2009 03:47:23 -0500
Received: from [82.69.40.219] (helo=riva.pelham.vpn.ucam.org)
	by smarthost02.mail.zen.net.uk with esmtp (Exim 4.63)
	(envelope-from <cjwatson@ubuntu.com>) id 1NFkrq-0007HE-8T
	for grub-devel@gnu.org; Wed, 02 Dec 2009 08:47:22 +0000
Received: from cjwatson by riva.pelham.vpn.ucam.org with local (Exim 3.36 #1
	(Debian)) for grub-devel@gnu.org
	id 1NFkrp-0006sm-00; Wed, 02 Dec 2009 08:47:21 +0000
Date: Wed, 2 Dec 2009 08:47:21 +0000
From: Colin Watson <cjwatson@ubuntu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091202084721.GJ6439@riva.ucam.org>
References: <2d460de70912011836maee8ab8m58b4c626e6240eb5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <2d460de70912011836maee8ab8m58b4c626e6240eb5@mail.gmail.com>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Originating-Smarthost02-IP: [82.69.40.219]
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Fixed some typos
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 02 Dec 2009 08:47:30 -0000

On Wed, Dec 02, 2009 at 03:36:46AM +0100, Richard Hartmann wrote:
> Hi all,
> 
> please see attached.

> === modified file 'stage2/builtins.c'
> --- stage2/builtins.c	2006-03-21 20:51:58 +0000
> +++ stage2/builtins.c	2009-12-02 02:33:13 +0000

Thanks for your patch. However, it appears to be against GRUB Legacy,
which no longer has an upstream maintainer. The same typos aren't
present in GRUB 2.

Regards,

-- 
Colin Watson                                       [cjwatson@ubuntu.com]


