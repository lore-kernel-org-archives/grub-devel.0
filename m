Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aXpXY-00012w-68
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2016 07:24:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41797)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aXpXV-000112-3F
	for grub-devel@gnu.org; Mon, 22 Feb 2016 07:24:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aXpXQ-0000cY-3Z
	for grub-devel@gnu.org; Mon, 22 Feb 2016 07:24:33 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:26987)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aXpXP-0000cR-Sv
	for grub-devel@gnu.org; Mon, 22 Feb 2016 07:24:28 -0500
Received: from aserv0022.oracle.com (aserv0022.oracle.com [141.146.126.234])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1MCOPmg030083
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Mon, 22 Feb 2016 12:24:25 GMT
Received: from aserv0122.oracle.com (aserv0122.oracle.com [141.146.126.236])
	by aserv0022.oracle.com (8.13.8/8.13.8) with ESMTP id u1MCOOLj025291
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Mon, 22 Feb 2016 12:24:24 GMT
Received: from abhmp0008.oracle.com (abhmp0008.oracle.com [141.146.116.14])
	by aserv0122.oracle.com (8.13.8/8.13.8) with ESMTP id u1MCOFSU024458;
	Mon, 22 Feb 2016 12:24:21 GMT
Received: from olila.local.net-space.pl (/10.175.203.154)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 22 Feb 2016 04:24:15 -0800
Date: Mon, 22 Feb 2016 13:24:11 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v4 09/11] xen: add capability to load initrd outside of
	initial mapping
Message-ID: <20160222122411.GR3482@olila.local.net-space.pl>
References: <1456120999-5639-1-git-send-email-jgross@suse.com>
	<1456120999-5639-10-git-send-email-jgross@suse.com>
	<20160222084209.GN3482@olila.local.net-space.pl>
	<56CAD26E.9090205@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <56CAD26E.9090205@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: aserv0022.oracle.com [141.146.126.234]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Mon, 22 Feb 2016 12:24:34 -0000

On Mon, Feb 22, 2016 at 10:18:38AM +0100, Juergen Gross wrote:
> On 22/02/16 09:42, Daniel Kiper wrote:
> > On Mon, Feb 22, 2016 at 07:03:17AM +0100, Juergen Gross wrote:
> >> Modern pvops linux kernels support an initrd not covered by the initial
> >> mapping. This capability is flagged by an elf-note.
> >>
> >> In case the elf-note is set by the kernel don't place the initrd into
> >> the initial mapping. This will allow to load larger initrds and/or
> >> support domains with larger memory, as the initial mapping is limited
> >> to 2GB and it is containing the p2m list.
> >>
> >> Signed-off-by: Juergen Gross <jgross@suse.com>
> >> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >> ---
> >> V4: rename grub_xen_alloc_end() to grub_xen_alloc_final()
> >> ---
> >>  grub-core/loader/i386/xen.c        | 61 ++++++++++++++++++++++++++++++--------
> >>  grub-core/loader/i386/xen_fileXX.c |  3 ++
> >>  include/grub/xen_file.h            |  1 +
> >>  3 files changed, 52 insertions(+), 13 deletions(-)
> >>
> >> diff --git a/grub-core/loader/i386/xen.c b/grub-core/loader/i386/xen.c
> >> index 2e12763..22a94ae 100644
> >> --- a/grub-core/loader/i386/xen.c
> >> +++ b/grub-core/loader/i386/xen.c
> >> @@ -58,6 +58,7 @@ struct xen_loader_state {
> >>    grub_uint64_t modules_target_start;
> >>    grub_size_t n_modules;
> >>    int loaded;
> >> +  int alloc_end_called;
> >
> > alloc_end_called -> alloc_final_called
> >
> >>  };
> >>
> >>  static struct xen_loader_state xen_state;
> >> @@ -320,6 +321,28 @@ grub_xen_pt_alloc (void)
> >>  }
> >>
> >>  static grub_err_t
> >> +grub_xen_alloc_final (void)
> >> +{
> >> +  grub_err_t err;
> >> +
> >> +  if (xen_state.alloc_end_called)
> >> +    return GRUB_ERR_NONE;
> >> +  xen_state.alloc_end_called = 1;
> >
> > This is not nice. What happens if grub_xen_p2m_alloc() allocate what
> > is needed and grub_xen_special_alloc() fails?
>
> Then grub_xen_alloc_final will fail resulting in boot failure of the
> new kernel. The memory allocated by the single functions will be freed
> in case a new boot is attempted (patch 1 and 2).
>
> > Maybe grub_xen_p2m_alloc(), grub_xen_special_alloc() and grub_xen_pt_alloc()
> > should check itself that required regions are allocated properly
> > (if (something != NULL)) and do nothing if yes.
>
> Hmm, with grub_xen_reset() doing appropriate cleanups this would be an
> option. I think I'll change it as you are suggesting.

It looks that we can completely avoid that stuff. I think that
grub_xen_alloc_final() should be called conditionally in both
places/cases. That is all.

Daniel

