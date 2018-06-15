Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fTlMv-0006xc-6u
	for mharc-grub-devel@gnu.org; Fri, 15 Jun 2018 05:50:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50629)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fTlMt-0006wA-1J
	for grub-devel@gnu.org; Fri, 15 Jun 2018 05:50:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fTlMp-0006BU-3H
	for grub-devel@gnu.org; Fri, 15 Jun 2018 05:50:07 -0400
Received: from aserp2130.oracle.com ([141.146.126.79]:50952)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fTlMo-00069q-RU
	for grub-devel@gnu.org; Fri, 15 Jun 2018 05:50:03 -0400
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w5F9mx3J007296; Fri, 15 Jun 2018 09:50:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=FkuFvd2mOebXjDIboT7tMMLbXqK59l7hZ2/tQC3A9/s=;
	b=SSTvrZFnw9CzBetD/AQ5Yt+j53HOuTgtXDhfpUTXc9j2XTRWgKaAnoho2lGljIlbtlL/
	4tsPc9/nKy3tslNm3stSu1gZV+xo8+cb9XHM5l8AiRfnFXXbIzTlrAfEg21Uxw2IMqAs
	x9N61viStiSsfVIl9ApleYCmhuFFEqeAvGBC/vyYB/B9FMaLSgSY3CRCHMxN4cY8ONi3
	G7c47Pc+USTuSXVo4+QeMErE6Ew/7NJXm/l1HY5z6+aPMClJxWn+8MirzPpfU8Q+JRtK
	5HiLj+URoyVxBty8nIpI+N5+CyLh6F0exeZHPD7bBMo6O27tHXugRuzdn7meFRN5XDjY
	Dw== 
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp2130.oracle.com with ESMTP id 2jk0xr0b75-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 15 Jun 2018 09:50:00 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w5F9nxw8023764
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 15 Jun 2018 09:49:59 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w5F9nw35020185;
	Fri, 15 Jun 2018 09:49:58 GMT
Received: from olila.local.net-space.pl (/10.175.219.132)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 15 Jun 2018 02:49:58 -0700
Date: Fri, 15 Jun 2018 11:49:54 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH 0/2] efi/fdt: set #address-cells/#size-cells on empty tree
Message-ID: <20180615094954.GM20016@olila.local.net-space.pl>
References: <20180611162459.9178-1-leif.lindholm@linaro.org>
	<20180614133813.GJ6436@router-fw-old.local.net-space.pl>
	<20180614153734.nee62hy6yrnflfib@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180614153734.nee62hy6yrnflfib@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8924
	signatures=668702
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1805220000 definitions=main-1806150106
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
X-List-Received-Date: Fri, 15 Jun 2018 09:50:08 -0000

On Thu, Jun 14, 2018 at 04:37:34PM +0100, Leif Lindholm wrote:
> On Thu, Jun 14, 2018 at 03:38:13PM +0200, Daniel Kiper wrote:
> > On Mon, Jun 11, 2018 at 05:24:57PM +0100, Leif Lindholm wrote:
> > > Set #address-cells and #size-cells properties (to 2) for ARM*/UEFI
> > > systems when creating an empty DT at boot time. This resolves an issue
> > > seen in the wild with kexec on certain 64-bit ARM systems.
> > >
> > > First part is moving out the prop_entry_size macro from lib/fdt.c
> > > and make it available in <grub/fdt.h> (with the required name
> > > change).
> > >
> > > Second part is adding the two properties to the empty tree.
> >
> > In general LGTM. Though I would prefer "?" instead of "if" in patch #2.
> > Or at least drop curly braces. Anyway, if you are OK with proposed
> > changes I can incorporate them before push.
>
> I thought the added additional bits made the ternary a bit painful,
> but I'd be happy for you to get rid of the braces (TianoCore coding

Granted! I will drop the braces.

> style is making me use those more heavily :)

:-)))

If there are no objections I apply the patches in a week or so.

Daniel

