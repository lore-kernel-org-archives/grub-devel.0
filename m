Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gD9nw-0006zv-Uz
	for mharc-grub-devel@gnu.org; Thu, 18 Oct 2018 11:01:41 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47227)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9ns-0006xr-VX
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:01:38 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gD9nl-00023S-QW
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:01:36 -0400
Received: from userp2120.oracle.com ([156.151.31.85]:54594)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gD9nj-0001gg-Ul
	for grub-devel@gnu.org; Thu, 18 Oct 2018 11:01:28 -0400
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w9IExTit089106; Thu, 18 Oct 2018 15:01:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=Wl3Mtacil3TtZLsnPXNOOJpNFtsEYKSqfj2zI5OHr2I=;
	b=rhT83kG+TuMdmuixpQB/Gb1eASgKDXGKa/Y7eLVJIhTJlQlOmQfw6ZeI0x402RXwP3mN
	H+02wtzSDmKQ6buvBn8BfizmnnMUl2cYtoEjDMjTUW76Pd5HL3PlMY3vVeB7+9/NEBqD
	nk+snpLlKW3IuHV1xdgZc6NY5wzqTHMpjVqadXDoI+KZ1K1LS5n38dO0KGeT/QBqn6vj
	fns31G6TSOVIKBIbQdfwIi/zwzw27ZhYAqN/UcnpST4lAu3DOmSl+Oc+5DpD1O9xLSpK
	70+ww3ffcjGVXwhYplHg1rA8LgX+BP3D11ZGtRWA6hY95yA48Cgk+zxVO8KFDrphTcgZ
	3A== 
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp2120.oracle.com with ESMTP id 2n39brpxyu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 18 Oct 2018 15:01:08 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id w9IF1888012836
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 18 Oct 2018 15:01:08 GMT
Received: from abhmp0004.oracle.com (abhmp0004.oracle.com [141.146.116.10])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w9IF17Wq029199;
	Thu, 18 Oct 2018 15:01:07 GMT
Received: from olila.i.net-space.pl (/10.175.199.59)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 18 Oct 2018 08:01:06 -0700
Date: Thu, 18 Oct 2018 17:01:02 +0200
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com,
	hans@knorrie.org
Subject: Re: [PATCH v2 02/18] loader/linux: support passing rsdp address via
	boot params
Message-ID: <20181018150102.GD5225@olila.i.net-space.pl>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-3-jgross@suse.com>
	<20181018141323.GB4549@olila.i.net-space.pl>
	<7e26afb1-8319-9224-aba7-f4e047444818@suse.com>
	<20181018143033.GF4549@olila.i.net-space.pl>
	<49a5d095-4425-f0a8-1a79-cc1284824908@suse.com>
	<20181018144825.GB5225@olila.i.net-space.pl>
	<8e1acf51-e5de-c068-d446-d6011a60fbe9@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8e1acf51-e5de-c068-d446-d6011a60fbe9@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9049
	signatures=668683
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1807170000 definitions=main-1810180130
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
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
X-List-Received-Date: Thu, 18 Oct 2018 15:01:38 -0000

On Thu, Oct 18, 2018 at 04:53:01PM +0200, Juergen Gross wrote:
> On 18/10/2018 16:48, Daniel Kiper wrote:
> > On Thu, Oct 18, 2018 at 04:36:28PM +0200, Juergen Gross wrote:
> >> On 18/10/2018 16:30, Daniel Kiper wrote:
> >>> On Thu, Oct 18, 2018 at 04:18:26PM +0200, Juergen Gross wrote:
> >>>> On 18/10/2018 16:13, Daniel Kiper wrote:
> >>>>> On Tue, Oct 09, 2018 at 01:03:01PM +0200, Juergen Gross wrote:
> >>>>>> Xen PVH guests will have the RSDP at an arbitrary address. Support that
> >>>>>> by passing the RSDP address via the boot parameters to Linux.
> >>>>>>
> >>>>>> The new protocol version 2.14 requires to set version to 0x8000 ored
> >>>>>> with the actually use protocol version (the minimum of the kernel
> >>>>>> supplied protocol version and the grub2 supported protocol version)
> >>>>>> if 2.14 or higher are in effect.
> >>>>>>
> >>>>>> Signed-off-by: Juergen Gross <jgross@suse.com>
> >>>>>> ---
> >>>>>> V2: add oring 0x8000 to version field
> >>>>>> ---
> >>>>>>  grub-core/loader/i386/linux.c | 9 +++++++++
> >>>>>>  include/grub/i386/linux.h     | 5 ++++-
> >>>>>>  2 files changed, 13 insertions(+), 1 deletion(-)
> >>>>>>
> >>>>>> diff --git a/grub-core/loader/i386/linux.c b/grub-core/loader/i386/linux.c
> >>>>>> index 4eab55a2d..f96309476 100644
> >>>>>> --- a/grub-core/loader/i386/linux.c
> >>>>>> +++ b/grub-core/loader/i386/linux.c
> >>>>>> @@ -35,6 +35,7 @@
> >>>>>>  #include <grub/i18n.h>
> >>>>>>  #include <grub/lib/cmdline.h>
> >>>>>>  #include <grub/linux.h>
> >>>>>> +#include <grub/machine/kernel.h>
> >>>>>
> >>>>> Probably this change belongs to another patch.
> >>>>
> >>>> I don't think so.
> >>>
> >>> You do not add anything to this header here and out of the blue you
> >>> include it in this file. So, why it is needed here?
> >>
> >> Ah, now I see your problem.
> >>
> >> machine/kernel.h will be the header which eventually defines
> >> GRUB_KERNEL_USE_RSDP_ADDR.
> >
> > So, please move this to the proper patch.
>
> Okay, if you like that better.

Yes, I will. Thanks!

Daniel

