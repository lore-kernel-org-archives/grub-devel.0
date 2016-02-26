Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZKWa-0000xx-RV
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 10:41:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45043)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aZKWU-0000og-TJ
	for grub-devel@gnu.org; Fri, 26 Feb 2016 10:41:46 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aZKWQ-0005DI-M0
	for grub-devel@gnu.org; Fri, 26 Feb 2016 10:41:42 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:41840)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aZKWQ-0005D3-Eg
	for grub-devel@gnu.org; Fri, 26 Feb 2016 10:41:38 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1QFfW4G001643
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 26 Feb 2016 15:41:32 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id u1QFfVDi030391
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Fri, 26 Feb 2016 15:41:31 GMT
Received: from abhmp0015.oracle.com (abhmp0015.oracle.com [141.146.116.21])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u1QFfVEB007847;
	Fri, 26 Feb 2016 15:41:31 GMT
Received: from olila.local.net-space.pl (/10.175.209.92)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 26 Feb 2016 07:41:30 -0800
Date: Fri, 26 Feb 2016 16:41:26 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v5 09/11] xen: add capability to load initrd outside of
	initial mapping
Message-ID: <20160226154126.GJ3482@olila.local.net-space.pl>
References: <1456400017-5789-1-git-send-email-jgross@suse.com>
	<1456400017-5789-10-git-send-email-jgross@suse.com>
	<20160225124757.GB3482@olila.local.net-space.pl>
	<56CF1EDA.1000304@suse.com>
	<20160226140000.GH3482@olila.local.net-space.pl>
	<56D06105.3060104@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <56D06105.3060104@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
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
X-List-Received-Date: Fri, 26 Feb 2016 15:41:47 -0000

On Fri, Feb 26, 2016 at 03:28:21PM +0100, Juergen Gross wrote:
> On 26/02/16 15:00, Daniel Kiper wrote:
> > On Thu, Feb 25, 2016 at 04:33:46PM +0100, Juergen Gross wrote:
> >> On 25/02/16 13:47, Daniel Kiper wrote:
> >>> On Thu, Feb 25, 2016 at 12:33:35PM +0100, Juergen Gross wrote:
> >>>> Modern pvops linux kernels support an initrd not covered by the initial
> >>>> mapping. This capability is flagged by an elf-note.
> >>>>
> >>>> In case the elf-note is set by the kernel don't place the initrd into
> >>>> the initial mapping. This will allow to load larger initrds and/or
> >>>> support domains with larger memory, as the initial mapping is limited
> >>>> to 2GB and it is containing the p2m list.
> >>>>
> >>>> Signed-off-by: Juergen Gross <jgross@suse.com>
> >>>> ---
> >>>> V5: let call grub_xen_alloc_final() all subfunctions unconditionally
> >>>>     and let them decide whether they need to do anything
> >>>> V4: rename grub_xen_alloc_end() to grub_xen_alloc_final()
> >>>> ---
> >>>>  grub-core/loader/i386/xen.c        | 65 ++++++++++++++++++++++++++++++--------
> >>>>  grub-core/loader/i386/xen_fileXX.c |  3 ++
> >>>>  include/grub/xen_file.h            |  1 +
> >>>>  3 files changed, 56 insertions(+), 13 deletions(-)
> >>>>
> >>>> diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
> >>>> index 2e12763..466f0c0 100644
> >>>> --- a/grub-core/loader/i386/xen.c
> >>>> +++ b/grub-core/loader/i386/xen.c
> >>>> @@ -228,6 +228,9 @@ grub_xen_p2m_alloc (void)
> >>>>    grub_size_t p2msize;
> >>>>    grub_err_t err;
> >>>>
> >>>> +  if (xen_state.virt_mfn_list)
> >>>> +    return GRUB_ERR_NONE;
> >>>> +
> >>>>    xen_state.state.mfn_list = xen_state.max_addr;
> >>>>    xen_state.next_start.mfn_list =
> >>>>      xen_state.max_addr + xen_state.xen_inf.virt_base;
> >>>> @@ -250,6 +253,9 @@ grub_xen_special_alloc (void)
> >>>>    grub_relocator_chunk_t ch;
> >>>>    grub_err_t err;
> >>>>
> >>>> +  if (xen_state.virt_start_info)
> >>>> +    return GRUB_ERR_NONE;
> >>>> +
> >>>>    err = grub_relocator_alloc_chunk_addr (xen_state.relocator, &ch,
> >>>>  					 xen_state.max_addr,
> >>>>  					 sizeof (xen_state.next_start));
> >>>> @@ -281,6 +287,9 @@ grub_xen_pt_alloc (void)
> >>>>    grub_uint64_t nr_info_pages;
> >>>>    grub_uint64_t nr_pages, nr_pt_pages, nr_need_pages;
> >>>>
> >>>> +  if (xen_state.virt_pgtable)
> >>>> +    return GRUB_ERR_NONE;
> >>>> +
> >>>>    xen_state.next_start.pt_base =
> >>>>      xen_state.max_addr + xen_state.xen_inf.virt_base;
> >>>>    xen_state.state.paging_start = xen_state.max_addr >> PAGE_SHIFT;
> >>>> @@ -320,6 +329,24 @@ grub_xen_pt_alloc (void)
> >>>>  }
> >>>>
> >>>>  static grub_err_t
> >>>> +grub_xen_alloc_final (void)
> >>>> +{
> >>>> +  grub_err_t err;
> >>>> +
> >>>> +  err = grub_xen_p2m_alloc ();
> >>>> +  if (err)
> >>>> +    return err;
> >>>> +  err = grub_xen_special_alloc ();
> >>>> +  if (err)
> >>>> +    return err;
> >>>> +  err = grub_xen_pt_alloc ();
> >>>> +  if (err)
> >>>> +    return err;
> >>>
> >>> Could you move grub_xen_p2m_alloc() here? This way grub_xen_alloc_final()
> >>> will be real final in patch 11 and you do not need an extra condition
> >>> around grub_xen_p2m_alloc().
> >>
> >> No. Page tables must be allocated after p2m unless p2m is outside of
> >> initial kernel mapping (patch 11).
> >
> > OK, I was afraid of that. However, then grub_xen_alloc_final() is not final.
>
> Sure it is. Patch 11 just adds allocation to grub_xen_alloc_final(), not
> after it.

Excerpt from patch 11:

@@ -474,6 +503,12 @@ grub_xen_boot (void)
   err = grub_xen_alloc_final ();
   if (err)
     return err;
+  if (xen_state.xen_inf.has_p2m_base)
+    {
+      err = grub_xen_p2m_alloc ();
+      if (err)
+        return err;
+    }

> > So, maybe it should be called grub_xen_alloc_boot_data() or something like that.

Then my previous comment is still valid.

Daniel

