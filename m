Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h2E0s-0004Hz-JX
	for mharc-grub-devel@gnu.org; Fri, 08 Mar 2019 06:50:06 -0500
Received: from eggs.gnu.org ([209.51.188.92]:42369)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2E0n-0004Dv-GV
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:50:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1h2E0l-0006uM-OT
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:50:01 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:45680)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1h2Dzk-0001Am-7M
	for grub-devel@gnu.org; Fri, 08 Mar 2019 06:49:59 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x28BiE7o060845; Fri, 8 Mar 2019 11:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=LthhUTKHjjFDM37RsA/vYXnze6cdPyxnFXo1KKaLx+8=;
	b=TVkfmGZqWtvR5RpdCAoH3lTCD96LX/HnrWD48sUNnFDl4oukcOfUpM5E6iiNH47f7APT
	EtvLpcGazYMBEK0wvdY5RIWQfdIDc2LKr7+xsjSEmzxpFdUwrbCy3LR8EElX3PCEu+KG
	HYccfGtKdrRsfsGJerQS2p2y3gw8QK89+sNwSJUzBQBPkiFu8ruYBt132HGdGuO/vQzh
	7mkc3ixgHXY0TLq+7jv1HuFMYh9obQq0RS9GI+qm0wdvM+X0VhREr1jPDjRyvXV9HU+P
	JI/Q4tDVGU4ldyPM5BgD7oUmF5UZmef1fOM3zd8/+vN08HWwsG2H4AHqzln0furyjQyj
	Hg== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2qyjfryr86-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 08 Mar 2019 11:48:43 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id x28BmguZ005744
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 8 Mar 2019 11:48:42 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x28BmftT016019;
	Fri, 8 Mar 2019 11:48:41 GMT
Received: from tomti.i.net-space.pl (/10.175.206.91)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 08 Mar 2019 03:48:40 -0800
Date: Fri, 8 Mar 2019 12:48:32 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Andre Przywara <andre.przywara@arm.com>
Cc: Daniel Kiper <dkiper@net-space.pl>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Andrei Borzenkov <arvidjaar@gmail.com>,
	Mark Rutland <mark.rutland@arm.com>, grub-devel@gnu.org
Subject: Re: [PATCH v3 07/10] net: dhcp: use DHCP options for name and bootfile
Message-ID: <20190308114832.xjhgexnxifh3d46p@tomti.i.net-space.pl>
References: <20190307151416.49014-1-andre.przywara@arm.com>
	<20190307151416.49014-8-andre.przywara@arm.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190307151416.49014-8-andre.przywara@arm.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9188
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1015
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=999
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1903080084
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Fri, 08 Mar 2019 11:50:03 -0000

On Thu, Mar 07, 2019 at 03:14:13PM +0000, Andre Przywara wrote:
> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> The BOOTP RFC describes the boot file name and the server name as being
> part of the integral BOOTP data structure, with some limits on the size
> of them.
> DHCP extends this by allowing them to be separate DHCP options, which is
> more flexible.
>
> Teach the code dealing with those fields to check for those DHCP options
> first and use this information, if provided. We fall back to using the
> BOOTP information if those options are not used.
>
> Signed-off-by: Andre Przywara <andre.przywara@arm.com>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

