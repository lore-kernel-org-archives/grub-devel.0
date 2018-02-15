Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emI4R-0001Co-Em
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 06:51:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43595)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emI4P-0001CD-Cf
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:51:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emI4L-0003Qv-Gc
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:51:21 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:58934)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emI4L-0003Qg-5u
	for grub-devel@gnu.org; Thu, 15 Feb 2018 06:51:17 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FBlC8G082139; Thu, 15 Feb 2018 11:51:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=xfL+RExG9FxZZZmpdejxeqqYLInR8ZLtsIqiXDJ+NSo=;
	b=HqVDlcie51m4Be2feG33/VFYsrz5m3hMB6h64a9KFJ0V3weHtiHx4s2E8ZGHioHKSTbK
	SuzOTbb8SVx5HIxJWrFQOLEkSi23/RAmRCz0mqgRkdwron4aTYy+vEj5Vns3xzPDJys1
	3ZxORDmgo6luofYDLLQ2RprSICM+Vc6UKPQ8XGMqdDjzIdSG6uIdHfQmTiRGm6bosnC7
	1wK8iIAF9JOKAgOe1B+BgG2KZN3nM0lrXrZew7yu8zLUWPPjLoxZxHqCBbOyZks1N+9S
	GIwY+vyRPxTuUj8CLnj0ckf2Xx+x+cDVyl+aQop0ruKVFMMmSU7imgbAEfn3EiE6RB8v
	4Q== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2g58nm07u2-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 11:51:15 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1FBpEsj013356
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 11:51:14 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FBpEI7030635;
	Thu, 15 Feb 2018 11:51:14 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 03:51:13 -0800
Date: Thu, 15 Feb 2018 12:51:10 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 8/8] xenpvh: add support to configure
Message-ID: <20180215115110.GA19041@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171129134650.20102-9-jgross@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20171129134650.20102-9-jgross@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=832
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150148
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.85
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
X-List-Received-Date: Thu, 15 Feb 2018 11:51:22 -0000

On Wed, Nov 29, 2017 at 02:46:50PM +0100, Juergen Gross wrote:
> Support platform i386/xenpvh in configure.
>
> Signed-off-by: Juergen Gross <jgross@suse.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

