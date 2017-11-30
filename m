Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eKOKL-0005d1-WB
	for mharc-grub-devel@gnu.org; Thu, 30 Nov 2017 07:52:30 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52240)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eKOKK-0005bz-7y
	for grub-devel@gnu.org; Thu, 30 Nov 2017 07:52:29 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eKOKH-0008Tj-6L
	for grub-devel@gnu.org; Thu, 30 Nov 2017 07:52:28 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:25892)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eKOKG-0008K6-U2
	for grub-devel@gnu.org; Thu, 30 Nov 2017 07:52:25 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vAUCqLkD013875
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 30 Nov 2017 12:52:22 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id vAUCqLgo007806
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Thu, 30 Nov 2017 12:52:21 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id vAUCqLOx006438
	for <grub-devel@gnu.org>; Thu, 30 Nov 2017 12:52:21 GMT
Received: from olila.local.net-space.pl (/10.175.181.104)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 30 Nov 2017 04:52:20 -0800
Date: Thu, 30 Nov 2017 13:52:17 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH resend] ieee1275: fix segfault in grub-ofpathname
Message-ID: <20171130125217.GY12877@olila.local.net-space.pl>
References: <1511898699-20545-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1511898699-20545-1-git-send-email-eric.snowberg@oracle.com>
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
X-List-Received-Date: Thu, 30 Nov 2017 12:52:29 -0000

On Tue, Nov 28, 2017 at 11:51:39AM -0800, Eric Snowberg wrote:
> fix segfault in grub-ofpathname
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

LGTM, I will apply this next week.

Thanks,

Daniel

