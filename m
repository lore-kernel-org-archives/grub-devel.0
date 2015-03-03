Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YSm4P-0005qd-Jy
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2015 07:37:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47533)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YSm4I-0005kL-MB
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:37:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YSm4D-0003zW-O0
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:36:58 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:30142)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YSm4D-0003zI-HV
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:36:53 -0500
Received: from acsinet22.oracle.com (acsinet22.oracle.com [141.146.126.238])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t23CajTP008968
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 3 Mar 2015 12:36:46 GMT
Received: from userz7022.oracle.com (userz7022.oracle.com [156.151.31.86])
	by acsinet22.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	t23Cahgt028336
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Tue, 3 Mar 2015 12:36:43 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by userz7022.oracle.com (8.14.5+Sun/8.14.4) with ESMTP id
	t23CafPv022998; Tue, 3 Mar 2015 12:36:42 GMT
Received: from olila.local.net-space.pl (/10.175.236.198)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 03 Mar 2015 04:36:41 -0800
Date: Tue, 3 Mar 2015 13:36:34 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ian Campbell <ian.campbell@citrix.com>
Subject: Re: [PATCH 00/18] x86: multiboot2 protocol support
Message-ID: <20150303123634.GB27971@olila.local.net-space.pl>
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1425384635.24959.136.camel@citrix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1425384635.24959.136.camel@citrix.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: acsinet22.oracle.com [141.146.126.238]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
Cc: jgross@suse.com, grub-devel@gnu.org, keir@xen.org,
	andrew.cooper3@citrix.com, stefano.stabellini@eu.citrix.com,
	roy.franz@linaro.org, ning.sun@intel.com,
	david.vrabel@citrix.com, jbeulich@suse.com, phcoder@gmail.com,
	xen-devel@lists.xenproject.org, qiaowei.ren@intel.com,
	richard.l.maliszewski@intel.com, gang.wei@intel.com, fu.wei@linaro.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 03 Mar 2015 12:37:03 -0000

On Tue, Mar 03, 2015 at 12:10:35PM +0000, Ian Campbell wrote:
> On Fri, 2015-01-30 at 18:54 +0100, Daniel Kiper wrote:
> >  xen/arch/x86/Makefile             |   17 ++--
> >  xen/arch/x86/boot/Makefile        |    3 +-
> >  xen/arch/x86/boot/head.S          |  291 ++++++++++++++++++++++++++++++++++++++++++++++++++----
> >  xen/arch/x86/boot/reloc.c         |  219 ++++++++++++++++++++++++++++++++++-------
> >  xen/arch/x86/dmi_scan.c           |    4 +-
> >  xen/arch/x86/domain_page.c        |    2 +-
> >  xen/arch/x86/e820.c               |   29 ++----
> >  xen/arch/x86/efi/Makefile         |   12 +--
> >  xen/arch/x86/efi/efi-boot.h       |   66 +++++++++++--
> >  xen/arch/x86/efi/stub.c           |   41 --------
> >  xen/arch/x86/mpparse.c            |    4 +-
> >  xen/arch/x86/setup.c              |   30 +++---
> >  xen/arch/x86/shutdown.c           |    3 +-
> >  xen/arch/x86/time.c               |    2 +-
> >  xen/arch/x86/x86_64/asm-offsets.c |    8 ++
> >  xen/arch/x86/xen.lds.S            |    2 -
> >  xen/common/efi/boot.c             |  441 +++++++++++++++++++++++++++++++++++++++++++++++++---------------------------------
> >  xen/common/efi/runtime.c          |   11 ++-
> >  xen/drivers/acpi/osl.c            |    2 +-
> >  xen/include/xen/efi.h             |    6 +-
> >  xen/include/xen/multiboot2.h      |  169 ++++++++++++++++++++++++++++++++
> >  21 files changed, 1018 insertions(+), 344 deletions(-)
>
> From the diffstat I'm not sure: is there any ARM impact I should worry
> about reviewing? Any patches in particular my feedback is needed on?

There are not any functional changes in ARM here. There are some small
changes which are needed to make new x86 stuff coexist with ARM.
Additionally, I thought that you are still interested in x86 things.
Am I right? If you do not have a time right now ignore this patch series.
New thing will appear in 3-4 weeks. Or if you completely not interested in
that stuff just drop me a line and I will drop you from distribution list.

Daniel

