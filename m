Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cZP1e-0005Vv-Ma
	for mharc-grub-devel@gnu.org; Thu, 02 Feb 2017 16:34:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53028)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cZP1b-0005UN-Ri
	for grub-devel@gnu.org; Thu, 02 Feb 2017 16:34:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cZP1W-0003y0-Cz
	for grub-devel@gnu.org; Thu, 02 Feb 2017 16:34:39 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:45829)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1cZP1W-0003xK-3g
	for grub-devel@gnu.org; Thu, 02 Feb 2017 16:34:34 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v12LYVtn009236
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 2 Feb 2017 21:34:31 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id v12LYVkB032605
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 2 Feb 2017 21:34:31 GMT
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id v12LYUGE021335;
	Thu, 2 Feb 2017 21:34:30 GMT
Received: from olila.local.net-space.pl (/10.175.161.206)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 02 Feb 2017 13:34:30 -0800
Date: Thu, 2 Feb 2017 22:34:26 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: arvidjaar@gmail.com, konrad.wilk@oracle.com, phcoder@gmail.com
Subject: Re: [PATCH] i386/relocator: Align stack in grub_relocator64_efi
	relocator
Message-ID: <20170202213426.GU16671@olila.local.net-space.pl>
References: <1486045677-3515-1-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1486045677-3515-1-git-send-email-daniel.kiper@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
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
X-List-Received-Date: Thu, 02 Feb 2017 21:34:40 -0000

On Thu, Feb 02, 2017 at 03:27:57PM +0100, Daniel Kiper wrote:
> Unified Extensible Firmware Interface Specification, Version 2.6,
> section 2.3.4, x64 Platforms, boot services, says among others:
> The stack must be 16-byte aligned. So, do it. Otherwise OS may
> boot only by chance as it happens right now.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>

Commited!

Daniel

