Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gH771-0007of-DH
	for mharc-grub-devel@gnu.org; Mon, 29 Oct 2018 08:57:43 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49379)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=833c16dc3=roger.pau@citrix.com>)
	id 1gH76z-0007nI-6l
	for grub-devel@gnu.org; Mon, 29 Oct 2018 08:57:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=833c16dc3=roger.pau@citrix.com>)
	id 1gH76v-0000AV-3W
	for grub-devel@gnu.org; Mon, 29 Oct 2018 08:57:41 -0400
Received: from smtp.eu.citrix.com ([185.25.65.24]:24761)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <prvs=833c16dc3=roger.pau@citrix.com>)
	id 1gH76u-0008Vd-QC
	for grub-devel@gnu.org; Mon, 29 Oct 2018 08:57:37 -0400
X-IronPort-AV: E=Sophos;i="5.54,440,1534809600"; d="scan'208";a="81089613"
Date: Mon, 29 Oct 2018 13:57:24 +0100
From: Roger Pau =?utf-8?B?TW9ubsOp?= <roger.pau@citrix.com>
To: Juergen Gross <jgross@suse.com>
CC: <grub-devel@gnu.org>, <hans@knorrie.org>, <phcoder@gmail.com>,
	<daniel.kiper@oracle.com>, <xen-devel@lists.xen.org>
Subject: Re: [Xen-devel] [PATCH v2 12/18] xen: setup Xen specific data for PVH
Message-ID: <20181029125724.mpqrtdiz3waus5w2@mac.bytemobile.com>
References: <20181009110317.6022-1-jgross@suse.com>
	<20181009110317.6022-13-jgross@suse.com>
	<20181019161015.d6u47uwvvxgiu7lm@mac.bytemobile.com>
	<ceecce6d-b2e7-50b7-2fd0-d6b8ffd56bd3@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ceecce6d-b2e7-50b7-2fd0-d6b8ffd56bd3@suse.com>
User-Agent: NeoMutt/20180716
X-ClientProxiedBy: AMSPEX02CAS01.citrite.net (10.69.22.112) To
	AMSPEX02CL02.citrite.net (10.69.22.126)
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 185.25.65.24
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
X-List-Received-Date: Mon, 29 Oct 2018 12:57:42 -0000

On Fri, Oct 19, 2018 at 06:39:50PM +0200, Juergen Gross wrote:
> On 19/10/2018 18:10, Roger Pau Monné wrote:
> > On Tue, Oct 09, 2018 at 01:03:11PM +0200, Juergen Gross wrote:
> >> Initialize the needed Xen specific data. This is:
> >>
> >> - the Xen start of day page containing the console and Xenstore ring
> >>   page PFN and event channel
> >> - the grant table
> >> - the shared info page
> >>
> >> Set the RSDP address for the guest from the start_info page passed
> >> as boot parameter.
> >>
> >> Signed-off-by: Juergen Gross <jgross@suse.com>
> >> ---
> >>  grub-core/kern/i386/xen/pvh.c | 107 ++++++++++++++++++++++++++++++++++++++++++
> >>  1 file changed, 107 insertions(+)
> >>
> >> diff --git a/grub-core/kern/i386/xen/pvh.c b/grub-core/kern/i386/xen/pvh.c
> >> index b4933b454..93ed68245 100644
> >> --- a/grub-core/kern/i386/xen/pvh.c
> >> +++ b/grub-core/kern/i386/xen/pvh.c
> >> @@ -24,6 +24,7 @@
> >>  #include <grub/xen.h>
> >>  #include <grub/i386/linux.h>
> >>  #include <grub/machine/kernel.h>
> >> +#include <xen/hvm/params.h>
> >>  #include <xen/memory.h>
> >>  
> >>  struct xen_machine_mmap_entry
> >> @@ -39,6 +40,7 @@ static struct { char _entry[32]; } hypercall_page[128]
> >>    __attribute__ ((aligned (GRUB_XEN_PAGE_SIZE)));
> >>  
> >>  static grub_uint32_t xen_cpuid_base;
> >> +static struct start_info grub_xen_start_page;
> >>  static struct xen_machine_mmap_entry map[128];
> >>  static unsigned int nr_map_entries;
> >>  
> >> @@ -104,6 +106,36 @@ grub_xen_hypercall (grub_uint32_t callno, grub_uint32_t a0,
> >>    return __res;
> >>  }
> >>  
> >> +static grub_uint32_t
> >> +grub_xen_get_param (int idx)
> >> +{
> >> +  struct xen_hvm_param xhv;
> >> +  int r;
> >> +
> >> +  xhv.domid = DOMID_SELF;
> >> +  xhv.index = idx;
> >> +  r = grub_xen_hypercall (__HYPERVISOR_hvm_op, HVMOP_get_param,
> >> +			  (grub_uint32_t) (&xhv), 0, 0, 0, 0);
> >> +  if (r < 0)
> >> +    grub_xen_early_halt ();
> >> +  return xhv.value;
> >> +}
> >> +
> >> +static void *
> >> +grub_xen_add_physmap (unsigned int space, void *addr)
> >> +{
> >> +  struct xen_add_to_physmap xatp;
> >> +
> >> +  xatp.domid = DOMID_SELF;
> >> +  xatp.idx = 0;
> >> +  xatp.space = space;
> >> +  xatp.gpfn = (grub_addr_t) addr >> GRUB_XEN_LOG_PAGE_SIZE;
> >> +  if (grub_xen_hypercall (__HYPERVISOR_memory_op, XENMEM_add_to_physmap,
> >> +			  (grub_uint32_t) (&xatp), 0, 0, 0, 0))
> >> +    grub_xen_early_halt ();
> >> +  return addr;
> >> +}
> >> +
> >>  static void
> >>  grub_xen_sort_mmap (void)
> >>  {
> >> @@ -190,12 +222,87 @@ grub_xen_get_mmap (void)
> >>    grub_xen_sort_mmap ();
> >>  }
> >>  
> >> +static grub_uint64_t
> >> +grub_xen_find_page (grub_uint64_t start)
> >> +{
> >> +  unsigned int i, j;
> >> +  grub_uint64_t last = start;
> >> +
> >> +  /* Try to find a e820 map hole below 4G. */
> > 
> > Doing this is kind of dangerous, what if you end up placing something
> > on top of an MMIO region (either emulated or from a real passthrough
> > device)?
> 
> Shouldn't those be marked as "Reserved" in the memory map?

I don't think BARs are guaranteed to be in areas marked as reserved in
the memory map. Unless you also scan for PCI devices and make sure
there's no device with a BAR in the area you are attempting to
populate I think the above is not safe.

Thanks, Roger.

