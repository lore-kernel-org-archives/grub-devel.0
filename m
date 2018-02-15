Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGIL-0005IH-DW
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 04:57:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46274)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGIJ-0005DK-BC
	for grub-devel@gnu.org; Thu, 15 Feb 2018 04:57:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGIG-0002dt-AF
	for grub-devel@gnu.org; Thu, 15 Feb 2018 04:57:35 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:34140)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGIG-0002dh-0Z
	for grub-devel@gnu.org; Thu, 15 Feb 2018 04:57:32 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1F9vFpP006246; Thu, 15 Feb 2018 09:57:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=6/aB2ic/tef1bJKuCGOC1qhYFnYrBViekS3zEGmkZqs=;
	b=MqVWmaxrI7HkM1B6y7qPwvut4Z2rQUdCVVUULk5nYwjh17IK1uYDqV3UlseqTxgtIRT0
	FWnJLLLdyRnPtCaEkniDxzMnApqc1cSE80tOa6prkjlRRWfAGJyUN/ptlgP3xeYwoKDw
	m7ZEJjezlGFYUfmaXiINN7IRsA4g7DABIniy9ZI86aRSmm+faZ/JbDwSfrnKhKZ583+N
	mR2kh0IgLzmHftD6Y/1gyda0BkKFK01HiGCw9d+E9L4rS150BxZtB/pwcpR1vCi/sRCR
	HUEvQ2IYo715136R3BJoLY2Q5ttG7asJc+mwA69Np5oc2fp5Y6+RF2D74RpD4GWGK57A
	AA== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp2120.oracle.com with ESMTP id 2g57b4g8fy-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 09:57:23 +0000
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w1F9vMaf011708
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 09:57:22 GMT
Received: from abhmp0014.oracle.com (abhmp0014.oracle.com [141.146.116.20])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1F9vLvi025565;
	Thu, 15 Feb 2018 09:57:21 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 01:57:20 -0800
Date: Thu, 15 Feb 2018 10:57:16 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 01/10] arm64/efi: move EFI_PAGE definitions to efi/memory.h
Message-ID: <20180215095716.GH19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-2-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-2-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=886
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150125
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
X-List-Received-Date: Thu, 15 Feb 2018 09:57:36 -0000

On Thu, Feb 01, 2018 at 06:18:49PM +0000, Leif Lindholm wrote:
> The EFI page definitions and macros are generic and should not be confined
> to arm64 headers - so move to efi/memory.h.
> Also add EFI_PAGE_SIZE macro.
>
> Update loader sources to reflect new header location.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

