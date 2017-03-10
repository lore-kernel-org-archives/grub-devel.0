Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cmNHs-0003KZ-21
	for mharc-grub-devel@gnu.org; Fri, 10 Mar 2017 11:21:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44323)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cmNHp-0003J1-IF
	for grub-devel@gnu.org; Fri, 10 Mar 2017 11:21:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1cmNHm-0000u5-7p
	for grub-devel@gnu.org; Fri, 10 Mar 2017 11:21:01 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:35338)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1cmNHl-0000tY-Tq
	for grub-devel@gnu.org; Fri, 10 Mar 2017 11:20:58 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v2AGKsBs015221
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 10 Mar 2017 16:20:54 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id v2AGKrkv002895
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 10 Mar 2017 16:20:54 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id v2AGKp0h022520;
	Fri, 10 Mar 2017 16:20:52 GMT
Received: from olila.local.net-space.pl (/10.175.219.215)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 10 Mar 2017 08:20:50 -0800
Date: Fri, 10 Mar 2017 17:18:09 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: grub-devel@gnu.org
Cc: arvidjaar@gmail.com, konrad.wilk@oracle.com, phcoder@gmail.com,
	safayet.ahmed@ge.com
Subject: Re: [PATCH] multiboot2: Fix alignment of header tags
Message-ID: <20170310161809.GA6346@olila.local.net-space.pl>
References: <1489162438-6456-1-git-send-email-daniel.kiper@oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1489162438-6456-1-git-send-email-daniel.kiper@oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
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
X-List-Received-Date: Fri, 10 Mar 2017 16:21:02 -0000

On Fri, Mar 10, 2017 at 05:13:58PM +0100, Daniel Kiper wrote:
> Header tags have to be 8-bytes aligned. So, fix it.
> Additionally, mention header closing tag in the spec.
>
> Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>

If there are no objections I will apply this at the beginning of next week.

Daniel

