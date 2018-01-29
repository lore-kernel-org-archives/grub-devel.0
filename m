Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eg8M3-0002zC-D6
	for mharc-grub-devel@gnu.org; Mon, 29 Jan 2018 07:16:07 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43095)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eg8M1-0002x8-39
	for grub-devel@gnu.org; Mon, 29 Jan 2018 07:16:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eg8Lw-0006vF-4C
	for grub-devel@gnu.org; Mon, 29 Jan 2018 07:16:05 -0500
Received: from aserp2130.oracle.com ([141.146.126.79]:53912)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eg8Lv-0006tt-T9
	for grub-devel@gnu.org; Mon, 29 Jan 2018 07:16:00 -0500
Received: from pps.filterd (aserp2130.oracle.com [127.0.0.1])
	by aserp2130.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	w0TCCSWe073105; Mon, 29 Jan 2018 12:15:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2017-10-26;
	bh=Tlhs/cOwHhduF1J9CjHGJ/9XS6wrL/dtPNzsWGcluzI=;
	b=XNgt5COXdDlk+UrFyz8XEw6+VWlktiCVi/zyPvELfPXFljFXwHJvevN95wPTJKxeclOi
	sP3ilVDwUHxtg3bTgsDtufJgC4hB/8bToXT3LYzC/DGzpKmgHUaYTg4MDr1TnvNDqEbH
	2rBaBt8+t96pnI7ukvTgkv1Q//x9mTw9Q02AIAbufj0Nqp2/YkGZHFCcrO3k2V1EBLD5
	XP0wVMwGJbRYlHcwOhhxgwsFZ/53Y9LTS6p7m4PYdmpfz2HazB/L4I6XcEgy5xtHCTJF
	bHZMZWrDvtSu1t2k02JoYbx1Ge3COzOFoV+cSwLQkKEpunBlhVGV6Eo3bOk2mB0QZvOn
	qw== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by aserp2130.oracle.com with ESMTP id 2ft11pgth4-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 29 Jan 2018 12:15:56 +0000
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id w0TCFt0R018779
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Mon, 29 Jan 2018 12:15:55 GMT
Received: from abhmp0010.oracle.com (abhmp0010.oracle.com [141.146.116.16])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id w0TCFs5O012729;
	Mon, 29 Jan 2018 12:15:54 GMT
Received: from olila.local.net-space.pl (/10.175.182.146)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 29 Jan 2018 04:15:53 -0800
Date: Mon, 29 Jan 2018 13:15:49 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 0/8] xen: add pvh guest support
Message-ID: <20180129121549.GG16863@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171130210309.GC16962@olila.local.net-space.pl>
	<48481317-be7a-f91b-8e88-d8270eeee1eb@suse.com>
	<20171201111250.GF16962@olila.local.net-space.pl>
	<20171214111952.GH4531@olila.local.net-space.pl>
	<3e5282dd-c819-5963-52a9-77bc18832ea5@suse.com>
	<20171214113237.GJ4531@olila.local.net-space.pl>
	<f18b85e9-5bfd-8e6a-f939-46f20cf25d95@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f18b85e9-5bfd-8e6a-f939-46f20cf25d95@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=8788
	signatures=668655
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1711220000 definitions=main-1801290165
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
X-List-Received-Date: Mon, 29 Jan 2018 12:16:06 -0000

On Thu, Dec 14, 2017 at 12:44:36PM +0100, Juergen Gross wrote:
> On 14/12/17 12:32, Daniel Kiper wrote:
> > On Thu, Dec 14, 2017 at 12:26:02PM +0100, Juergen Gross wrote:
> >> On 14/12/17 12:19, Daniel Kiper wrote:
> >>> On Fri, Dec 01, 2017 at 12:12:50PM +0100, Daniel Kiper wrote:
> >>>> On Fri, Dec 01, 2017 at 06:37:37AM +0100, Juergen Gross wrote:
> >>>>> On 30/11/17 22:03, Daniel Kiper wrote:
> >>>>>> On Wed, Nov 29, 2017 at 02:46:42PM +0100, Juergen Gross wrote:
> >>>>>>> This patch series adds support for booting Linux as PVH guest.
> >>>>>>>
> >>>>>>> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
> >>>>>>> platform grub is booted as a standalone image directly by Xen.
> >>>>>>>
> >>>>>>> For booting Linux kernel it is using the standard linux kernel
> >>>>>>> loader. The only modification of the linux loader is to pass the
> >>>>>>> ACPI RSDP address via boot parameters to the kernel, as that table
> >>>>>>> might not be located at the usual physical address just below 1MB.
> >>>>>>>
> >>>>>>> As the related Linux kernel patches are not yet accepted please
> >>>>>>> wait for this to happen before applying the series.
> >>>>>>
> >>>>>> So, may I review the patches or should I hold on? And could you
> >>>>>> provide a link to the "Linux kernel patches" mentioned above?
> >>>>>
> >>>>> Please review!
> >>>>
> >>>> Will do in a week or so.
> >>>
> >>> Swamped by some urgent internal work. I will try to review this before
> >>> Xmas but if it do not happen then I will do it in the first halt of
> >>> January. Sorry for delays.
> >>
> >> Thanks.
> >>
> >> BTW: the Linux kernel patches have been accepted by the x86 maintainers.
> >
> > Perfect! Could you send me their commit ids?
>
> Right now they are in the tip tree in the x86/boot branch:
>
> git://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git x86/boot
>
> Commit-Ids are:
> 2f74cbf947f45fa082dda8eac1a1f1299a372f49
> 0c89cf36424f7c1177de8a5712514d7cc2eb369f
> 88750a6c33f813b815516990f01fb5ee488c477e
> 930ba49b2ce7b09a5eddc21385fd944ba6b4e829

My schedule was completely destroyed by many unexpected work and family
issues. It looks that I am recovering slowly. I am going to take a look
at the patches in a week or two. Should I review these ones or are you
going to post something new?

Sorry for delays.

Daniel

