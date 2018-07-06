Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fbU3b-0004lu-A7
	for mharc-grub-devel@gnu.org; Fri, 06 Jul 2018 12:58:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47572)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbU3Y-0004ln-Q4
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:58:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1fbU3V-0002jx-LP
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:58:04 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:50856)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1fbU3V-0002jB-Ba
	for grub-devel@gnu.org; Fri, 06 Jul 2018 12:58:01 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w66GsKOr182211; Fri, 6 Jul 2018 16:57:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=Pqqpyy1KT+OiPNgJwMeKjq9mhNiwrRAcFtyTYcc4tFM=;
	b=UoloPfJ4D0LlqZpwHBIL5eBVzaqQ9OVCVLA3O+PfPnX+wHyBW1hFMoiH22aJty5OblTl
	ONiq4zdzKt2u2AYmDDN/PYY0FNHHGqdRLYA2CYgAhHoiZvPNS1mcwNF/FQMJytu9k4x9
	gnuJTtFyhyqJPH4OZf6h37VJapPPIAbL5PypXt4yTuW8t30R486/Pa71/ymW8Zte1Cg4
	H2GZnsdylXJ85tzcNE9BS/HKjDaq8AHeVwLPwP3SCMAGi1olF1lZVu1PK+GEVUeH+9DK
	OxWLIvBBVrFRxDXDast9HX0bWkQIl5PdJkiVWDfrD1zhNYe5rPH6wWGhmHY2TgffLtBe
	Vg== 
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by aserp2120.oracle.com with ESMTP id 2k0dntaf6n-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 06 Jul 2018 16:57:59 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by userv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w66GvwiJ029336
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 6 Jul 2018 16:57:58 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id w66GvvrX014214;
	Fri, 6 Jul 2018 16:57:58 GMT
Received: from olila.local.net-space.pl (/10.175.201.76)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 06 Jul 2018 09:57:57 -0700
Date: Fri, 6 Jul 2018 18:55:51 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: grub-devel@gnu.org
Subject: Re: [PATCH v3 1/6] efi: add central copy of grub_efi_find_mmap_size
Message-ID: <20180706165551.GS26572@olila.local.net-space.pl>
References: <20180627171720.27028-1-leif.lindholm@linaro.org>
	<20180627171720.27028-2-leif.lindholm@linaro.org>
	<20180706150045.GM26572@olila.local.net-space.pl>
	<20180706162117.xljs52leaozqq3km@bivouac.eciton.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20180706162117.xljs52leaozqq3km@bivouac.eciton.net>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8945
	signatures=668704
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=672
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1806210000 definitions=main-1807060188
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
X-List-Received-Date: Fri, 06 Jul 2018 16:58:05 -0000

On Fri, Jul 06, 2018 at 05:21:17PM +0100, Leif Lindholm wrote:
> On Fri, Jul 06, 2018 at 05:00:45PM +0200, Daniel Kiper wrote:
> > On Wed, Jun 27, 2018 at 06:17:15PM +0100, Leif Lindholm wrote:
> > > There are several implementations of this function in the tree.
> > > Add a central version in grub-core/efi/mm.c.
> >
> > I am happy with the code itself but I am not sure why you are
> > not replacing these "several implementations of this function"
> > in the existing code. I would like to see a patch which does that.
>
> I am happy to submit further cleanup patches once this set gets in,
> but this is a fundamental change in behaviour compared to those other
> bits of code (which I do not exercise or use). It is also a
> fundamental change in behaviour compared to the previous version
> submitted. I feel a temporary duplication minimises risk of further
> disruption.

OK, I will take this patch if you promise to fix this in separate patch
series later. Later means weeks not years. Of course I am happy to help
with this.

Daniel

