Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aTukq-0003mQ-CE
	for mharc-grub-devel@gnu.org; Thu, 11 Feb 2016 12:10:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aTuko-0003i4-5P
	for grub-devel@gnu.org; Thu, 11 Feb 2016 12:10:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aTukk-00037A-SL
	for grub-devel@gnu.org; Thu, 11 Feb 2016 12:10:06 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:44395)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aTukk-00036v-JR
	for grub-devel@gnu.org; Thu, 11 Feb 2016 12:10:02 -0500
Received: from aserv0021.oracle.com (aserv0021.oracle.com [141.146.126.233])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1BHA0Mh020898
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Thu, 11 Feb 2016 17:10:00 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1BHA0KZ030588
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Thu, 11 Feb 2016 17:10:00 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id u1BH9xNa030182;
	Thu, 11 Feb 2016 17:09:59 GMT
Received: from olila.local.net-space.pl (/10.175.194.243)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Thu, 11 Feb 2016 09:09:59 -0800
Date: Thu, 11 Feb 2016 18:09:55 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v2 1/6] xen: factor out p2m list allocation into separate
	function
Message-ID: <20160211170955.GF3482@olila.local.net-space.pl>
References: <1455177206-8974-1-git-send-email-jgross@suse.com>
	<1455177206-8974-2-git-send-email-jgross@suse.com>
	<20160211121954.GA3482@olila.local.net-space.pl>
	<56BC80B2.4070102@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <56BC80B2.4070102@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0021.oracle.com [141.146.126.233]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
Cc: grub-devel@gnu.org, phcoder@gmail.com, mchang@suse.com,
	xen-devel@lists.xen.org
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
X-List-Received-Date: Thu, 11 Feb 2016 17:10:07 -0000

On Thu, Feb 11, 2016 at 01:38:10PM +0100, Juergen Gross wrote:
> On 11/02/16 13:19, Daniel Kiper wrote:
> > On Thu, Feb 11, 2016 at 08:53:21AM +0100, Juergen Gross wrote:
> >> Do the p2m list allocation of the to be loaded kernel in a separate
> >> function. This will allow doing the p2m list allocation at different
> >> times of the boot preparations depending on the features the kernel
> >> is supporting.
> >>
> >> While at this remove superfluous setting of first_p2m_pfn and
> >> nr_p2m_frames as those are needed only in case of the p2m list not
> >> being mapped by the initial kernel mapping.
> >>
> >> Signed-off-by: Juergen Gross <jgross@suse.com>
> >> ---
> >>  grub-core/loader/i386/xen.c | 70 ++++++++++++++++++++++++++-------------------
> >>  1 file changed, 40 insertions(+), 30 deletions(-)
> >>
> >> diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
> >> index c4d9689..42ed7c7 100644
> >> --- a/grub-core/loader/i386/xen.c
> >> +++ b/grub-core/loader/i386/xen.c
> >> @@ -52,6 +52,8 @@ static struct grub_xen_file_info xen_inf;
> >>  static struct xen_multiboot_mod_list *xen_module_info_page;
> >>  static grub_uint64_t modules_target_start;
> >>  static grub_size_t n_modules;
> >> +static struct grub_relocator_xen_state state;
> >> +static grub_xen_mfn_t *virt_mfn_list;
> >
> > Do we strongly need this as globals? I suppose that
> > both of them could be local to grub_xen_boot.
>
> This would require passing the state pointer to many other functions.
> Same applies to virt_mfn_list.
>
> I just followed the style used in the source already: variables used in
> multiple functions are mostly defined globally (there are even some
> which are used in one function only).

Well, I do not like that style but if maintainer do not object I will
do not complain more here about that.

