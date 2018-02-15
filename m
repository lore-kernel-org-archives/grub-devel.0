Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGWw-0000ND-Ry
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:12:42 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49348)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGWu-0000Km-1S
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:12:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGWo-0004wx-Cg
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:12:40 -0500
Received: from userp2130.oracle.com ([156.151.31.86]:35870)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGWo-0004uo-1t
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:12:34 -0500
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FACRTr009181; Thu, 15 Feb 2018 10:12:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=xyqXFwIDe64zby628dSmEFfBSnPG3c8YifoTNb2x7+E=;
	b=YxNpKB0JihBgWJi3D2mqf0m6vZWfDBGZrHdB/DEWR8+xYEglPrnxqWVh7mAb4zuHq5vb
	6U8IcqKZ2QAd4Aeb0CJ6N3AgdpOY6KTdszBUsa68muvqEr3D0mcuO+Jk5zUdc+3e9ldG
	T9nyEpm7ZwiI1Wym3wwW6wshuhab4Z7J3wkjjj/gWkTvcmu05HyPvbQT9mSVtJyyzXrI
	2gVv1PR82AQ+Eov9LOKCUGkvl4QBmCM7HGbuyI/1rJnjjJ5IVKQOYPXplYYRHjar5H2u
	t39tImG7VmCk1mh//z2rjC57zjCjFRJRQXlBZjIx/uQfcXw7pdgIp26sKhTwUrdeZc1u
	fw== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2130.oracle.com with ESMTP id 2g57dcg913-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:12:32 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FACVo9032001
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:12:31 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FACSWA000564;
	Thu, 15 Feb 2018 10:12:29 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:12:28 -0800
Date: Thu, 15 Feb 2018 11:12:25 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 06/10] arm64: align linux kernel magic macro naming with
	i386
Message-ID: <20180215101225.GM19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-7-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-7-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=838
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150127
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 156.151.31.86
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
X-List-Received-Date: Thu, 15 Feb 2018 10:12:41 -0000

On Thu, Feb 01, 2018 at 06:18:54PM +0000, Leif Lindholm wrote:
> Change GRUB_ARM64_LINUX_MAGIC to GRUB_LINUX_ARM64_MAGIC_SIGNATURE.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

