Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hH4UA-0002hk-2O
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 06:41:42 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39053)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hH4U8-0002hM-2M
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:41:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hH4U4-0000FW-0M
	for grub-devel@gnu.org; Thu, 18 Apr 2019 06:41:39 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:51444)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hH4U2-0000En-58; Thu, 18 Apr 2019 06:41:35 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3IAYUVD093406; Thu, 18 Apr 2019 10:41:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=i1wTZoAlk/hUaYsr21Y7/ylkID5KcvCBVKbQDu764uA=;
	b=xhdzGud4WdXnp0qUsAg1ArH6p+B+ALUJtmeJjMy2Jzu8v0JsPvbKLBTACN8kqOJG6lVW
	NCBsDPPCiHoWX/BsGvaT3W7AC2kHPhIJETDnbFovdK4xkS0iuXXdPGsNJEy4Z7C+CUDT
	hoDgLE7qH9HaLdz10QBvANqSUBXiXTcI+VKKF1pq9c90kfHnYkZTd1l4f2F3g1nk5WIE
	5LKZ0VtRTI2qFY9UvKluv7wxfHO9Qqwc2xMTLqtvOevrOMyqeb+N1Tb7p24zih7sKaGC
	NhHzriijMU09lm1MWultofMonXqOOUYascvMU3f+75GMGdGO0ZkQkJn/cIo4ZkSw8AhY
	qg== 
Received: from userp3020.oracle.com (userp3020.oracle.com [156.151.31.79])
	by aserp2130.oracle.com with ESMTP id 2ru59dg3d1-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Apr 2019 10:41:25 +0000
Received: from pps.filterd (userp3020.oracle.com [127.0.0.1])
	by userp3020.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3IAeXwx027115; Thu, 18 Apr 2019 10:41:24 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userp3020.oracle.com with ESMTP id 2rubq7ejdh-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Apr 2019 10:41:24 +0000
Received: from abhmp0002.oracle.com (abhmp0002.oracle.com [141.146.116.8])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x3IAfMFD020582;
	Thu, 18 Apr 2019 10:41:22 GMT
Received: from tomti.i.net-space.pl (/10.175.212.89)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Apr 2019 03:41:22 -0700
Date: Thu, 18 Apr 2019 12:41:18 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Heinrich Schuchardt <xypron.glpk@gmx.de>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org, Julien ROBIN <julien.robin28@free.fr>,
	Alexander Graf <agraf@csgraf.de>
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
Message-ID: <20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190417055009.3449-1-xypron.glpk@gmx.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=540
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904180075
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9230
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=581
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904180075
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 141.146.126.79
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
X-List-Received-Date: Thu, 18 Apr 2019 10:41:40 -0000

On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
> Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
> boundary") grubarm.efi crashes. Let's revert it.

Everywhere or on a specific machines?

Daniel

