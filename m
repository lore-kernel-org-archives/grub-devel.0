Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1co7Vb-0001T0-8c
	for mharc-grub-devel@gnu.org; Wed, 15 Mar 2017 07:54:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1co7VY-0001RA-WB
	for grub-devel@gnu.org; Wed, 15 Mar 2017 07:54:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1co7VU-0006AE-Qx
	for grub-devel@gnu.org; Wed, 15 Mar 2017 07:54:25 -0400
Received: from aserp1040.oracle.com ([141.146.126.69]:30130)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1co7VU-00068F-Im
	for grub-devel@gnu.org; Wed, 15 Mar 2017 07:54:20 -0400
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id v2FBsFOI000501
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 15 Mar 2017 11:54:16 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.13.8/8.14.4) with ESMTP id v2FBsFYP031397
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Wed, 15 Mar 2017 11:54:15 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id v2FBsEgd032266;
	Wed, 15 Mar 2017 11:54:14 GMT
Received: from olila.local.net-space.pl (/10.175.161.19)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Wed, 15 Mar 2017 04:54:14 -0700
Date: Wed, 15 Mar 2017 12:54:10 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
Cc: grub-devel@gnu.org, arvidjaar@gmail.com, phcoder@gmail.com,
	safayet.ahmed@ge.com
Subject: Re: [PATCH] multiboot2: Fix alignment of header tags
Message-ID: <20170315115410.GP6346@olila.local.net-space.pl>
References: <1489162438-6456-1-git-send-email-daniel.kiper@oracle.com>
	<20170310162511.GA16876@char.us.oracle.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20170310162511.GA16876@char.us.oracle.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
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
X-List-Received-Date: Wed, 15 Mar 2017 11:54:26 -0000

On Fri, Mar 10, 2017 at 11:25:11AM -0500, Konrad Rzeszutek Wilk wrote:
> On Fri, Mar 10, 2017 at 05:13:58PM +0100, Daniel Kiper wrote:
> > Header tags have to be 8-bytes aligned. So, fix it.
> > Additionally, mention header closing tag in the spec.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Reviewed-by: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>

Committed! Err... Sorry, I forgot to add your Reviewed-by.

Daniel

