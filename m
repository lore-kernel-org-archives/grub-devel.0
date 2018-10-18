Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD9bP-0003XW-Vk
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 10:48:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41493)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9bN-0003W1-SP
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:48:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9bK-0001eo-FJ
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:48:41 -0400
Received: from aserp2120.oracle.com ([141.146.126.78]:56572)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gD9bK-0001cy-6i
	for grub-devel@gnu.org; Thu, 18 Oct 2018 10:48:38 -0400
Received: from pps.filterd (aserp2120.oracle.com [127.0.0.1])
	by aserp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IEhvQS128964; Thu, 18 Oct 2018 14:48:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=/FoetTRABjXlGJ+HdrXmlKLO3fhenuVwMWMM3bhDF0o=;
	b=Tk5SiY2YS00ZKtMB17wMl9RMaSvVfaTBvwcLAWe5IzGhF2TTa++P2EEBIlrlofwUqPhL
	D+W7U14+uUO6iZSEEmsvp6aPyk/0gEwJEhrRWSkePRZkgiiWiMehWKRlb/ZquuRFRS3P
	vW74ljolE2B33JyWnmBMi5AoM4xmolPE2o3Dv5qMG2s1HE5TUYPIEY33au8Vd7hpKlYT
	IvFRRbP1KW5s/oDsnNC8GC3MxQal9hzcypjHuz4SCZECtrFdsTaLzDHht43yAC1A3qxw
	qiGzNVVoNcDwU5e924U+mdQVaREJZKn7HQdkOQ2wj9OsnhAs2qyv1nxdU28CfuQConj3
	Yg== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2120.oracle.com with ESMTP id 2n38nqeydk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 14:48:36 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w9IEmUeW019339
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 14:48:30 GMT
Received: from abhmp0013.oracle.com (abhmp0013.oracle.com [141.146.116.19])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9IEmTet021882;
	Thu, 18 Oct 2018 14:48:29 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 07:48:29 -0700
Date: Thu, 18 Oct 2018 16:48:25 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 02/18] loader/linux: support passing rsdp address via
	boot params
Message-ID: <20181018144825.GB5225@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-3-jgross@suse.com>
	<20181018141323.GB4549@olila.i.net-space.pl>
	<7e26afb1-8319-9224-aba7-f4e047444818@suse.com>
	<20181018143033.GF4549@olila.i.net-space.pl>
	<49a5d095-4425-f0a8-1a79-cc1284824908@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <49a5d095-4425-f0a8-1a79-cc1284824908@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180128
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Thu, 18 Oct 2018 14:48:42 -0000

On Thu, Oct 18, 2018 at 04:36:28PM +0200, Juergen Gross wrote:
> On 18/10/2018 16:30, Daniel Kiper wrote:
> > On Thu, Oct 18, 2018 at 04:18:26PM +0200, Juergen Gross wrote:
> >> On 18/10/2018 16:13, Daniel Kiper wrote:
> >>> On Tue, Oct 09, 2018 at 01:03:01PM +0200, Juergen Gross wrote:
> >>>> Xen PVH guests will have the RSDP at an arbitrary address. Support that
> >>>> by passing the RSDP address via the boot parameters to Linux.
> >>>>
> >>>> The new protocol version 2.14 requires to set version to 0x8000 ored
> >>>> with the actually use protocol version (the minimum of the kernel
> >>>> supplied protocol version and the grub2 supported protocol version)
> >>>> if 2.14 or higher are in effect.
> >>>>
> >>>> Signed-off-by: Juergen Gross <jgross@suse.com>
> >>>> ---
> >>>> V2: add oring 0x8000 to version field
> >>>> ---
> >>>>  grub-core/loader/i386/linux.c | 9 +++++++++
> >>>>  include/grub/i386/linux.h     | 5 ++++-
> >>>>  2 files changed, 13 insertions(+), 1 deletion(-)
> >>>>
> >>>> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> >>>> index 4eab55a2d..f96309476 100644
> >>>> --- a/grub-core/loader/i386/linux.c
> >>>> +++ b/grub-core/loader/i386/linux.c
> >>>> @@ -35,6 +35,7 @@
> >>>>  #include <grub/i18n.h>
> >>>>  #include <grub/lib/cmdline.h>
> >>>>  #include <grub/linux.h>
> >>>> +#include <grub/machine/kernel.h>
> >>>
> >>> Probably this change belongs to another patch.
> >>
> >> I don't think so.
> >
> > You do not add anything to this header here and out of the blue you
> > include it in this file. So, why it is needed here?
>
> Ah, now I see your problem.
>
> machine/kernel.h will be the header which eventually defines
> GRUB_KERNEL_USE_RSDP_ADDR.

So, please move this to the proper patch.

Daniel

