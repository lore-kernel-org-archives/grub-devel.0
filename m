Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeUu8-0006XE-S7
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 16:47:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35243)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeP9w-0004m0-Ug
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:39:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeP9u-0002h9-Vf
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:39:24 -0500
Received: from mail-wm0-x243.google.com ([2a00:1450:400c:c09::243]:33376)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeP9u-0002gv-DO
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:39:22 -0500
Received: by mail-wm0-x243.google.com with SMTP id n186so3152427wmn.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 07:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=Ybu8UubDLf+CEJQqXv9YQ4mpLsDClu8x7BXYiACux58=;
	b=jZywYHFcFFVroQVWJpK2iWiWoHkFyyfIwZJuG1gzSKxI0x/M655hbBwX1+DEsPsW9x
	6dDSO8tItDweBe16apAZHK2apV4rptkARVzKVyXAf7eHuJ028DufqXAaM8+lbMZCSvqU
	1YSUSQuhS+jnTAAZ/G8w3ZgaVqUugAGDzVqxZiibqgSJewaxARrrAiyf4UIChz3GOOEL
	wXahV7kyT7h7MjlEAzwRALexDqaXL0dJ+haQBbplPJG2WV+8b3jqAmPYA4S2c3PzlR4J
	23UUMcGFVN1Rff5L97XucX80qLrJfion8C2ufPxGcGTnIxMhOd+H7RmFbWO6ldc0Su+u
	54Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=Ybu8UubDLf+CEJQqXv9YQ4mpLsDClu8x7BXYiACux58=;
	b=a5LG+ZUK2GKbEUNlIVL1Vwig3AHH4EPXZC4oDR4fg4DxTTTMPB4VMD+846kdErV4s/
	Jq5V7dqujfsVUbtrwfRiP4Z4SDk92zwzHV0y41ec/KIxaVaeirGbTvyTvpnqsNNsyJXn
	2c0eAUJCNowrC4NOSMhfRwMjPmuoN73QPMkOJWYEXap403queBcKs4MGUqT3/yMCmXzn
	PiX6xyO1sZt3mfVVop9OMerdyFJzF0FGyTqCjegD4yZiiNEmw5AA4CXX6B6Pew4iBsN9
	4JnKJwyJHe/Yihq4XUsogTmPlID1ExhpAQQsExaiMxMGq595DLEXhcX1ddhGzm76oFhB
	B3/A==
X-Gm-Message-State: AD7BkJJv/eVntsYmRmso+sLGLGMv66XpMcNErtClrWldjUwTMWUKDHB8zuurcnIkXpJwpZI8qSrrd279YN50ig==
MIME-Version: 1.0
X-Received: by 10.28.113.155 with SMTP id d27mr3760123wmi.67.1457710761351;
	Fri, 11 Mar 2016 07:39:21 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 07:39:21 -0800 (PST)
In-Reply-To: <20160311132710.GZ3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<1456937500-7855-3-git-send-email-daniel.kiper@oracle.com>
	<CAEaD8JO_K74jVJFUAm2H9Ki7y-PQa8AM_Den9BDQYBEqvjLKPA@mail.gmail.com>
	<20160311132710.GZ3500@olila.local.net-space.pl>
Date: Fri, 11 Mar 2016 16:39:21 +0100
Message-ID: <CAEaD8JP6Z29T0SLhKps1sN9aU8+-RioVLHGTYKWb0Sb9hZnd5g@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 2/4] multiboot2: Add tags used to pass
	ImageHandle to loaded image
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=001a1147cd9c1da341052dc7bce9
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::243
X-Mailman-Approved-At: Fri, 11 Mar 2016 16:47:25 -0500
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
X-List-Received-Date: Fri, 11 Mar 2016 15:39:27 -0000

--001a1147cd9c1da341052dc7bce9
Content-Type: text/plain; charset=UTF-8

