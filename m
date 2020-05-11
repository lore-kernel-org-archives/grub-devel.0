Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jY9Lj-0001Ww-M3
	for mharc-grub-devel@gnu.org; Mon, 11 May 2020 10:24:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57772)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9Li-0001Wc-NT
 for grub-devel@gnu.org; Mon, 11 May 2020 10:24:06 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:35636)
 by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:192)
 (Exim 4.90_1) (envelope-from <dkiper@net-space.pl>)
 id 1jY9Lg-00009c-Bl
 for grub-devel@gnu.org; Mon, 11 May 2020 10:24:06 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:50548 "EHLO
 tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
 id S1949239AbgEKOX7 (ORCPT <rfc822;grub-devel@gnu.org>);
 Mon, 11 May 2020 16:23:59 +0200
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
 as: dkiper
Date: Mon, 11 May 2020 16:23:56 +0200
From: Daniel Kiper <dkiper@net-space.pl>
To: "Chen, Zide" <zide.chen@intel.com>
Cc: "grub-devel@gnu.org" <grub-devel@gnu.org>
Subject: Re: [PATCH] multiboot2: Add module relocatable tag to support
 modules relocation
Message-ID: <20200511142356.xfnudiut6ov7fukf@tomti.i.net-space.pl>
References: <20200416225609.1049-1-zide.chen@intel.com>
 <20200507125340.agjqjyz3dzt2akff@tomti.i.net-space.pl>
 <636297D5EBADD745BF4BDD83AA58243931FF7572@ORSMSX102.amr.corp.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <636297D5EBADD745BF4BDD83AA58243931FF7572@ORSMSX102.amr.corp.intel.com>
User-Agent: NeoMutt/20170113 (1.7.2)
Received-SPF: pass client-ip=84.10.22.86; envelope-from=dkiper@net-space.pl;
 helo=dibed.net-space.pl
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/05/11 10:23:59
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 May 2020 14:24:06 -0000

On Thu, May 07, 2020 at 09:31:24PM +0000, Chen, Zide wrote:
> Hi Daniel,
>
> Thank you very much for your review! Comments inline:
>
> Best Regards,
> Zide
>
> > -----Original Message-----
> > From: Daniel Kiper <dkiper@net-space.pl>
> > Sent: Thursday, May 7, 2020 5:54 AM
> > To: Chen, Zide <zide.chen@intel.com>
> > Cc: grub-devel@gnu.org
> > Subject: Re: [PATCH] multiboot2: Add module relocatable tag to support modules relocation
> >
> > On Thu, Apr 16, 2020 at 03:56:08PM -0700, Zide Chen wrote:
> > > Also change the name from "relocatable header tag" to "kernel relocatable
> > > tag" to make it less confusing. These two tags are independent from each
> > > other.
> >
> > First of all, the commit message should say what the patch does and why.
> > Just in a few words. You do not need to repeat everything from below.
> > Though it have to be clear what happens without looking at the patch content.
>
> Yes, will do.
>
> > Additionally, may I ask you to send new patch for Multiboo2 spec with
> > "[MULTIBOOT2 SPEC PATCH]" subject prefix instead of normal "[PATCH]" one?
>
> Yes, will do.
>
> > > Signed-off-by: Zide Chen <zide.chen@intel.com>
> > > ---
> > >  doc/multiboot.texi | 51 +++++++++++++++++++++++++++++++++++++++++-----
> > >  doc/multiboot2.h   | 11 ++++++++++
> > >  2 files changed, 57 insertions(+), 5 deletions(-)
> > >
> > > diff --git a/doc/multiboot.texi b/doc/multiboot.texi
> > > index df8a0d056e76..bf0150dc86a0 100644
> > > --- a/doc/multiboot.texi
> > > +++ b/doc/multiboot.texi
> > > @@ -355,7 +355,8 @@ executable header.
> > >  * Console header tags::
> > >  * Module alignment tag::
> > >  * EFI boot services tag::
> > > -* Relocatable header tag::
> > > +* Kernel relocatable tag::
> > > +* Module relocatable tag::
> >
> > IMO this is not "Module relocatable tag". It is rather "Module load
> > preferences tag".
>
> Sure, I can change the name. I chose this name because the contain of this new tag is almost identical to the
> relocatable header tag.
>
> > >  @end menu
> > >
> > > @@ -691,8 +692,8 @@ u32     | size = 8          |
> > >  This tag indicates that payload supports starting without
> > >  terminating boot services.
> > >
> > > -@node Relocatable header tag
> > > -@subsection Relocatable header tag
> > > +@node Kernel relocatable tag
> > > +@subsection Kernel relocatable tag
> >
> > I am OK with this change. However, it should be done in separate patch.
>
> If this new tag is not named as "module relocatable tag", then I don't think it's needed to do this name changing any more,
> since now these two names are not confusing any more.

OK.

[...]

> > > +highest possible address but not higher than max_addr.
> >
> > After reading all threads related to this change somehow I got an
> > impression that you want to use this tag to ask the booloader to load
> > the modules above the kernel. Am I right? If this is true then we should
> > have another value, 4, which says: please load modules above the kernel.
> > ...and maybe 8 for below the kernel... Or vice versa would be better.
> > Otherwise IMO you will be playing games with relocatable tag and this
> > new tag to gain what you want. This will be not nice and maybe not very
> > reliable.
>
> Not really. My purpose is to load modules not in the lower address and it doesn't
> Matter whether it's loaded before or after kernel image.

Then you can ignore my comment above.

Daniel

