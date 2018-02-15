Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1emGub-00025g-9L
	for mharc-grub-devel@gnu.org; Thu, 15 Feb 2018 05:37:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54052)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGuZ-000242-GU
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:37:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1emGuT-00016W-Vu
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:37:07 -0500
Received: from aserp2120.oracle.com ([141.146.126.78]:56930)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1emGuT-00016F-Ny
	for grub-devel@gnu.org; Thu, 15 Feb 2018 05:37:01 -0500
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w1FAVtME139951; Thu, 15 Feb 2018 10:37:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=l1ypeT403fvcQNipMr3Y1/IjrAwfgOT24k9wjO7ok1A=;
	b=B0k4xsuCJf6/iOb1BsJob7NZSC6MC7pivA/TtF8xpA6nMzHcf8p7lpxRvbfeq6kV2X9U
	ko0YPvPZ/21PeKjea3tp8sajWQDVEfQVzKC15OvJxfNdZMDwjcGvovolCQ9J78SNveJS
	+O3iF3OdB21Yh/PLTMDe9eQxb1jaaRlbCBdEL0E+LH/byGTiNf0DbrIcfS9zfsAB283l
	pCQNxxXg9s7LwHhdp8PSA7W7hQg2uOO1TNfzVZUzHeLWs/KFG7G+zN9F+4+2qNAxQmeK
	kSjCSvH/ORdSjm2B7PZSy+cnj/gFXxQPkxaMIs74akLBnPfjxG8p16QtoS2tVTgPF27P
	rQ== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2g58ecg33c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 15 Feb 2018 10:37:00 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w1FAVxWG022941
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Thu, 15 Feb 2018 10:32:00 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w1FAVxI5011240;
	Thu, 15 Feb 2018 10:31:59 GMT
Received: from olila.local.net-space.pl (/10.175.214.62)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 15 Feb 2018 02:31:59 -0800
Date: Thu, 15 Feb 2018 11:31:55 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 10/10] commands/file: use definitions from arm64/linux.h
Message-ID: <20180215103155.GQ19041@olila.local.net-space.pl>
References: <20180201181858.1472-1-leif.lindholm@linaro.org>
	<20180201181858.1472-11-leif.lindholm@linaro.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180201181858.1472-11-leif.lindholm@linaro.org>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8805
	signatures=668671
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=948
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1802150131
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic] [fuzzy]
X-Received-From: 141.146.126.78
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
X-List-Received-Date: Thu, 15 Feb 2018 10:37:08 -0000

On Thu, Feb 01, 2018 at 06:18:58PM +0000, Leif Lindholm wrote:
> Clean up code for matching IS_ARM64 slightly by making use of struct
> linux_arm_kernel_header and GRUB_LINUX_ARM64_MAGIC_SIGNATURE.
>
> Signed-off-by: Leif Lindholm <leif.lindholm@linaro.org>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

