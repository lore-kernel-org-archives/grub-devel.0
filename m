Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hL2GW-0001mt-Bc
	for mharc-grub-devel@gnu.org; Mon, 29 Apr 2019 05:08:00 -0400
Received: from eggs.gnu.org ([209.51.188.92]:33538)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hL2GT-0001k0-Rn
	for grub-devel@gnu.org; Mon, 29 Apr 2019 05:07:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1hL2GR-0003Oy-6T
	for grub-devel@gnu.org; Mon, 29 Apr 2019 05:07:57 -0400
Received: from userp2130.oracle.com ([156.151.31.86]:37972)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1hL2GQ-0003O9-TM
	for grub-devel@gnu.org; Mon, 29 Apr 2019 05:07:55 -0400
Received: from pps.filterd (userp2130.oracle.com [127.0.0.1])
	by userp2130.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3T94Own039981; Mon, 29 Apr 2019 09:07:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=XNXrj21xffA6yT20y0Wgi9GfnKsoPPCI5oINNfU36RQ=;
	b=lKmgwG6wR2fYtwV5mTh5D4rvEkVHgBaEOd6L2+psCeIlNKeDi98PkBWrtyiCxxiqUDWU
	wkRvKoq23mG+efCkOs3TVIN+KL6qgyDt5jiKG4oxiPwSWwv3tbl7Be4dTZxn4eHf/46b
	+iwp+AgchEJr+Hq1zHWpu1DMoFaa86lXuCWK5+1vt0R9Eo8cDCNBl93HYbyeO5DNtqex
	d0O1leiTRyTNt4moQmglEGKZmnVOTB2ECytNn/9627huIAhen+h5nDa0JVTlPKTGfw5K
	WjklYbc1Ki0FNuYt9Jmd+10tg+yvCMZuSnmAFFAPdNf3PvsVZU81KZJ9FJzUkqAwNy1C
	Bg== 
Received: from aserp3030.oracle.com (aserp3030.oracle.com [141.146.126.71])
	by userp2130.oracle.com with ESMTP id 2s5j5tsuk0-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 29 Apr 2019 09:07:39 +0000
Received: from pps.filterd (aserp3030.oracle.com [127.0.0.1])
	by aserp3030.oracle.com (8.16.0.27/8.16.0.27) with SMTP id
	x3T96cQw193274; Mon, 29 Apr 2019 09:07:39 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by aserp3030.oracle.com with ESMTP id 2s4d49um3m-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 29 Apr 2019 09:07:39 +0000
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by aserv0121.oracle.com (8.14.4/8.13.8) with ESMTP id x3T97ZDd023958;
	Mon, 29 Apr 2019 09:07:36 GMT
Received: from tomti.i.net-space.pl (/10.175.189.51)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 29 Apr 2019 02:07:35 -0700
Date: Mon, 29 Apr 2019 11:07:31 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Alexander Graf <agraf@csgraf.de>
Cc: grub-devel@gnu.org, Leif Lindholm <leif.lindholm@linaro.org>,
	Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Julien ROBIN <julien.robin28@free.fr>,
	Steve McIntyre <steve@einval.com>, Colin Watson <cjwatson@ubuntu.com>
Subject: Re: [PATCH] arm: Align section alignment with manual relocation
	offset code
Message-ID: <20190429090731.bbd5bszi7yve7l2u@tomti.i.net-space.pl>
References: <20190427225542.15050-1-agraf@csgraf.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190427225542.15050-1-agraf@csgraf.de>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9241
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=915
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1904290067
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9241
	signatures=668685
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0
	priorityscore=1501 malwarescore=0
	suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 clxscore=1011
	lowpriorityscore=0 mlxscore=0 impostorscore=0 mlxlogscore=940
	adultscore=0
	classifier=spam adjust=0 reason=mlx scancount=1 engine=8.0.1-1810050000
	definitions=main-1904290067
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Mon, 29 Apr 2019 09:07:59 -0000

On Sun, Apr 28, 2019 at 12:55:42AM +0200, Alexander Graf wrote:
> The arm relocation code has a manual special case for EFI binaries to
> add the natural alignment to its own relocation awareness.
>
> Since commit a51f953f4ee87 ("mkimage: Align efi sections on 4k
> boundary") we changed that alignment from 0x400 to 0x1000 bytes. Reflect
> the change in that branch that we forgot as well.
>
> This fixes running 32bit arm grub efi binaries for me again.
>
> Fixes: a51f953f4ee87 ("mkimage: Align efi sections on 4k boundary")
> Reported-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
> Reported-by: Steve McIntyre <steve@einval.com>
> Signed-off-by: Alexander Graf <agraf@csgraf.de>

Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

However, I will apply this patch if I get some Tested-by and I am sure
that other EFI targets are not affected.

Daniel

PS FYI, I am on vacation this week. So, I will take care about
   urgent stuff only. Sorry about that.

