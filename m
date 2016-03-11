Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeNaq-0007ss-37
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 08:59:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48157)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeN2e-0004Q5-Bm
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:23:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeN2b-0007Kq-Kf
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:23:44 -0500
Received: from userp1040.oracle.com ([156.151.31.81]:28204)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeN2b-0007KH-EF
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:23:41 -0500
Received: from userv0021.oracle.com (userv0021.oracle.com [156.151.31.71])
	by userp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u2BDNYOG011025
	(version=TLSv1 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK);
	Fri, 11 Mar 2016 13:23:34 GMT
Received: from aserv0121.oracle.com (aserv0121.oracle.com [141.146.126.235])
	by userv0021.oracle.com (8.13.8/8.13.8) with ESMTP id u2BDNXkU012347
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=FAIL);
	Fri, 11 Mar 2016 13:23:34 GMT
Received: from abhmp0003.oracle.com (abhmp0003.oracle.com [141.146.116.9])
	by aserv0121.oracle.com (8.13.8/8.13.8) with ESMTP id u2BDNX1r022489;
	Fri, 11 Mar 2016 13:23:33 GMT
Received: from olila.local.net-space.pl (/10.175.176.247)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 11 Mar 2016 05:23:32 -0800
Date: Fri, 11 Mar 2016 14:23:24 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [GRUB2 PATCH v3 1/4] i386/relocator: Add grub_relocator64_efi
	relocator
Message-ID: <20160311132324.GY3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-2-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JOUj_dF5EwpCzYt8a3T76T3wOzfVCTOy=WLhvR5XqqyAw@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JOUj_dF5EwpCzYt8a3T76T3wOzfVCTOy=WLhvR5XqqyAw@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0021.oracle.com [156.151.31.71]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 156.151.31.81
X-Mailman-Approved-At: Fri, 11 Mar 2016 08:59:01 -0500
Cc: "jgross@suse.com" <jgross@suse.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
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
X-List-Received-Date: Fri, 11 Mar 2016 13:23:45 -0000

On Thu, Mar 10, 2016 at 09:23:23PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> On Wednesday, March 2, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > Add grub_relocator64_efi relocator. It will be used on EFI 64-bit platforms
> > when multiboot2 compatible image requests MULTIBOOT_TAG_TYPE_EFI_BS.
> > Relocator
> > will set lower parts of %rax and %rbx accordingly to multiboot2
> > specification.
> > On the other hand processor mode, just before jumping into loaded image,
> > will
> > be set accordingly to Unified Extensible Firmware Interface Specification,
> > Version 2.4 Errata B, section 2.3.4, x64 Platforms, boot services. This way
> > loaded image will be able to use EFI boot services without any issues.
> >
> > If idea is accepted I will prepare grub_relocator32_efi relocator too.

OK, as I can see idea in general is accepted. Do you want
grub_relocator32_efi in 2.02 or 2.03 is OK?

> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>>
> > ---
> > v3 - suggestions/fixes:
> >    - reuse grub-core/lib/i386/relocator64.S code
> >      instead of creating separate assembly file
> >      (suggested by Vladimir 'phcoder' Serbinenko),
> >    - grub_multiboot_boot() cleanup
> >      (suggested by Vladimir 'phcoder' Serbinenko),
> >    - reuse multiboot_header_tag_entry_address struct instead
> >      of creating new one for EFI 64-bit entry point
> >      (suggested by Vladimir 'phcoder' Serbinenko).
> > ---
> >  grub-core/lib/i386/relocator.c    |   48
> > ++++++++++++++++++++++++++++++++++
> >  grub-core/lib/i386/relocator64.S  |    3 +++
> >  grub-core/loader/multiboot.c      |   51
> > +++++++++++++++++++++++++++++++++----
> >  grub-core/loader/multiboot_mbi2.c |   19 +++++++++++---
> >  include/grub/i386/multiboot.h     |   11 ++++++++
> >  include/grub/i386/relocator.h     |   21 +++++++++++++++
> >  include/multiboot2.h              |    1 +
> >  7 files changed, 145 insertions(+), 9 deletions(-)
> >
> > diff --git a/grub-core/lib/i386/relocator.c
> > b/grub-core/lib/i386/relocator.c
> > index 71dd4f0..2b0c260 100644
> > --- a/grub-core/lib/i386/relocator.c
> > +++ b/grub-core/lib/i386/relocator.c
> > @@ -69,6 +69,13 @@ extern grub_uint64_t grub_relocator64_rsi;
> >  extern grub_addr_t grub_relocator64_cr3;
> >  extern struct grub_i386_idt grub_relocator16_idt;
> >
> > +#ifdef GRUB_MACHINE_EFI
> > +#ifdef __x86_64__
> > +extern grub_uint8_t grub_relocator64_efi_start;
> > +extern grub_uint8_t grub_relocator64_efi_end;
> > +#endif
> > +#endif
> > +
> >
> Can we move this and all to a separate file to avoid too many #ifdef ?

Do you think about grub-core/lib/i386/relocator-efi.c or something like that?
If yes then I do not think it is a problem.

Daniel