On Friday, March 11, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Thu, Mar 10, 2016 at 09:26:06PM +0100, Vladimir 'phcoder' Serbinenko
> wrote:
> > On Wednesday, March 2, 2016, Daniel Kiper <daniel.kiper@oracle.com
> <javascript:;>> wrote:
> >
> > > Add tags used to pass ImageHandle to loaded image if requested.
> > > It is used by at least ExitBootServices() function.
> > >
> > > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com <javascript:;>
> <javascript:;>>
> > > ---
> > > v3 - suggestions/fixes:
> > >    - mbi EFI related stuff size calculation
> > >      should depend on target architecture
> > >      (suggested by Konrad Rzeszutek Wilk),
> > >    - use plain type instead of pointer
> > >      dereference as sizeof() argument
> > >      (suggested by Konrad Rzeszutek Wilk),
> > >    - improve commit message
> > >      (suggested by Konrad Rzeszutek Wilk).
> > > ---
> > >  grub-core/loader/multiboot_mbi2.c |   50
> > > ++++++++++++++++++++++++++++++-------
> > >  include/multiboot2.h              |   16 ++++++++++++
> > >  2 files changed, 57 insertions(+), 9 deletions(-)
> > >
> > > diff --git a/grub-core/loader/multiboot_mbi2.c
> > > b/grub-core/loader/multiboot_mbi2.c
> > > index a3dca90..7591edc 100644
> > > --- a/grub-core/loader/multiboot_mbi2.c
> > > +++ b/grub-core/loader/multiboot_mbi2.c
> > > @@ -172,6 +172,8 @@ grub_multiboot_load (grub_file_t file, const char
> > > *filename)
> > >               case MULTIBOOT_TAG_TYPE_NETWORK:
> > >               case MULTIBOOT_TAG_TYPE_EFI_MMAP:
> > >               case MULTIBOOT_TAG_TYPE_EFI_BS:
> > > +             case MULTIBOOT_TAG_TYPE_EFI32_IH:
> > > +             case MULTIBOOT_TAG_TYPE_EFI64_IH:
> > >                 break;
> > >
> > >               default:
> > > @@ -407,16 +409,22 @@ grub_multiboot_get_mbi_size (void)
> > >                  + grub_get_multiboot_mmap_count ()
> > >                  * sizeof (struct multiboot_mmap_entry)),
> > > MULTIBOOT_TAG_ALIGN)
> > >      + ALIGN_UP (sizeof (struct multiboot_tag_framebuffer),
> > > MULTIBOOT_TAG_ALIGN)
> > > +#ifdef GRUB_MACHINE_EFI
> > > +#ifdef __i386__
> > >      + ALIGN_UP (sizeof (struct multiboot_tag_efi32),
> MULTIBOOT_TAG_ALIGN)
> > > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih),
> > > MULTIBOOT_TAG_ALIGN)
> > > +#endif
> > > +#ifdef __x86_64__
> > >      + ALIGN_UP (sizeof (struct multiboot_tag_efi64),
> MULTIBOOT_TAG_ALIGN)
> > > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih),
> > > MULTIBOOT_TAG_ALIGN)
> > > +#endif
> > > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> > > +               + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> > > +#endif
> > >
> > It doesn't need to be exact. It's just an upper bound. Feel free to
> > simplify knowing this, removing few #ifdef.
>
> OK.
>
> > >      + ALIGN_UP (sizeof (struct multiboot_tag_old_acpi)
> > >                 + sizeof (struct grub_acpi_rsdp_v10),
> MULTIBOOT_TAG_ALIGN)
> > >      + acpiv2_size ()
> > >      + net_size ()
> > > -#ifdef GRUB_MACHINE_EFI
> > > -    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> > > -               + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> > > -#endif
> > >      + sizeof (struct multiboot_tag_vbe) + MULTIBOOT_TAG_ALIGN - 1
> > >      + sizeof (struct multiboot_tag_apm) + MULTIBOOT_TAG_ALIGN - 1;
> > >  }
> > > @@ -907,11 +915,35 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
> > >
> > >    if (keep_bs)
> > >      {
> > > -      struct multiboot_tag *tag = (struct multiboot_tag *) ptrorig;
> > > -      tag->type = MULTIBOOT_TAG_TYPE_EFI_BS;
> > > -      tag->size = sizeof (struct multiboot_tag);
> > > -      ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > > -       / sizeof (grub_properly_aligned_t);
> > > +      {
> > > +       struct multiboot_tag *tag = (struct multiboot_tag *) ptrorig;
> > > +       tag->type = MULTIBOOT_TAG_TYPE_EFI_BS;
> > > +       tag->size = sizeof (struct multiboot_tag);
> > > +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > > +         / sizeof (grub_properly_aligned_t);
> > > +      }
> > > +
> > > +#ifdef __i386__
> > > +      {
> > > +       struct multiboot_tag_efi32_ih *tag = (struct
> > > multiboot_tag_efi32_ih *) ptrorig;
> > > +       tag->type = MULTIBOOT_TAG_TYPE_EFI32_IH;
> > > +       tag->size = sizeof (struct multiboot_tag_efi32_ih);
> > > +       tag->pointer = (grub_addr_t) grub_efi_image_handle;
> > > +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > > +         / sizeof (grub_properly_aligned_t);
> > > +      }
> > > +#endif
> > > +
> > > +#ifdef __x86_64__
> > > +      {
> > > +       struct multiboot_tag_efi64_ih *tag = (struct
> > > multiboot_tag_efi64_ih *) ptrorig;
> > > +       tag->type = MULTIBOOT_TAG_TYPE_EFI64_IH;
> > > +       tag->size = sizeof (struct multiboot_tag_efi64_ih);
> > > +       tag->pointer = (grub_addr_t) grub_efi_image_handle;
> > > +       ptrorig += ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > > +         / sizeof (grub_properly_aligned_t);
> > > +      }
> > > +#endif
> > >      }
> > >  #endif
> > >
> > > diff --git a/include/multiboot2.h b/include/multiboot2.h
> > > index d96aa40..36a174f 100644
> > > --- a/include/multiboot2.h
> > > +++ b/include/multiboot2.h
> > > @@ -60,6 +60,8 @@
> > >  #define MULTIBOOT_TAG_TYPE_NETWORK           16
> > >  #define MULTIBOOT_TAG_TYPE_EFI_MMAP          17
> > >  #define MULTIBOOT_TAG_TYPE_EFI_BS            18
> > > +#define MULTIBOOT_TAG_TYPE_EFI32_IH          19
> > > +#define MULTIBOOT_TAG_TYPE_EFI64_IH          20
> > >
> > Is there a followup to define those in texi doc as well?
>
> No problem. Which one should I update?
>
It's in the branch 'multiboot2' in git:
http://git.savannah.gnu.org/cgit/grub.git/tree/doc/multiboot.texi?h=multiboot2


