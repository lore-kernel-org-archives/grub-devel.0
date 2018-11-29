Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gSLs4-0002Ur-PB
	for mharc-grub-devel@gnu.org; Thu, 29 Nov 2018 07:56:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47395)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLs2-0002Uh-88
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:56:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1gSLrv-00078U-4l
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:56:42 -0500
Received: from userp2120.oracle.com ([156.151.31.85]:47508)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1gSLrp-00076O-Am
	for grub-devel@gnu.org; Thu, 29 Nov 2018 07:56:31 -0500
Received: from pps.filterd (userp2120.oracle.com [127.0.0.1])
	by userp2120.oracle.com (8.16.0.22/8.16.0.22) with SMTP id
	wATCtWRG150204; Thu, 29 Nov 2018 12:56:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com;
	h=date : from : to : cc
	: subject : message-id : references : mime-version : content-type :
	in-reply-to; s=corp-2018-07-02;
	bh=Q4saoE3lqGRRoaufkF+Q4K666b9P2D98MHZnYRF9Qmk=;
	b=G++xlO+IhnYQsJdF6155mKBhmFBI2NEszV7jZVIFc9uTJneFTs1QLUgUTTp0goNEvCf9
	yBYc30LBgjRPoRMFbjStnQMK/m5EeGL/ECgUq6pCZUK1SUzKCNpV2dEP30sGvLAs8QgT
	mfAzab7kTfUG6RbIYWWMO0MwHG31EcRjB0gOPiFyxepyH8HpIUw3zmO2zNMwqQe/5PUI
	4BE7SnaoyNfyi1MloXbtQahmHsUbbod3KlL26uY+iNQhimipFDHLhnVXnu/WeZd24/Nv
	eJDkA9nwFsQ9zTngILIFHv59AW89d6L5D2Vq0uNpW/2En2O08CSX497pSKHjssATRMPr
	ww== 
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp2120.oracle.com with ESMTP id 2nxy9rfyjv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Thu, 29 Nov 2018 12:56:22 +0000
Received: from userv0121.oracle.com (userv0121.oracle.com [156.151.31.72])
	by aserv0021.oracle.com (8.14.4/8.14.4) with ESMTP id wATCuK7J014344
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Thu, 29 Nov 2018 12:56:21 GMT
Received: from abhmp0009.oracle.com (abhmp0009.oracle.com [141.146.116.15])
	by userv0121.oracle.com (8.14.4/8.13.8) with ESMTP id wATCuKd3014351;
	Thu, 29 Nov 2018 12:56:20 GMT
Received: from tomti.i.net-space.pl (/10.175.193.102)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 29 Nov 2018 04:56:19 -0800
Date: Thu, 29 Nov 2018 13:56:15 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Hans van Kranenburg <hans@knorrie.org>
Cc: Juergen Gross <jgross@suse.com>, grub-devel@gnu.org, phcoder@gmail.com,
	roger.pau@citrix.com, xen-devel@lists.xen.org
Subject: Re: [Xen-devel] [PATCH v6 00/20] xen: add pvh guest support
Message-ID: <20181129125615.zdfaseiuzzir3cmq@tomti.i.net-space.pl>
References: <20181128135530.32545-1-jgross@suse.com>
	<20181129122221.a4pmp67xfdgvwfxo@tomti.i.net-space.pl>
	<5433b040-5d30-3464-13ac-dedc999f130c@knorrie.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5433b040-5d30-3464-13ac-dedc999f130c@knorrie.org>
User-Agent: NeoMutt/20170113 (1.7.2)
X-Proofpoint-Virus-Version: vendor=nai engine=5900 definitions=9091
	signatures=668686
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 suspectscore=0
	malwarescore=0
	phishscore=0 bulkscore=0 spamscore=0 mlxscore=0 mlxlogscore=999
	adultscore=0 classifier=spam adjust=0 reason=mlx scancount=1
	engine=8.0.1-1810050000 definitions=main-1811290111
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
X-List-Received-Date: Thu, 29 Nov 2018 12:56:43 -0000

On Thu, Nov 29, 2018 at 01:40:35PM +0100, Hans van Kranenburg wrote:
> Hi Daniel,
>
> On 11/29/18 1:22 PM, Daniel Kiper wrote:
> > On Wed, Nov 28, 2018 at 02:55:10PM +0100, Juergen Gross wrote:
> >> This patch series adds support for booting Linux as PVH guest.
> >>
> >> Similar to i386/xen and x86_64/xen platforms the new i386/xenpvh
> >> platform grub is booted as a standalone image directly by Xen.
> >>
> >> For booting Linux kernel it is using the standard linux kernel
> >> loader. The only modification of the linux loader is to pass the
> >> ACPI RSDP address via boot parameters to the kernel, as that table
> >> might not be located at the usual physical address just below 1MB.
> >>
> >> The related Linux kernel patches have been accepted for 4.20-rc4
> >
> > Patch set LGTM. If there are no objections I will apply it in a week
> > or so.
> >
> > Hans, may I add "Tested-by: Hans van Kranenburg <hans@knorrie.org>" to
> > the patches?
>
> Sure!

Great! Thanks a lot!

Daniel

