Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aXpua-0007gN-PP
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2016 07:48:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47432)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aXpuX-0007fj-Gd
	for grub-devel@gnu.org; Mon, 22 Feb 2016 07:48:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aXpuT-0005yM-DC
	for grub-devel@gnu.org; Mon, 22 Feb 2016 07:48:21 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:37675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aXpuT-0005yG-5M
	for grub-devel@gnu.org; Mon, 22 Feb 2016 07:48:17 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u1MCmBqo032428
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Mon, 22 Feb 2016 12:48:11 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u1MCmA4Q003527
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Mon, 22 Feb 2016 12:48:10 GMT
Received: from abhmp0011.oracle.com (abhmp0011.oracle.com [141.146.116.17])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u1MCmAiW016015;
	Mon, 22 Feb 2016 12:48:10 GMT
Received: from olila.local.net-space.pl (/10.175.203.154)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Mon, 22 Feb 2016 04:48:09 -0800
Date: Mon, 22 Feb 2016 13:48:05 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: Juergen Gross <jgross@suse.com>
Subject: Re: [PATCH v4 10/11] xen: modify page table construction
Message-ID: <20160222124805.GS3482@olila.local.net-space.pl>
References: <1456120999-5639-1-git-send-email-jgross@suse.com>
	<1456120999-5639-11-git-send-email-jgross@suse.com>
	<20160222091748.GO3482@olila.local.net-space.pl>
	<56CAD4E0.80304@suse.com>
	<20160222121858.GQ3482@olila.local.net-space.pl>
	<56CAFF66.1080709@suse.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <56CAFF66.1080709@suse.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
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
X-List-Received-Date: Mon, 22 Feb 2016 12:48:23 -0000

On Mon, Feb 22, 2016 at 01:30:30PM +0100, Juergen Gross wrote:
> On 22/02/16 13:18, Daniel Kiper wrote:
> > On Mon, Feb 22, 2016 at 10:29:04AM +0100, Juergen Gross wrote:
> >> On 22/02/16 10:17, Daniel Kiper wrote:
> >>> On Mon, Feb 22, 2016 at 07:03:18AM +0100, Juergen Gross wrote:
> >>>> Modify the page table construction to allow multiple virtual regions
> >>>> to be mapped. This is done as preparation for removing the p2m list
> >>>> from the initial kernel mapping in order to support huge pv domains.
> >>>>
> >>>> This allows a cleaner approach for mapping the relocator page by
> >>>> using this capability.
> >>>>
> >>>> The interface to the assembler level of the relocator has to be changed
> >>>> in order to be able to process multiple page table areas.
> >>>>
> >>>> Signed-off-by: Juergen Gross <jgross@suse.com>
> >>>> ---
> >>>> V4: align variables in assembly sources
> >>>>     use separate structure define as requested by Daniel Kiper
> >>>>
> >>>> V3: use constants instead of numbers as requested by Daniel Kiper
> >>>>     add lots of comments to assembly code as requested by Daniel Kiper
> >>>> ---
> >>>>  grub-core/lib/i386/xen/relocator.S   |  88 ++++++----
> >>>>  grub-core/lib/x86_64/xen/relocator.S | 135 ++++++---------
> >>>>  grub-core/lib/xen/relocator.c        |  28 ++-
> >>>>  grub-core/loader/i386/xen.c          | 325 ++++++++++++++++++++++++-----------
> >>>>  include/grub/i386/memory.h           |   7 +
> >>>>  include/grub/xen/relocator.h         |   6 +-
> >>>>  6 files changed, 359 insertions(+), 230 deletions(-)
> >>>>
> >>>> diff --git a/grub-core/lib/i386/xen/relocator.S b/grub-core/lib/i386/xen/relocator.S
> >>>> index 694a54c..f8d135a 100644
> >>>> --- a/grub-core/lib/i386/xen/relocator.S
> >>>> +++ b/grub-core/lib/i386/xen/relocator.S
> >>>> @@ -102,6 +112,10 @@ VARIABLE(grub_relocator_xen_remap_continue)
> >>>>
> >>>>  	jmp *%eax
> >>>>
> >>>> +	.p2align 2
> >>>
> >>> I do not think this is needed but...
> >>
> >> Even if the processor does allow unaligned loads: it's cleaner to
> >> avoid them.
> >
> > I do not think that it pays here. However, if you are going
> > to leave .p2align please align other variables too.
>
> Which?
>
> The only candidate would be grub_relocator_xen_mmu_op which already
> is aligned due to above p2align. All other variables must be kept

If that is all then OK. However, IMO, it does not pays here and there.

> as they are, because they are part of instructions and alignment would
> break the code.

I am aware of that.

> >>>> diff --git a/grub-core/lib/x86_64/xen/relocator.S b/grub-core/lib/x86_64/xen/relocator.S
> >>>> index 92e9e72..38ae157 100644
> >>>> --- a/grub-core/lib/x86_64/xen/relocator.S
> >>>> +++ b/grub-core/lib/x86_64/xen/relocator.S
> >>>>
> >>>>  	jmp *%rax
> >>>>
> >>>> -LOCAL(mmu_op):
> >>>> +	.p2align 3
> >>>
> >>> Ditto...
> >>>
> >>>> diff --git a/grub-core/lib/xen/relocator.c b/grub-core/lib/xen/relocator.c
> >>>> index 8f427d3..a05b253 100644
> >>>> --- a/grub-core/lib/xen/relocator.c
> >>>> +++ b/grub-core/lib/xen/relocator.c
> >>>> @@ -29,6 +29,11 @@
> >>>>
> >>>>  typedef grub_addr_t grub_xen_reg_t;
> >>>>
> >>>> +struct grub_relocator_xen_paging_area {
> >>>> +  grub_xen_reg_t start;
> >>>> +  grub_xen_reg_t size;
> >>>> +};
> >>>> +
> >>>
> >>> ... this should have GRUB_PACKED because compiler may
> >>> add padding to align size member.
> >>
> >> Why would the compiler add padding to a structure containing two items
> >> of the same type? I don't think the C standard would allow this.
> >>
> >> grub_xen_reg_t is either unsigned (32 bit) or unsigned long (64 bit).
> >> There is no way this could require any padding.
> >
> > You are right but we should add this here just in case.
>
> Sorry, I don't think this makes any sense. The C standard is very clear
> in this case: a type requiring a special alignment has always a length
> being a multiple of that alignment. Otherwise arrays wouldn't work.

Sorry, I am not sure what do you mean by that.

> Adding GRUB_PACKED would make the code less clear IMO. Finding such a
> qualifier in some code I want to modify would make me search for the
> reason for it which isn't existing.

If maintainers do not object I am not going to insist on that any longer.

Daniel

