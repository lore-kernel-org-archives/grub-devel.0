Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zvrs9-0004Ww-Sw
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2015 14:12:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zvrs7-0004Wl-9F
	for grub-devel@gnu.org; Mon, 09 Nov 2015 14:12:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zvrs5-0006dI-OB
	for grub-devel@gnu.org; Mon, 09 Nov 2015 14:12:55 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:38001)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zvrs5-0006dD-Ef
	for grub-devel@gnu.org; Mon, 09 Nov 2015 14:12:53 -0500
Received: by wmec201 with SMTP id c201so84170206wme.1
	for <grub-devel@gnu.org>; Mon, 09 Nov 2015 11:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=EKuWclZAcwUXOjqR3pv0WNp8pJzFJkW7rMIgTZf9eLY=;
	b=eM7sBIX/5J5koK8D/pbgaFYry2uakrCW/TGLQPCyIBvTjuXV3KwPOL4HnsCI5hOENO
	myjv9sX7/GykTPYi/TYnWCDGjwZDRDs6h9OvqrXgJhXgT06PzEFwbljubApCUiGpRvYz
	8tLffClx7/asuhXAMw5LKXAVa05pbgnav9GBZcGV19y+YeeieWBuSRBwOlrS4KuF9SNE
	UArmTOsgoReGAsgj9+Ohi/x0gvyLJvBmWQ/pEsRL+WvVAFG2ZNLyEJdqQP3Ym6YIok2V
	PhAF1+k6enIi2JVcEhyvB/T0fcyyVFrtyvXBbE8sqOxAmUf/7LrGz2uh8DqnmhlROrgh
	m5gg==
MIME-Version: 1.0
X-Received: by 10.194.116.100 with SMTP id jv4mr30591613wjb.67.1447096372743; 
	Mon, 09 Nov 2015 11:12:52 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 11:12:52 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Mon, 9 Nov 2015 11:12:52 -0800 (PST)
In-Reply-To: <CAEaD8JOPxLVECcUqjj2-x5AeXjbQ9Cd7bOaoe8UPU2t7wdoxpA@mail.gmail.com>
References: <1437402954-7375-1-git-send-email-daniel.kiper@oracle.com>
	<1437402954-7375-5-git-send-email-daniel.kiper@oracle.com>
	<20150811183836.GC1292@l.oracle.com>
	<CAEaD8JOPxLVECcUqjj2-x5AeXjbQ9Cd7bOaoe8UPU2t7wdoxpA@mail.gmail.com>
Date: Mon, 9 Nov 2015 20:12:52 +0100
Message-ID: <CAEaD8JORqVF6PxP3AcOMvX-koLuO6aH553Lhbjk9dXDxHsyNLQ@mail.gmail.com>
Subject: Fwd: Re: [PATCH v2 4/6] multiboot2: Add tags used to pass ImageHandle
	to loaded image
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1130d26a40d81b0524206178
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Mon, 09 Nov 2015 19:12:57 -0000

--001a1130d26a40d81b0524206178
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

---------- Message transf=C3=A9r=C3=A9 ----------
De : "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date : 9 nov. 2015 8:12 PM
Objet : Re: [PATCH v2 4/6] multiboot2: Add tags used to pass ImageHandle to
loaded image
=C3=80 : "Konrad Rzeszutek Wilk" <konrad.wilk@oracle.com>
Cc :


