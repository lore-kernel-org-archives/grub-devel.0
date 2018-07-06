Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbU8k-00064b-T8
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 13:03:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48645)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbU8j-00064V-Cq
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:03:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbU8g-0000Rl-7a
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:03:25 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:41464)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbU8f-0000R1-Ub
	for grub-devel@gnu.org; Fri, 06 Jul 2018 13:03:22 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66Grm9F147297; Fri, 6 Jul 2018 17:03:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=6mbG90kEQ5lvY6w3USNoaemPnKIqREZunJnGnE6XZOc=;
	b=5ZlG/uM0q8sId4eeEqXXKeqZVf8QXZXHw93vGJ0vB0EbiFf128SRkOqgW0KTUPzXnRU5
	FwN1nOfXSjFaHQdT2oAgHC8JQL2SBw4zQz51S9vfFn/zHoa2y1TqS8dzTKUlDkG2R2X2
	75WqKDPW/CA2jnVwGVqWJ6Our9sZX34Db8EXDZS10wc0rHMy/JqydKXtWtUvMocFIpO2
	biAalisbNQNO/cBR7D/tUOOX+V4SINtiYIsgkL4dEbu6ZWJz7XeOppoDUuWMkn4esAi4
	vBI4tTc6O6XVeXlNHRyiJnZ9+e3sN4QMQy52/W3sjE2dx4zT3Cq4QqywEemQMBvc1jvt
	yA== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2k0dnjtecw-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 17:03:20 +0000
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w66H3JWo025436
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 17:03:19 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w66H3IZm017748;
	Fri, 6 Jul 2018 17:03:19 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 10:03:18 -0700
Date: Fri, 6 Jul 2018 19:00:57 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 4/6] arm/efi: switch to arm64 linux loader
Message-ID: <20180706170057.GT26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-5-leif.lindholm@linaro.org>
	<20180706154821.GP26572@olila.local.net-space.pl>
	<20180706163059.di4khessjouo6ato@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706163059.di4khessjouo6ato@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=772
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060188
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
X-List-Received-Date: Fri, 06 Jul 2018 17:03:26 -0000

On Fri, Jul 06, 2018 at 05:30:59PM +0100, Leif Lindholm wrote:
> On Fri, Jul 06, 2018 at 05:48:21PM +0200, Daniel Kiper wrote:
> > On Wed, Jun 27, 2018 at 06:17:18PM +0100, Leif Lindholm wrote:
> > > Switch over to the EFI-stub aware arm64 loader for 32-bit ARM platforms.
> >
> > Hmmm... Does it mean that ARM64 EFI stub can work on 32-bit ARM platforms?
>
> No, the architecture explicitly prevents it.
>
> But they share much of the code in the kernel, so the linux loader can
> share most of the code in grub.

Ahhh... OK then. However, please tell us this in the commit message
because at first sight it is not clear.

Daniel

