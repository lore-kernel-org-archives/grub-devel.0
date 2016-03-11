Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeNar-0007w5-KJ
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 08:59:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49127)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeN6K-00056O-LH
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:27:33 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeN6H-00006A-Uk
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:27:32 -0500
Received: from aserp1040.oracle.com ([141.146.126.69]:22231)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <daniel.kiper@oracle.com>) id 1aeN6H-00005j-Om
	for grub-devel@gnu.org; Fri, 11 Mar 2016 08:27:29 -0500
Received: from userv0022.oracle.com (userv0022.oracle.com [156.151.31.74])
	by aserp1040.oracle.com (Sentrion-MTA-4.3.2/Sentrion-MTA-4.3.2) with
	ESMTP id u2BDRIeH018638
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Mar 2016 13:27:18 GMT
Received: from userv0122.oracle.com (userv0122.oracle.com [156.151.31.75])
	by userv0022.oracle.com (8.14.4/8.13.8) with ESMTP id u2BDRHrF021402
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256
	verify=FAIL); Fri, 11 Mar 2016 13:27:18 GMT
Received: from abhmp0019.oracle.com (abhmp0019.oracle.com [141.146.116.25])
	by userv0122.oracle.com (8.14.4/8.14.4) with ESMTP id u2BDRG0X009971;
	Fri, 11 Mar 2016 13:27:17 GMT
Received: from olila.local.net-space.pl (/10.175.176.247)
	by default (Oracle Beehive Gateway v4.0)
	with ESMTP ; Fri, 11 Mar 2016 05:27:16 -0800
Date: Fri, 11 Mar 2016 14:27:10 +0100
From: Daniel Kiper <daniel.kiper@oracle.com>
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Subject: Re: [GRUB2 PATCH v3 2/4] multiboot2: Add tags used to pass
	ImageHandle to loaded image
Message-ID: <20160311132710.GZ3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-3-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JO_K74jVJFUAm2H9Ki7y-PQa8AM_Den9BDQYBEqvjLKPA@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JO_K74jVJFUAm2H9Ki7y-PQa8AM_Den9BDQYBEqvjLKPA@mail.gmail.com>
User-Agent: Mutt/1.5.21 (2010-09-15)
X-Source-IP: userv0022.oracle.com [156.151.31.74]
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 141.146.126.69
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
X-List-Received-Date: Fri, 11 Mar 2016 13:27:34 -0000

On Thu, Mar 10, 2016 at 09:26:06PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> On Wednesday, March 2, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:
>
> > Add tags used to pass ImageHandle to loaded image if requested.
> > It is used by at least ExitBootServices() function.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>>
> > ---
> > v3 - suggestions/fixes:
> >    - mbi EFI related stuff size calculation
> >      should depend on target architecture
> >      (suggested by Konrad Rzeszutek Wilk),
> >    - use plain type instead of pointer
> >      dereference as sizeof() argument
> >      (suggested by Konrad Rzeszutek Wilk),
> >    - improve commit message
> >      (suggested by Konrad Rzeszutek Wilk).
> > ---
> >  grub-core/loader/multiboot_mbi2.c |   50
> > ++++++++++++++++++++++++++++++-------
> >  include/multiboot2.h              |   16 ++++++++++++
> >  2 files changed, 57 insertions(+), 9 deletions(-)
> >
> > diff --git a/grub-core/loader/multiboot_mbi2.c
> > b/grub-core/loader/multiboot_mbi2.c
> > index a3dca90..7591edc 100644
> > --- a/grub-core/loader/multiboot_mbi2.c
> > +++ b/grub-core/loader/multiboot_mbi2.c
> > @@ -172,6 +172,8 @@ grub_multiboot_load (grub_file_t file, const char
> > *filename)
> >               case MULTIBOOT_TAG_TYPE_NETWORK:
> >               case MULTIBOOT_TAG_TYPE_EFI_MMAP:
> >               case MULTIBOOT_TAG_TYPE_EFI_BS:
> > +             case MULTIBOOT_TAG_TYPE_EFI32_IH:
> > +             case MULTIBOOT_TAG_TYPE_EFI64_IH:
> >                 break;
> >
> >               default:
> > @@ -407,16 +409,22 @@ grub_multiboot_get_mbi_size (void)
> >                  + grub_get_multiboot_mmap_count ()
> >                  * sizeof (struct multiboot_mmap_entry)),
> > MULTIBOOT_TAG_ALIGN)
> >      + ALIGN_UP (sizeof (struct multiboot_tag_framebuffer),
> > MULTIBOOT_TAG_ALIGN)
> > +#ifdef GRUB_MACHINE_EFI
> > +#ifdef __i386__
> >      + ALIGN_UP (sizeof (struct multiboot_tag_efi32), MULTIBOOT_TAG_ALIGN)
> > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih),
> > MULTIBOOT_TAG_ALIGN)
> > +#endif
> > +#ifdef __x86_64__
> >      + ALIGN_UP (sizeof (struct multiboot_tag_efi64), MULTIBOOT_TAG_ALIGN)
> > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih),
> > MULTIBOOT_TAG_ALIGN)
> > +#endif
> > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> > +               + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> > +#endif
> >
> It doesn't need to be exact. It's just an upper bound. Feel free to
> simplify knowing this, removing few #ifdef.