Le 11 ao=C3=BBt 2015 8:38 PM, "Konrad Rzeszutek Wilk" <konrad.wilk@oracle.c=
om> a
=C3=A9crit :
>
> On Mon, Jul 20, 2015 at 04:35:52PM +0200, Daniel Kiper wrote:
> > Add tags used to pass ImageHandle to loaded image. It is used
>
> s/loaded image/loaded image if requested./
> > by at least ExitBootServices() function.
> >
> > Signed-off-by: Daniel Kiper <daniel.kiper@oracle.com>
> > ---
> >  grub-core/loader/multiboot_mbi2.c |   46
+++++++++++++++++++++++++++++--------
> >  include/multiboot2.h              |   16 +++++++++++++
> >  2 files changed, 53 insertions(+), 9 deletions(-)
> >
> > diff --git a/grub-core/loader/multiboot_mbi2.c
b/grub-core/loader/multiboot_mbi2.c
> > index 8d66e3f..dc9c709 100644
> > --- a/grub-core/loader/multiboot_mbi2.c
> > +++ b/grub-core/loader/multiboot_mbi2.c
> > @@ -172,6 +172,8 @@ grub_multiboot_load (grub_file_t file, const char
*filename)
> >             case MULTIBOOT_TAG_TYPE_NETWORK:
> >             case MULTIBOOT_TAG_TYPE_EFI_MMAP:
> >             case MULTIBOOT_TAG_TYPE_EFI_BS:
> > +           case MULTIBOOT_TAG_TYPE_EFI32_IH:
> > +           case MULTIBOOT_TAG_TYPE_EFI64_IH:
> >               break;
> >
> >             default:
> > @@ -407,16 +409,18 @@ grub_multiboot_get_mbi_size (void)
> >                + grub_get_multiboot_mmap_count ()
> >                * sizeof (struct multiboot_mmap_entry)),
MULTIBOOT_TAG_ALIGN)
> >      + ALIGN_UP (sizeof (struct multiboot_tag_framebuffer),
MULTIBOOT_TAG_ALIGN)
> > +#ifdef GRUB_MACHINE_EFI
> >      + ALIGN_UP (sizeof (struct multiboot_tag_efi32),
MULTIBOOT_TAG_ALIGN)
> >      + ALIGN_UP (sizeof (struct multiboot_tag_efi64),
MULTIBOOT_TAG_ALIGN)
> > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih),
MULTIBOOT_TAG_ALIGN)
>
> Shouldn't they be wrapped with #ifdef __x86_64__ (for efi64_ih) and
#ifdef __i386__
> for the other?
>
No need. It's just few bytes but not adding ifdef makes it more readable
> Or two functions (in the header?) wrapped with proper #ifdef machinery?
>
> > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih),
MULTIBOOT_TAG_ALIGN)
> > +    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> > +             + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> > +#endif
> >      + ALIGN_UP (sizeof (struct multiboot_tag_old_acpi)
> >               + sizeof (struct grub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN=
)
> >      + acpiv2_size ()
> >      + net_size ()
> > -#ifdef GRUB_MACHINE_EFI
> > -    + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)
> > -             + efi_mmap_size, MULTIBOOT_TAG_ALIGN)
> > -#endif
> >      + sizeof (struct multiboot_tag_vbe) + MULTIBOOT_TAG_ALIGN - 1
> >      + sizeof (struct multiboot_tag_apm) + MULTIBOOT_TAG_ALIGN - 1;
> >  }
> > @@ -906,11 +910,35 @@ grub_multiboot_make_mbi (grub_uint32_t *target)
> >
> >    if (keep_bs)
> >      {
> > -      struct multiboot_tag *tag =3D (struct multiboot_tag *) ptrorig;
> > -      tag->type =3D MULTIBOOT_TAG_TYPE_EFI_BS;
> > -      tag->size =3D sizeof (struct multiboot_tag);
> > -      ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > -     / sizeof (grub_properly_aligned_t);
> > +      {
> > +     struct multiboot_tag *tag =3D (struct multiboot_tag *) ptrorig;
> > +     tag->type =3D MULTIBOOT_TAG_TYPE_EFI_BS;
> > +     tag->size =3D sizeof (struct multiboot_tag);
> > +     ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > +       / sizeof (grub_properly_aligned_t);
> > +      }
> > +
> > +#ifdef __x86_64__
> > +      {
> > +     struct multiboot_tag_efi64_ih *tag =3D (struct
multiboot_tag_efi64_ih *) ptrorig;
> > +     tag->type =3D MULTIBOOT_TAG_TYPE_EFI64_IH;
> > +     tag->size =3D sizeof (*tag);
>
> The other places where sizeof is used ends up using the full structure so
it :
>
> sizeof (struct multiboot_tag_efi64_ih)
>
sizeof (*tag) is fine and is actually better
> > +     tag->pointer =3D (grub_addr_t) grub_efi_image_handle;
> > +     ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > +       / sizeof (grub_properly_aligned_t);
> > +      }
> > +#endif
> > +
> > +#ifdef __i386__
> > +      {
> > +     struct multiboot_tag_efi32_ih *tag =3D (struct
multiboot_tag_efi32_ih *) ptrorig;
> > +     tag->type =3D MULTIBOOT_TAG_TYPE_EFI32_IH;
> > +     tag->size =3D sizeof (*tag);
>
> Ditto.
> > +     tag->pointer =3D (grub_addr_t) grub_efi_image_handle;
> > +     ptrorig +=3D ALIGN_UP (tag->size, MULTIBOOT_TAG_ALIGN)
> > +       / sizeof (grub_properly_aligned_t);
> > +      }
> > +#endif
> >      }
> >  #endif
> >
> > diff --git a/include/multiboot2.h b/include/multiboot2.h
> > index b3977e3..9f97ddc 100644
> > --- a/include/multiboot2.h
> > +++ b/include/multiboot2.h
> > @@ -60,6 +60,8 @@
> >  #define MULTIBOOT_TAG_TYPE_NETWORK           16
> >  #define MULTIBOOT_TAG_TYPE_EFI_MMAP          17
> >  #define MULTIBOOT_TAG_TYPE_EFI_BS            18
> > +#define MULTIBOOT_TAG_TYPE_EFI32_IH          19
> > +#define MULTIBOOT_TAG_TYPE_EFI64_IH          20
> >
> >  #define MULTIBOOT_HEADER_TAG_END  0
> >  #define MULTIBOOT_HEADER_TAG_INFORMATION_REQUEST  1
> > @@ -379,6 +381,20 @@ struct multiboot_tag_efi_mmap
> >    multiboot_uint8_t efi_mmap[0];
> >  };
> >
> > +struct multiboot_tag_efi32_ih
> > +{
> > +  multiboot_uint32_t type;
> > +  multiboot_uint32_t size;
> > +  multiboot_uint32_t pointer;
> > +};
> > +
> > +struct multiboot_tag_efi64_ih
> > +{
> > +  multiboot_uint32_t type;
> > +  multiboot_uint32_t size;
> > +  multiboot_uint64_t pointer;
> > +};
> > +
> >  #endif /* ! ASM_FILE */
> >
> >  #endif /* ! MULTIBOOT_HEADER */
> > --
> > 1.7.10.4
> >

