Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YSmIV-0004en-Ld
	for mharc-grub-devel@gnu.org; Tue, 03 Mar 2015 07:51:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54042)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YSmIO-0004e5-Re
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:51:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YSmIK-00013T-RF
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:51:32 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:50812)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1YSmIK-00013G-JV
	for grub-devel@gnu.org; Tue, 03 Mar 2015 07:51:28 -0500
Received: from ucsinet21.oracle.com (ucsinet21.oracle.com [156.151.31.93])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id t23CpJO9001223
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Tue, 3 Mar 2015 12:51:20 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by ucsinet21.oracle.com (8.14.4+Sun/8.14.4) with ESMTP id
	t23CpIr4001027
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO);
	Tue, 3 Mar 2015 12:51:19 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id t23CpH7V012215;
	Tue, 3 Mar 2015 12:51:17 GMT
Received: from olila.local.net-space.pl (/10.175.236.198)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Tue, 03 Mar 2015 04:51:11 -0800
Date: Tue, 3 Mar 2015 13:51:05 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Ian Campbell <ian.campbell@citrix.com>
Subject: Re: [PATCH 00/18] x86: multiboot2 protocol support
Message-ID: <20150303125105.GC27971@olila.local.net-space.pl>
References: <1422640462-28103-1-git-send-email-daniel.kiper@oracle.com>
	<1425384635.24959.136.camel@citrix.com>
	<20150303123634.GB27971@olila.local.net-space.pl>
	<1425386385.24959.150.camel@citrix.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1425386385.24959.150.camel@citrix.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: ucsinet21.oracle.com [156.151.31.93]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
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
X-List-Received-Date: Tue, 03 Mar 2015 12:51:38 -0000

On Tue, Mar 03, 2015 at 12:39:45PM +0000, Ian Campbell wrote:
> On Tue, 2015-03-03 at 13:36 +0100, Daniel Kiper wrote:
> > On Tue, Mar 03, 2015 at 12:10:35PM +0000, Ian Campbell wrote:
> > > On Fri, 2015-01-30 at 18:54 +0100, Daniel Kiper wrote:
> > > >  xen/arch/x86/Makefile             |   17 ++--
> > > >  xen/arch/x86/boot/Makefile        |    3 +-
> > > >  xen/arch/x86/boot/head.S          |  291 ++++++++++++++++++++++++++++++++++++++++++++++++++----
> > > >  xen/arch/x86/boot/reloc.c         |  219 ++++++++++++++++++++++++++++++++++-------
> > > >  xen/arch/x86/dmi_scan.c           |    4 +-
> > > >  xen/arch/x86/domain_page.c        |    2 +-
> > > >  xen/arch/x86/e820.c               |   29 ++----
> > > >  xen/arch/x86/efi/Makefile         |   12 +--
> > > >  xen/arch/x86/efi/efi-boot.h       |   66 +++++++++++--
> > > >  xen/arch/x86/efi/stub.c           |   41 --------
> > > >  xen/arch/x86/mpparse.c            |    4 +-
> > > >  xen/arch/x86/setup.c              |   30 +++---
> > > >  xen/arch/x86/shutdown.c           |    3 +-
> > > >  xen/arch/x86/time.c               |    2 +-
> > > >  xen/arch/x86/x86_64/asm-offsets.c |    8 ++
> > > >  xen/arch/x86/xen.lds.S            |    2 -
> > > >  xen/common/efi/boot.c             |  441 +++++++++++++++++++++++++++++++++++++++++++++++++---------------------------------
> > > >  xen/common/efi/runtime.c          |   11 ++-
> > > >  xen/drivers/acpi/osl.c            |    2 +-
> > > >  xen/include/xen/efi.h             |    6 +-
> > > >  xen/include/xen/multiboot2.h      |  169 ++++++++++++++++++++++++++++++++
> > > >  21 files changed, 1018 insertions(+), 344 deletions(-)
> > >
> > > From the diffstat I'm not sure: is there any ARM impact I should worry
> > > about reviewing? Any patches in particular my feedback is needed on?
> >
> > There are not any functional changes in ARM here. There are some small
> > changes which are needed to make new x86 stuff coexist with ARM.
> > Additionally, I thought that you are still interested in x86 things.
>
> Not totally disinterested in x86 things, but not especially interested
> in x86/EFI/multiboot unless I have to be.

Roger.

> > Am I right? If you do not have a time right now ignore this patch series.
> > New thing will appear in 3-4 weeks.
>
> OK, thanks.
>
> > Or if you completely not interested in
> > that stuff just drop me a line and I will drop you from distribution list.
>
> If you could just CC me on the bits which impact ARM (or generic code)
> that would be ok, but otherwise I can cope with ignoring irrelevant
> parts of a series.

Wilco.

Daniel

