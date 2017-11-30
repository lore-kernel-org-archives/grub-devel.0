Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eKONp-0008Ii-At
	for mharc-grub-devel@gnu.org; Thu, 30 Nov 2017 07:56:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53320)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eKONn-0008H1-CO
	for grub-devel@gnu.org; Thu, 30 Nov 2017 07:56:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eKONk-0003x7-Bu
	for grub-devel@gnu.org; Thu, 30 Nov 2017 07:56:03 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:27534)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eKONk-0003wp-2i
	for grub-devel@gnu.org; Thu, 30 Nov 2017 07:56:00 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vAUCtvmU017376
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 30 Nov 2017 12:55:58 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vAUCtvX6012254
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 30 Nov 2017 12:55:57 GMT
Received: from abhmp0016.oracle.com (abhmp0016.oracle.com [141.146.116.22])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id vAUCtucg001069;
	Thu, 30 Nov 2017 12:55:56 GMT
Received: from olila.local.net-space.pl (/10.175.181.104)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 30 Nov 2017 04:55:56 -0800
Date: Thu, 30 Nov 2017 13:55:52 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Jordan Glover <Golden_Miller83@protonmail.ch>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH resend] Fix grub-mkconfig detecting .sig files as system
	images
Message-ID: <20171130125552.GZ12877@olila.local.net-space.pl>
References: <u3BtgpqxWFG4-pGbl5XEh_BeezSvESc9PYzbBUbK48DnGYHUPbbcakSNSDiRUZYDkGdlvWwfTiRNRZyerLlPRnlzfA92oHgg0lCcPXUKAWg=@protonmail.ch>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <u3BtgpqxWFG4-pGbl5XEh_BeezSvESc9PYzbBUbK48DnGYHUPbbcakSNSDiRUZYDkGdlvWwfTiRNRZyerLlPRnlzfA92oHgg0lCcPXUKAWg=@protonmail.ch>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.81
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 30 Nov 2017 12:56:04 -0000

On Wed, Nov 29, 2017 at 08:35:37AM -0500, Jordan Glover wrote:
> grub-mkconfig detects detached RSA signatures for kernel images used for signature checking as valid images and adds them to grub.cfg
> as separate menuentries. This patch adds .sig extension to common blacklist.
>
> Signed-off-by: Jordan Glover <Golden_Miller83@protonmail.ch>

LGTM, I will apply this next week.

Thanks,

Daniel

