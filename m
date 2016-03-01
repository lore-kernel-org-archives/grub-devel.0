Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaqgL-00073d-DK
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45568)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaqgI-00072L-0b
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:07 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaqgD-00048B-KN
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:05 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:35466)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aaqgD-00047z-9g
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:14:01 -0500
Received: by mail-wm0-x233.google.com with SMTP id l68so54719149wml.0
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 12:14:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=QcOf4sBlKUT83fBZ8ykHkXFkT2S9PeSrUbIkDtuA1Oo=;
	b=RPuZYkYbMqoosEw8cOc8JMk6D/Ke9eJZpa7JEWzEjP97ox9d0HwlJWeDE2KKVifQci
	iR9t2Y2T/lmSlBZXnagfxYpNxU5WeG1onNF5y6eTGufNv5FEMp08Y0ISPwcDO1Zop58b
	MtNREpdNSXo0aRU0T5QAMCggAi4QPwe6XEOspgWRQO2vr6CXtu2f9/z9buIItuhw93eA
	uRh9mzXl81y6HzaQPZ7853I2VWtuPHt8nFxG9VGBc3CJrQ9JcHJ1qs7J9uQ5p5g4Gc0r
	6DXObud2zHtEkJPn4jzY3rK8oebMbz7XgiWmgRqLwkrG02ghK4Ly0zem55KiPWoxhu9W
	utXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=QcOf4sBlKUT83fBZ8ykHkXFkT2S9PeSrUbIkDtuA1Oo=;
	b=gyaiMeHlYISUJm5U3c/cjmOATMqx+IyqUh/jZGIkuCtbtC9655I02HGBYQVuKhHukA
	uO7Ti5GIc0dvRxyNTThpWrPXSM8rJNcR6nyHIO0z5sVdMiGtJlH9gWE88a5vshVx1n04
	G/PYFPK2WtoXvvCIapSadgi0euMpBUDAMa+wgeKeOJDm2Xb97TMSVYMCJ2xq1328Z5qO
	UYGQHL3LExXrXA2R1gi1pkE33gcjQDEO7AdpbsSM2grADcSvQrL7dlbpmfMJRNxbVG+Y
	h0dskWldWo3+3SCtoqgEfq2EIZ1pXQmxBTA2/usCW/cPrxuROMDC3p2j8xkFqy8//sow
	UvOQ==
X-Gm-Message-State: AD7BkJLAZU4Jq97xWqHXc5QORSNC5xAsmxRIQAuQ8E6F8cquU8+JwDI+02c6TJ2BzPCAxgSy6g2fMZRUnI2nAQ==
X-Received: by 10.28.93.79 with SMTP id r76mr911775wmb.32.1456863240459; Tue,
	01 Mar 2016 12:14:00 -0800 (PST)
MIME-Version: 1.0
References: <1456854103-12095-1-git-send-email-leif.lindholm@linaro.org>
	<1456854103-12095-2-git-send-email-leif.lindholm@linaro.org>
	<56D5F6CD.7070403@gmail.com>
In-Reply-To: <56D5F6CD.7070403@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 01 Mar 2016 20:13:50 +0000
Message-ID: <CAEaD8JMQt-ef+DwgXgRRGKUJT64FxaMV5jz_T41igksr+g0N7A@mail.gmail.com>
Subject: Re: [RFC 1/3] efi: add configuration table search function
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1145b40cef1a69052d026720
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Tue, 01 Mar 2016 20:14:07 -0000

--001a1145b40cef1a69052d026720
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le mar. 1 mars 2016 21:09, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9c=
rit :