> >>  #define PAGE_SIZE 4096
> >>  #define MAX_MODULES (PAGE_SIZE / sizeof (struct xen_multiboot_mod_list))
> >> @@ -166,7 +168,7 @@ generate_page_table (grub_uint64_t *where, grub_uint64_t paging_start,
> >>  }
> >>
> >>  static grub_err_t
> >> -set_mfns (grub_xen_mfn_t * new_mfn_list, grub_xen_mfn_t pfn)
> >> +set_mfns (grub_xen_mfn_t pfn)
> >>  {
> >>    grub_xen_mfn_t i, t;
> >>    grub_xen_mfn_t cn_pfn = -1, st_pfn = -1;
> >> @@ -175,32 +177,32 @@ set_mfns (grub_xen_mfn_t * new_mfn_list, grub_xen_mfn_t pfn)
> >>
> >>    for (i = 0; i < grub_xen_start_page_addr->nr_pages; i++)
> >>      {
> >> -      if (new_mfn_list[i] == grub_xen_start_page_addr->console.domU.mfn)
> >> +      if (virt_mfn_list[i] == grub_xen_start_page_addr->console.domU.mfn)
> >>  	cn_pfn = i;
> >> -      if (new_mfn_list[i] == grub_xen_start_page_addr->store_mfn)
> >> +      if (virt_mfn_list[i] == grub_xen_start_page_addr->store_mfn)
> >>  	st_pfn = i;
> >>      }
> >>    if (cn_pfn == (grub_xen_mfn_t)-1)
> >>      return grub_error (GRUB_ERR_BUG, "no console");
> >>    if (st_pfn == (grub_xen_mfn_t)-1)
> >>      return grub_error (GRUB_ERR_BUG, "no store");
> >> -  t = new_mfn_list[pfn];
> >> -  new_mfn_list[pfn] = new_mfn_list[cn_pfn];
> >> -  new_mfn_list[cn_pfn] = t;
> >> -  t = new_mfn_list[pfn + 1];
> >> -  new_mfn_list[pfn + 1] = new_mfn_list[st_pfn];
> >> -  new_mfn_list[st_pfn] = t;
> >> -
> >> -  m2p_updates[0].ptr = page2offset (new_mfn_list[pfn]) | MMU_MACHPHYS_UPDATE;
> >> +  t = virt_mfn_list[pfn];
> >> +  virt_mfn_list[pfn] = virt_mfn_list[cn_pfn];
> >> +  virt_mfn_list[cn_pfn] = t;
> >> +  t = virt_mfn_list[pfn + 1];
> >> +  virt_mfn_list[pfn + 1] = virt_mfn_list[st_pfn];
> >> +  virt_mfn_list[st_pfn] = t;
> >> +
> >> +  m2p_updates[0].ptr = page2offset (virt_mfn_list[pfn]) | MMU_MACHPHYS_UPDATE;
> >>    m2p_updates[0].val = pfn;
> >>    m2p_updates[1].ptr =
> >> -    page2offset (new_mfn_list[pfn + 1]) | MMU_MACHPHYS_UPDATE;
> >> +    page2offset (virt_mfn_list[pfn + 1]) | MMU_MACHPHYS_UPDATE;
> >>    m2p_updates[1].val = pfn + 1;
> >>    m2p_updates[2].ptr =
> >> -    page2offset (new_mfn_list[cn_pfn]) | MMU_MACHPHYS_UPDATE;
> >> +    page2offset (virt_mfn_list[cn_pfn]) | MMU_MACHPHYS_UPDATE;
> >>    m2p_updates[2].val = cn_pfn;
> >>    m2p_updates[3].ptr =
> >> -    page2offset (new_mfn_list[st_pfn]) | MMU_MACHPHYS_UPDATE;
> >> +    page2offset (virt_mfn_list[st_pfn]) | MMU_MACHPHYS_UPDATE;
> >>    m2p_updates[3].val = st_pfn;
> >>
> >>    grub_xen_mmu_update (m2p_updates, 4, NULL, DOMID_SELF);
> >> @@ -209,34 +211,43 @@ set_mfns (grub_xen_mfn_t * new_mfn_list, grub_xen_mfn_t pfn)
> >>  }
> >>
> >>  static grub_err_t
> >> +grub_xen_p2m_alloc (void)
> >> +{
> >> +  grub_relocator_chunk_t ch;
> >> +  grub_size_t p2msize;
> >> +  grub_err_t err;
> >> +
> >> +  state.mfn_list = max_addr;
> >> +  next_start.mfn_list = max_addr + xen_inf.virt_base;
> >> +  p2msize = sizeof (grub_xen_mfn_t) * grub_xen_start_page_addr->nr_pages;
> >> +  err = grub_relocator_alloc_chunk_addr (relocator, &ch, max_addr, p2msize);
> >
> > Hmmm.... Where relocator is defined?
>
> First global variable in this source.
>
> >
> >> +  if (err)
> >> +    return err;
> >> +  virt_mfn_list = get_virtual_current_address (ch);
> >> +  grub_memcpy (virt_mfn_list,
> >> +	       (void *) grub_xen_start_page_addr->mfn_list, p2msize);
> >> +  max_addr = ALIGN_UP (max_addr + p2msize, PAGE_SIZE);
> >> +
> >> +  return GRUB_ERR_NONE;
> >> +}
> >> +
> >> +static grub_err_t
> >>  grub_xen_boot (void)
> >>  {
> >> -  struct grub_relocator_xen_state state;
> >>    grub_relocator_chunk_t ch;
> >>    grub_err_t err;
> >> -  grub_size_t pgtsize;
> >>    struct start_info *nst;
> >>    grub_uint64_t nr_info_pages;
> >>    grub_uint64_t nr_pages, nr_pt_pages, nr_need_pages;
> >>    struct gnttab_set_version gnttab_setver;
> >> -  grub_xen_mfn_t *new_mfn_list;
> >>    grub_size_t i;
> >>
> >>    if (grub_xen_n_allocated_shared_pages)
> >>      return grub_error (GRUB_ERR_BUG, "active grants");
> >>
> >> -  state.mfn_list = max_addr;
> >> -  next_start.mfn_list = max_addr + xen_inf.virt_base;
> >> -  next_start.first_p2m_pfn = max_addr >> PAGE_SHIFT;	/* Is this right? */
> >> -  pgtsize = sizeof (grub_xen_mfn_t) * grub_xen_start_page_addr->nr_pages;
> >> -  err = grub_relocator_alloc_chunk_addr (relocator, &ch, max_addr, pgtsize);
> >> -  next_start.nr_p2m_frames = (pgtsize + PAGE_SIZE - 1) >> PAGE_SHIFT;
> >> +  err = grub_xen_p2m_alloc ();
> >>    if (err)
> >>      return err;
> >> -  new_mfn_list = get_virtual_current_address (ch);
> >> -  grub_memcpy (new_mfn_list,
> >> -	       (void *) grub_xen_start_page_addr->mfn_list, pgtsize);
> >> -  max_addr = ALIGN_UP (max_addr + pgtsize, PAGE_SIZE);
> >>
> >>    err = grub_relocator_alloc_chunk_addr (relocator, &ch,
> >
> > Ditto. I think that this could be passed as a grub_xen_boot() argument.
> > Otherwise this appear from nowhere and reading/understanding is more
> > difficult.
>
> Huh? How that? grub_xen_boot() can't have any parameters (see prototype
> of grub_loader_set() which is used with grub_xen_boot() as parameter).
>
> BTW: I didn't introduce this kind of usage of relocator.

OK, I have checked other loaders and it looks that they use relocator in
the same way. Let's leave it as is. However, this does not waive my
concerns expressed above in regards to other global variables.

Daniel