OK.

> >      + ALIGN_UP (sizeof (struct multiboot_tag_old_acpi)
> >                 + sizeof (struct grub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN)
> >      + acpiv2_size ()
> >      + net_size ()
> > -#ifdef GRUB_MACHINE_EFI
> > -    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> > -               + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> > -#endif
> >      + sizeof (struct multiboot_tag_vbe) + MULTIBOOT_TAG_ALIGN - 1
> >      + sizeof (struct multiboot_tag_apm) + MULTIBOOT_TAG_ALIGN - 1;
> >  }
> > @@ -907,11 +915,35 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
> >
> >    if (keep_bs)
> >      {
> > -      struct multiboot_tag *tag = (struct multiboot_tag *) ptrorig;
> > -      tag->type = MULTIBOOT_TAG_TYPE_EFI_BS;
> > -      tag->size = sizeof (struct multiboot_tag);
> > -      ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > -       / sizeof (grub_properly_aligned_t);
> > +      {
> > +       struct multiboot_tag *tag = (struct multiboot_tag *) ptrorig;
> > +       tag->type = MULTIBOOT_TAG_TYPE_EFI_BS;
> > +       tag->size = sizeof (struct multiboot_tag);
> > +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > +         / sizeof (grub_properly_aligned_t);
> > +      }
> > +
> > +#ifdef __i386__
> > +      {
> > +       struct multiboot_tag_efi32_ih *tag = (struct
> > multiboot_tag_efi32_ih *) ptrorig;
> > +       tag->type = MULTIBOOT_TAG_TYPE_EFI32_IH;
> > +       tag->size = sizeof (struct multiboot_tag_efi32_ih);
> > +       tag->pointer = (grub_addr_t) grub_efi_image_handle;
> > +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > +         / sizeof (grub_properly_aligned_t);
> > +      }
> > +#endif
> > +
> > +#ifdef __x86_64__
> > +      {
> > +       struct multiboot_tag_efi64_ih *tag = (struct
> > multiboot_tag_efi64_ih *) ptrorig;
> > +       tag->type = MULTIBOOT_TAG_TYPE_EFI64_IH;
> > +       tag->size = sizeof (struct multiboot_tag_efi64_ih);
> > +       tag->pointer = (grub_addr_t) grub_efi_image_handle;
> > +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > +         / sizeof (grub_properly_aligned_t);
> > +      }
> > +#endif
> >      }
> >  #endif
> >
> > diff --git a/include/multiboot2.h b/include/multiboot2.h
> > index d96aa40..36a174f 100644
> > --- a/include/multiboot2.h
> > +++ b/include/multiboot2.h
> > @@ -60,6 +60,8 @@
> >  #define MULTIBOOT_TAG_TYPE_NETWORK           16
> >  #define MULTIBOOT_TAG_TYPE_EFI_MMAP          17
> >  #define MULTIBOOT_TAG_TYPE_EFI_BS            18
> > +#define MULTIBOOT_TAG_TYPE_EFI32_IH          19
> > +#define MULTIBOOT_TAG_TYPE_EFI64_IH          20
> >
> Is there a followup to define those in texi doc as well?

No problem. Which one should I update?

Daniel

