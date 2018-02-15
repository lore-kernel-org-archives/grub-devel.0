Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGLj-0008LU-3E
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:01:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46837)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGLh-0008KS-DH
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:01:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGLc-0004Ny-Tz
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:01:05 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:34250)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGLc-0004NY-N0
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:01:00 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1F9vOvZ155056; Thu, 15 Feb 2018 10:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=os2DcOufc1w7k6/fvSQVXnoxolQKevBGIBmVDrHcZJM=;
	b=PDdaezvSteAYLWRrW3IC/ILF6Inu8pi9pYn9TtbwVzMef859MX+V7zoO7Y3fIiJ8PO7N
	aLtJIV8AnFY/DXmVVns5rYUOPdsLNc9jxQjXzHX7mQZP2I1w3HqQFXmbw4ZaHy5YVLWf
	e6/s+CB889Fc/cQKTpExkYP+vDjesqAce1oEmMHdJ6EBJx+YWiKLfI0mqFIX69pSHWV8
	bzq89LP1YzzEvCeriPv4gnD4Z1RX2mvjf3RaFv//Ftlq2NaT/F5n6ZM+HDgpXhe7cEO1
	+M0d0bPOf9jdMG5q5D7gCX/iByrz5Ml5nbFLggZbYyjj9eQSCmnekS3Blu0Yvs/cQPDY
	QA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2g576pgb6p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:00:59 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FA0wJv028145
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:00:59 GMT
Received: from abhmp0006.oracle.com (abhmp0006.oracle.com [141.146.116.12])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w1FA0wJu026712;
	Thu, 15 Feb 2018 10:00:58 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:00:58 -0800
Date: Thu, 15 Feb 2018 11:00:54 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 02/10] Make arch-specific linux.h include guards
	architecture unique
Message-ID: <20180215100054.GI19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-3-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-3-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=702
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
X-List-Received-Date: Thu, 15 Feb 2018 10:01:06 -0000

On Thu, Feb 01, 2018 at 06:18:50PM +0000, Leif Lindholm wrote:
> Replace uses of GRUB_LINUX_MACHINE_HEADER and GRUB_LINUX_CPU_HEADER
> with GRUB_<arch>_LINUX_HEADER include guards to prevent issues when
> including more than one of them.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

