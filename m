Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eJlfZ-0003MB-NA
	for mharc-grub-devel@gnu.org; Tue, 28 Nov 2017 14:35:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45643)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eJlfW-0003M5-0q
	for grub-devel@gnu.org; Tue, 28 Nov 2017 14:35:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eJlfS-0002Q6-No
	for grub-devel@gnu.org; Tue, 28 Nov 2017 14:35:46 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:49690)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eJlfS-0002Oz-FU
	for grub-devel@gnu.org; Tue, 28 Nov 2017 14:35:42 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vASJZc6o019951
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Tue, 28 Nov 2017 19:35:39 GMT
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id vASJZcHY028290
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Tue, 28 Nov 2017 19:35:38 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id vASJZb6D024088
	for <grub-devel@gnu.org>; Tue, 28 Nov 2017 19:35:37 GMT
Received: from olila.local.net-space.pl (/10.175.181.6)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 28 Nov 2017 11:35:37 -0800
Date: Tue, 28 Nov 2017 20:35:28 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH resend] grub-install: fix memory leak
Message-ID: <20171128193528.GK12877@olila.local.net-space.pl>
References: <1511802769-13859-1-git-send-email-eric.snowberg@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1511802769-13859-1-git-send-email-eric.snowberg@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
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
X-List-Received-Date: Tue, 28 Nov 2017 19:35:48 -0000

On Mon, Nov 27, 2017 at 09:12:49AM -0800, Eric Snowberg wrote:
> Fix memory leak
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>

Pushed! Thanks!

Daniel