--001a1130d26a40d81b0524206178
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">---------- Message transf=C3=A9r=C3=A9 ---------=
-<br>De=C2=A0: &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a hre=
f=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;<br>Date=C2=A0: 9 n=
ov. 2015 8:12 PM<br>Objet=C2=A0: Re: [PATCH v2 4/6] multiboot2: Add tags us=
ed to pass ImageHandle to loaded image<br>=C3=80=C2=A0: &quot;Konrad Rzeszu=
tek Wilk&quot; &lt;<a href=3D"mailto:konrad.wilk@oracle.com">konrad.wilk@or=
acle.com</a>&gt;<br>Cc=C2=A0: <br><br type=3D"attribution"><p dir=3D"ltr"><=
br>
Le=C2=A011 ao=C3=BBt 2015 8:38 PM, &quot;Konrad Rzeszutek Wilk&quot; &lt;<a=
 href=3D"mailto:konrad.wilk@oracle.com" target=3D"_blank">konrad.wilk@oracl=
e.com</a>&gt; a =C3=A9crit=C2=A0:<br>
&gt;<br>
&gt; On Mon, Jul 20, 2015 at 04:35:52PM +0200, Daniel Kiper wrote:<br>
&gt; &gt; Add tags used to pass ImageHandle to loaded image. It is used<br>
&gt;<br>
&gt; s/loaded image/loaded image if requested./<br>
&gt; &gt; by at least ExitBootServices() function.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@or=
acle.com" target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/loader/multiboot_mbi2.c |=C2=A0 =C2=A046 ++++++++=
+++++++++++++++++++++--------<br>
&gt; &gt;=C2=A0 include/multiboot2.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 |=C2=A0 =C2=A016 +++++++++++++<br>
&gt; &gt;=C2=A0 2 files changed, 53 insertions(+), 9 deletions(-)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/loader/multiboot_mbi2.c b/grub-core/loader=
/multiboot_mbi2.c<br>
&gt; &gt; index 8d66e3f..dc9c709 100644<br>
&gt; &gt; --- a/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; +++ b/grub-core/loader/multiboot_mbi2.c<br>
&gt; &gt; @@ -172,6 +172,8 @@ grub_multiboot_load (grub_file_t file, const =
char *filename)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG=
_TYPE_NETWORK:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG=
_TYPE_EFI_MMAP:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG=
_TYPE_EFI_BS:<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE=
_EFI32_IH:<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case MULTIBOOT_TAG_TYPE=
_EFI64_IH:<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0default:<br>
&gt; &gt; @@ -407,16 +409,18 @@ grub_multiboot_get_mbi_size (void)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + grub_get=
_multiboot_mmap_count ()<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * sizeof (=
struct multiboot_mmap_entry)), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_fram=
ebuffer), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +#ifdef GRUB_MACHINE_EFI<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi3=
2), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi6=
4), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi32_ih)=
, MULTIBOOT_TAG_ALIGN)<br>
&gt;<br>
&gt; Shouldn&#39;t they be wrapped with #ifdef __x86_64__ (for efi64_ih) an=
d #ifdef __i386__<br>
&gt; for the other?<br>
&gt;<br>
No need. It&#39;s just few bytes but not adding ifdef makes it more readabl=
e<br>
&gt; Or two functions (in the header?) wrapped with proper #ifdef machinery=
?<br>
&gt;<br>
&gt; &gt; +=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi64_ih)=
, MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)=
<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ efi_mmap_size,=
 MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; +#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_old_=
