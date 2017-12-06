Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eMYaf-0004Yt-1z
	for mharc-grub-devel@gnu.org; Wed, 06 Dec 2017 07:14:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35470)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eMYaZ-0004Yi-Po
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:14:15 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eMYaU-00056B-9w
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:14:11 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:48006)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eMYaU-00055T-12
	for grub-devel@gnu.org; Wed, 06 Dec 2017 07:14:06 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vB6CE2wQ004453
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 6 Dec 2017 12:14:03 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id vB6CE2Ce001146
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK) for <grub-devel@gnu.org>; Wed, 6 Dec 2017 12:14:02 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id vB6CE29P011375
	for <grub-devel@gnu.org>; Wed, 6 Dec 2017 12:14:02 GMT
Received: from olila.local.net-space.pl (/10.175.204.109)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 06 Dec 2017 04:14:01 -0800
Date: Wed, 6 Dec 2017 13:13:58 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Eric Snowberg <eric.snowberg@oracle.com>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH resend] ieee1275: fix segfault in grub-ofpathname
Message-ID: <20171206121358.GX16962@olila.local.net-space.pl>
References: <1511898699-20545-1-git-send-email-eric.snowberg@oracle.com>
	<20171130125217.GY12877@olila.local.net-space.pl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171130125217.GY12877@olila.local.net-space.pl>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Wed, 06 Dec 2017 12:14:15 -0000

On Thu, Nov 30, 2017 at 01:52:17PM +0100, Daniel Kiper wrote:
> On Tue, Nov 28, 2017 at 11:51:39AM -0800, Eric Snowberg wrote:
> > fix segfault in grub-ofpathname
> >
> > Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
>
> LGTM, I will apply this next week.

Pushed!

Thanks,

Daniel