>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1147cd9c1da341052dc7bce9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Friday, March 11, 2016, Daniel Kiper &lt;<a href=3D"mailto:danie=
l.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">On Thu, Mar 10, 2016 at 09:26:06PM +0100, Vladimir &#39;p=
hcoder&#39; Serbinenko wrote:<br>
&gt; On Wednesday, March 2, 2016, Daniel Kiper &lt;<a href=3D"javascript:;"=
 onclick=3D"_e(event, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">d=
aniel.kiper@oracle.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; Add tags used to pass ImageHandle to loaded image if requested.<b=
r>
&gt; &gt; It is used by at least ExitBootServices() function.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"javascript:;" onclick=
=3D"_e(event, &#39;cvml&#39;, &#39;daniel.kiper@oracle.com&#39;)">daniel.ki=
per@oracle.com</a> &lt;javascript:;&gt;&gt;<br>
&gt; &gt; ---<br>
&gt; &gt; v3 - suggestions/fixes:<br>
&gt; &gt;=C2=A0 =C2=A0 - mbi EFI related stuff size calculation<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 should depend on target architecture<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Konrad Rzeszutek Wilk),<br>
&gt; &gt;=C2=A0 =C2=A0 - use plain type instead of pointer<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 dereference as sizeof() argument<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Konrad Rzeszutek Wilk),<br>
&gt; &gt;=C2=A0 =C2=A0 - improve commit message<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 (suggested by Konrad Rzeszutek Wilk).<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A050<br>
&gt; &gt; ++++++++++++++++++++++++++++++-------<br>
&gt; &gt;=C2=A0 include/multiboot2.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 =C2=A016 ++++++++++++<br>
&gt; &gt;=C2=A0 2 files changed, 57 insertions(+), 9 deletions(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; b/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; index a3dca90..7591edc 100644<br>
&gt; &gt; --- a/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; +++ b/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; @@ -172,6 +172,8 @@ grub_multiboot_load (grub_file_t file, const =
char<br>
&gt; &gt; *filename)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIB=
OOT_TAG_TYPE_NETWORK:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIB=
OOT_TAG_TYPE_EFI_MMAP:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIB=
OOT_TAG_TYPE_EFI_BS:<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_T=
AG_TYPE_EFI32_IH:<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_T=
AG_TYPE_EFI64_IH:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0brea=
k;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br=
>
&gt; &gt; @@ -407,16 +409,22 @@ grub_multiboot_get_mbi_size (void)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + g=
rub_get_multiboot_mmap_count ()<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * s=
izeof (struct multiboot_mmap_entry)),<br>
&gt; &gt; MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_fram=
ebuffer),<br>
&gt; &gt; MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +#ifdef GRUB_MACHINE_EFI<br>
&gt; &gt; +#ifdef __i386__<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi3=
2), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih)=
,<br>
&gt; &gt; MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +#endif<br>
&gt; &gt; +#ifdef __x86_64__<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi6=
4), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih)=
,<br>
&gt; &gt; MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +#endif<br>
&gt; &gt; +=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)=
<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ efi_mma=
p_size, MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +#endif<br>
&gt; &gt;<br>
&gt; It doesn&#39;t need to be exact. It&#39;s just an upper bound. Feel fr=
ee to<br>
&gt; simplify knowing this, removing few #ifdef.<br>
<br>
OK.<br>
<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_old_=
acpi)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ si=
zeof (struct grub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + acpiv2_size ()<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + net_size ()<br>
&gt; &gt; -#ifdef GRUB_MACHINE_EFI<br>
&gt; &gt; -=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)=
<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ efi_mma=
p_size, MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; -#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + sizeof (struct multiboot_tag_vbe) + MULTIBO=
OT_TAG_ALIGN - 1<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + sizeof (struct multiboot_tag_apm) + MULTIBO=
OT_TAG_ALIGN - 1;<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt; @@ -907,11 +915,35 @@ grub_multiboot_make_mbi (grub_uint32_t *tar=
get)<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 if (keep_bs)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 struct multiboot_tag *tag =3D (struct multi=
boot_tag *) ptrorig;<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI_BS;=
<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 tag-&gt;size =3D sizeof (struct multiboot_t=
ag);<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIB=
OOT_TAG_ALIGN)<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0struct multiboot_tag *tag =3D (struct=
 multiboot_tag *) ptrorig;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_E=