acpi)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ sizeof (s=
truct grub_acpi_rsdp_v10), MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + acpiv2_size ()<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + net_size ()<br>
&gt; &gt; -#ifdef GRUB_MACHINE_EFI<br>
&gt; &gt; -=C2=A0 =C2=A0 + ALIGN_UP (sizeof (struct multiboot_tag_efi_mmap)=
<br>
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ efi_mmap_size,=
 MULTIBOOT_TAG_ALIGN)<br>
&gt; &gt; -#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + sizeof (struct multiboot_tag_vbe) + MULTIBO=
OT_TAG_ALIGN - 1<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 + sizeof (struct multiboot_tag_apm) + MULTIBO=
OT_TAG_ALIGN - 1;<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt; @@ -906,11 +910,35 @@ grub_multiboot_make_mbi (grub_uint32_t *tar=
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
&gt; &gt; -=C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0struct multiboot_tag *tag =3D (struct multib=
oot_tag *) ptrorig;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI_BS;<=
br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (struct multiboot_ta=
g);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBO=
OT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +<br>
&gt; &gt; +#ifdef __x86_64__<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0struct multiboot_tag_efi64_ih *tag =3D (stru=
ct multiboot_tag_efi64_ih *) ptrorig;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI64_IH=
;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (*tag);<br>
&gt;<br>
&gt; The other places where sizeof is used ends up using the full structure=
 so it :<br>
&gt;<br>
&gt; sizeof (struct multiboot_tag_efi64_ih)<br>
&gt;<br>
sizeof (*tag) is fine and is actually better<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;pointer =3D (grub_addr_t) grub_efi_i=
mage_handle;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBO=
OT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +#endif<br>
&gt; &gt; +<br>
&gt; &gt; +#ifdef __i386__<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0struct multiboot_tag_efi32_ih *tag =3D (stru=
ct multiboot_tag_efi32_ih *) ptrorig;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;type =3D MULTIBOOT_TAG_TYPE_EFI32_IH=
;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;size =3D sizeof (*tag);<br>
&gt;<br>
&gt; Ditto.<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0tag-&gt;pointer =3D (grub_addr_t) grub_efi_i=
mage_handle;<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0ptrorig +=3D ALIGN_UP (tag-&gt;size, MULTIBO=
OT_TAG_ALIGN)<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0/ sizeof (grub_properly_aligned_t);<b=
r>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt; +#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; &gt;=C2=A0 #endif<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/include/multiboot2.h b/include/multiboot2.h<br>
&gt; &gt; index b3977e3..9f97ddc 100644<br>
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
&gt; &gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_END=C2=A0 0<br>
&gt; &gt;=C2=A0 #define MULTIBOOT_HEADER_TAG_INFORMATION_REQUEST=C2=A0 1<br=
>
&gt; &gt; @@ -379,6 +381,20 @@ struct multiboot_tag_efi_mmap<br>
&gt; &gt;=C2=A0 =C2=A0 multiboot_uint8_t efi_mmap[0];<br>
&gt; &gt;=C2=A0 };<br>
&gt; &gt;<br>
&gt; &gt; +struct multiboot_tag_efi32_ih<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 multiboot_uint32_t type;<br>
&gt; &gt; +=C2=A0 multiboot_uint32_t size;<br>
&gt; &gt; +=C2=A0 multiboot_uint32_t pointer;<br>
&gt; &gt; +};<br>
&gt; &gt; +<br>
&gt; &gt; +struct multiboot_tag_efi64_ih<br>
&gt; &gt; +{<br>
&gt; &gt; +=C2=A0 multiboot_uint32_t type;<br>
&gt; &gt; +=C2=A0 multiboot_uint32_t size;<br>
&gt; &gt; +=C2=A0 multiboot_uint64_t pointer;<br>
&gt; &gt; +};<br>
&gt; &gt; +<br>
&gt; &gt;=C2=A0 #endif /* ! ASM_FILE */<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 #endif /* ! MULTIBOOT_HEADER */<br>
&gt; &gt; --<br>
&gt; &gt; 1.7.10.4<br>
&gt; &gt;<br>
</p>
</div>

--001a1130d26a40d81b0524206178--

