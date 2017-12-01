Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eKqJV-0006vF-Pc
	for mharc-grub-devel@gnu.org; Fri, 01 Dec 2017 13:45:29 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53537)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eKqJT-0006tF-MT
	for grub-devel@gnu.org; Fri, 01 Dec 2017 13:45:28 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1eKqJQ-0003dX-83
	for grub-devel@gnu.org; Fri, 01 Dec 2017 13:45:27 -0500
Received: from userp1050.oracle.com ([156.151.31.82]:18685)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <daniel.kiper@oracle.com>)
	id 1eKqJP-0003bl-Ob
	for grub-devel@gnu.org; Fri, 01 Dec 2017 13:45:24 -0500
Received: from userp1040.oracle.com (userp1040.oracle.com [156.151.31.81])
	by userp1050.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vB1BCxxb007846
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK)
	for <grub-devel@gnu.org>; Fri, 1 Dec 2017 11:12:59 GMT
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id vB1BCtRZ029172
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 1 Dec 2017 11:12:55 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.14.4) with ESMTP id vB1BCtDb011486
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=OK); Fri, 1 Dec 2017 11:12:55 GMT
Received: from abhmp0001.oracle.com (abhmp0001.oracle.com [141.146.116.7])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id vB1BCslq005799;
	Fri, 1 Dec 2017 11:12:54 GMT
Received: from olila.local.net-space.pl (/10.175.183.202)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 01 Dec 2017 03:12:54 -0800
Date: Fri, 1 Dec 2017 12:12:50 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Cc: grub-devel@gnu.org, xen-devel@lists.xen.org, phcoder@gmail.com
Subject: Re: [PATCH 0/8] xen: add pvh guest support
Message-ID: <20171201111250.GF16962@olila.local.net-space.pl>
References: <20171129134650.20102-1-jgross@suse.com>
	<20171130210309.GC16962@olila.local.net-space.pl>
	<48481317-be7a-f91b-8e88-d8270eeee1eb@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48481317-be7a-f91b-8e88-d8270eeee1eb@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userp1040.oracle.com [156.151.31.81]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
	[fuzzy]
X-Received-From: 156.151.31.82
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
X-List-Received-Date: Fri, 01 Dec 2017 18:45:28 -0000

On Fri, Dec 01, 2017 at 06:37:37AM +0100, Juergen Gross wrote:
> On 30/11/17 22:03, Daniel Kiper wrote:
> > On Wed, Nov 29, 2017 at 02:46:42PM +0100, Juergen Gross wrote:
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
> >> As the related Linux kernel patches are not yet accepted please
> >> wait for this to happen before applying the series.
> >
> > So, may I review the patches or should I hold on? And could you
> > provide a link to the "Linux kernel patches" mentioned above?
>
> Please review!

Will do in a week or so.

> The Linux patches are available at:
>
> https://lists.xen.org/archives/html/xen-devel/2017-11/msg01681.html
>
> With the additional Xen patch
>
> https://lists.xen.org/archives/html/xen-devel/2017-11/msg01807.html
>
> the complete setup can be tested.

Thanks,

Daniel