> 01.03.2016 20:41, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Several places in the code iterates through the configuration tables
> > presented by the system table.
> > Add new function grub_efi_find_config_table to use for this instead.
> > ---
> >  grub-core/kern/efi/efi.c | 18 ++++++++++++++++++
> >  include/grub/efi/efi.h   |  3 +++
> >  2 files changed, 21 insertions(+)
> >
> > diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> > index caf9bcc..41686ee 100644
> > --- a/grub-core/kern/efi/efi.c
> > +++ b/grub-core/kern/efi/efi.c
> > @@ -911,3 +911,21 @@ grub_efi_compare_device_paths (const
> grub_efi_device_path_t *dp1,
> >
> >    return 0;
> >  }
> > +
> > +/* Return pointer to vendor table identified by guid. */
> > +void *
> > +grub_efi_find_config_table (const grub_efi_guid_t *guid)
> > +{
> > +  grub_efi_uintn_t i;
> > +
> > +  for (i =3D 0; i < grub_efi_system_table->num_table_entries; i++)
> > +    {
> > +      grub_efi_configuration_table_t *table =3D
> > +     &grub_efi_system_table->configuration_table[i];
> > +
> > +      if (! grub_memcmp (&table->vendor_guid, guid,
> > +                      sizeof (grub_efi_packed_guid_t)))
>
> Either both types are exactly the same and one should be dropped or this
> cannot be right. In view of recent discussion about structure member
> alignments I am not sure why grub_efi_packed_guid_t is needed and the
> code already was inconsistent in usage.
>
Types differ only in alignment, not in internal structure. We can guarantee
alignment of structure that we allocated but not of some EFI pointer

>
>
>
> > +     return (void *) table->vendor_table;
> > +    }
> > +  return NULL;
> > +}
> > diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> > index 0e6fd86..65c7f95 100644
> > --- a/include/grub/efi/efi.h
> > +++ b/include/grub/efi/efi.h
> > @@ -77,6 +77,9 @@ int
> >  EXPORT_FUNC (grub_efi_compare_device_paths) (const
> grub_efi_device_path_t *dp1,
> >                                            const grub_efi_device_path_t
> *dp2);
> >
> > +void *
> > +EXPORT_FUNC (grub_efi_find_config_table) (const grub_efi_guid_t *guid)=
;
> > +
> >  extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_t hnd,
> >                                               char **device,
> >                                               char **path);
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1145b40cef1a69052d026720
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mar. 1 mars 2016 21:=
09, Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex=
">01.03.2016 20:41, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; Several places in the code iterates through the configuration tables<b=
r>
&gt; presented by the system table.<br>
&gt; Add new function grub_efi_find_config_table to use for this instead.<b=
r>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/efi/efi.c | 18 ++++++++++++++++++<br>
&gt;=C2=A0 include/grub/efi/efi.h=C2=A0 =C2=A0|=C2=A0 3 +++<br>
&gt;=C2=A0 2 files changed, 21 insertions(+)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c<br>
&gt; index caf9bcc..41686ee 100644<br>
&gt; --- a/grub-core/kern/efi/efi.c<br>
&gt; +++ b/grub-core/kern/efi/efi.c<br>
&gt; @@ -911,3 +911,21 @@ grub_efi_compare_device_paths (const grub_efi_dev=
ice_path_t *dp1,<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 return 0;<br>
&gt;=C2=A0 }<br>
&gt; +<br>
&gt; +/* Return pointer to vendor table identified by guid. */<br>
&gt; +void *<br>
&gt; +grub_efi_find_config_table (const grub_efi_guid_t *guid)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_efi_uintn_t i;<br>
&gt; +<br>
&gt; +=C2=A0 for (i =3D 0; i &lt; grub_efi_system_table-&gt;num_table_entri=
es; i++)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_efi_configuration_table_t *table =3D<br>
&gt; +=C2=A0 =C2=A0 =C2=A0&amp;grub_efi_system_table-&gt;configuration_tabl=
e[i];<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (! grub_memcmp (&amp;table-&gt;vendor_guid, g=
uid,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 sizeof (grub_efi_packed_guid_t)))<br>
<br>
Either both types are exactly the same and one should be dropped or this<br=
>
cannot be right. In view of recent discussion about structure member<br>
alignments I am not sure why grub_efi_packed_guid_t is needed and the<br>
code already was inconsistent in usage.<br></blockquote></div><div>Types di=
ffer only in alignment, not in internal structure. We can guarantee alignme=
nt of structure that we allocated but not of some EFI pointer</div><div cla=
ss=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex"><br><br><br>
&gt; +=C2=A0 =C2=A0 =C2=A0return (void *) table-&gt;vendor_table;<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +=C2=A0 return NULL;<br>
&gt; +}<br>
&gt; diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h<br>
&gt; index 0e6fd86..65c7f95 100644<br>
&gt; --- a/include/grub/efi/efi.h<br>
&gt; +++ b/include/grub/efi/efi.h<br>
&gt; @@ -77,6 +77,9 @@ int<br>
&gt;=C2=A0 EXPORT_FUNC (grub_efi_compare_device_paths) (const grub_efi_devi=
ce_path_t *dp1,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 const grub_efi_device_path_t *dp2);<br>
&gt;<br>
&gt; +void *<br>
&gt; +EXPORT_FUNC (grub_efi_find_config_table) (const grub_efi_guid_t *guid=
);<br>
&gt; +<br>
&gt;=C2=A0 extern void (*EXPORT_VAR(grub_efi_net_config)) (grub_efi_handle_=
t hnd,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0char **device,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0char **path);<br>
&gt;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a1145b40cef1a69052d026720--