FI_BS;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (struct multi=
boot_tag);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, =
MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligne=
d_t);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +#ifdef __i386__<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0struct multiboot_tag_efi32_ih *tag =
=3D (struct<br>
&gt; &gt; multiboot_tag_efi32_ih *) ptrorig;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_E=
FI32_IH;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (struct multi=
boot_tag_efi32_ih);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;pointer =3D (grub_addr_t) gru=
b_efi_image_handle;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, =
MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligne=
d_t);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +#endif<br>
&gt; &gt; +<br>
&gt; &gt; +#ifdef __x86_64__<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0struct multiboot_tag_efi64_ih *tag =
=3D (struct<br>
&gt; &gt; multiboot_tag_efi64_ih *) ptrorig;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_E=
FI64_IH;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (struct multi=
boot_tag_efi64_ih);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0tag-&gt;pointer =3D (grub_addr_t) gru=
b_efi_image_handle;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, =
MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligne=
d_t);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt;=C2=A0 #endif<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/include/multiboot2.h b/include/multiboot2.h<br>
&gt; &gt; index d96aa40..36a174f 100644<br>
&gt; &gt; --- a/include/multiboot2.h<br>
&gt; &gt; +++ b/include/multiboot2.h<br>
&gt; &gt; @@ -60,6 +60,8 @@<br>
&gt; &gt;=C2=A0 #define MULTIBOOT_TAG_TYPE_NETWORK=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A016<br>
&gt; &gt;=C2=A0 #define MULTIBOOT_TAG_TYPE_EFI_MMAP=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 17<br>
&gt; &gt;=C2=A0 #define MULTIBOOT_TAG_TYPE_EFI_BS=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 18<br>
&gt; &gt; +#define MULTIBOOT_TAG_TYPE_EFI32_IH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 19<br>
&gt; &gt; +#define MULTIBOOT_TAG_TYPE_EFI64_IH=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 20<br>
&gt; &gt;<br>
&gt; Is there a followup to define those in texi doc as well?<br>
<br>
No problem. Which one should I update?<br></blockquote><div>It&#39;s in the=
 branch &#39;multiboot2&#39; in git: <a href=3D"http://git.savannah.gnu.org=
/cgit/grub.git/tree/doc/multiboot.texi?h=3Dmultiboot2">http://git.savannah.=
gnu.org/cgit/grub.git/tree/doc/multiboot.texi?h=3Dmultiboot2</a>=C2=A0</div=
><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1=
px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a1147cd9c1da341052dc7bce9--

