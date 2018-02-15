Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGRX-0003mP-MT
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:07:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47952)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGRV-0003m0-MB
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:07:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGRQ-0000SA-O6
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:07:05 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:38502)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGRQ-0000Rv-G3
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:07:00 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1F9vFBw154991; Thu, 15 Feb 2018 10:06:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=sXVvmJpxodqmnuUmolk7ogVvYjU8WrjTJ9k2nNMBKnc=;
	b=Ao/9GgrA4M1r5fWN7v5/5mxaaxFzcd93SEhHv3OZxiKuUS4QbW3s7fYgj2HMFfZX/Qgi
	lkavoSM314g2tblSi/VvVS2dR9zqjJ847Wgn0JALqSItxlGKEhg0NCi9Iml4YFq/kw4I
	b3ZULnq8dxRu6sFRN+XwUUgSTwUki2qV1vZrRzGWeI0Zx9tIbD7pMUa3R5Iq/Vx2Uw/q
	EgfTeuXY8RV1vdQr5VTiRsfgQoE9X94mVrrd2WrMPn9hOzXYsQMitK5KokAh8NEdmYDd
	YNtwDWmQaPqhD/KJ5HnMk2xm09RLibZHdjuLRCnZJwsPB1umSpLy6T2TWBWELuOV108w
	1w== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2130.oracle.com with ESMTP id 2g576pgbvw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:06:59 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1FA6waK009980
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:06:58 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FA6wjK026349;
	Thu, 15 Feb 2018 10:06:58 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:06:57 -0800
Date: Thu, 15 Feb 2018 11:06:54 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 04/10] i386: make struct linux_kernel_header architecture
	specific
Message-ID: <20180215100654.GK19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-5-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-5-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=754
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150125
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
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
X-List-Received-Date: Thu, 15 Feb 2018 10:07:06 -0000

On Thu, Feb 01, 2018 at 06:18:52PM +0000, Leif Lindholm wrote:
> struct linux_kernel_header -> struct linux_i386_kernel_header
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

