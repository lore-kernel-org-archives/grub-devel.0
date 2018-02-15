Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGQ0-0002xU-Oe
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:05:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47644)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGPy-0002x3-Pr
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:05:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGPt-00088Y-2I
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:05:30 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:37458)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGPr-00086E-3R
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:05:24 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1F9vFBs154991; Thu, 15 Feb 2018 10:05:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=ca4k1G+Bx4JiR+r82EGTwNL2lrJ+18ZjuNojAGo2/xs=;
	b=A9/SgJ1QKoWGGZguaMjEESyaOE+Ka6MCyLnPwdwZd4+/OZTO6xtKc9+CCgQbs2hPLlFr
	sCGkIc9Mbezh/hPHjHDA0mbwbNrw8UjwzI7Anb4z57xRLCmQgott5uL1YQpSvpKlmGN8
	BtJlao16zI5Rni7t8utdtMzAA+x/xTSlapgqK6i/Wb++kgNAUQMuGw/06vWJurLiCrdO
	+eFD8VdqJW9xxRrz7oEX5iPyPkRmxCQuzPvbk5aiDU+WjsR41AARUF4BP5V4NyeUF0uQ
	gAfKIrBB0ROiZuA+aqN36MRfUCGQNCosApBjx8n+XNazRTxLRCHT83l85h2C5VRRB/VO
	kg== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp2130.oracle.com with ESMTP id 2g576pgbqk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:05:21 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1FA5LO2012982
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:05:21 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FA5KWx028938;
	Thu, 15 Feb 2018 10:05:20 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:05:20 -0800
Date: Thu, 15 Feb 2018 11:05:16 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 03/10] make GRUB_LINUX_MAGIC_SIGNATURE
	architecture-specific
Message-ID: <20180215100516.GJ19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-4-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-4-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=877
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
X-List-Received-Date: Thu, 15 Feb 2018 10:05:31 -0000

On Thu, Feb 01, 2018 at 06:18:51PM +0000, Leif Lindholm wrote:
> Rename GRUB_LINUX_MAGIC_SIGNATURE GRUB_LINUX_I386_MAGIC_SIGNATURE,

Missing "to" between GRUB_LINUX_MAGIC_SIGNATURE and GRUB_LINUX_I386_MAGIC_SIGNATURE.
I will fix it during commit.

> to be usable in code that supports more than one image type.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Otherwise Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

