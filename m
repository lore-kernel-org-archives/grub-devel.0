Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ae6pi-0005n1-QC
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2016 15:05:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58932)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae6pf-0005mh-IC
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:05:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae6pa-0002vi-GD
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:05:15 -0500
Received: from mail-wm0-x22f.google.com ([2a00:1450:400c:c09::22f]:38728)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ae6pa-0002vC-4t
	for grub-devel@gnu.org; Thu, 10 Mar 2016 15:05:10 -0500
Received: by mail-wm0-x22f.google.com with SMTP id l68so1984944wml.1
	for <grub-devel@gnu.org>; Thu, 10 Mar 2016 12:05:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to; 
	bh=rCAhCEkMxWSDh9Hu02viw343FQBsK3YUUhWbT91b4KA=;
	b=IvT8lCQmh1tv5kVaGnufg1v0KALCqxDpvRx8ZU8NFp326TH/gg/Aw/HZ/1bwjkDpCb
	OvndL+B6UCbTV1+djqMJjWXGxcI3O5Fk8jJ5eNKGFuGLbgXLbTaLcgdd+a+avdlIm0LP
	OZUDFUOtREih/AHGHlIQdz1idwBKxyrA21d5eECJE9H5V85p13N1T1Kcp35QfhS9FncK
	RYBa7i0aW4Z5k/qJKJB5L59nim8IqnyvpHQbhs/wg2xDbwIQIKJ/TUppzdTXvhhbP0aC
	G9gcPJ10K4RG/rWf3Ox58pidri9OerhqgjPydnBvaBTjHZioZwu8yfvpuyKz9U0QM7Vw
	SUoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to;
	bh=rCAhCEkMxWSDh9Hu02viw343FQBsK3YUUhWbT91b4KA=;
	b=LQ6Agkr+2p8BkFMGawYhlaIgioQ1RxxK7uERkmY/p3s9/ZL4YGKrA+PVFqlJBrJSZy
	SD7rUQn6QTatcI4vG7MLXZ7c23JsaZ2UBmCs7SiYuFx0jbinujpUHn7+bYlKrJPua8Mo
	Ho9A5PicAPcVknWb63x8rZHhE1LmOJidvNTCYzLVSwyQ75SZOS03V+Q/Mkhl/YUmjsK2
	Q/RmltgEos9MrSLXG3jup8S8VsLDnoH8OiOHLkj3k9I6KPyTIsmdzYXcaMTU59slzE58
	ZiZRPMMwzKE5VijS260CLutHOZ/V1dGPyAKMFAV/i954SkJPaxXkYsoVB7acikGvm5hy
	7EAw==
X-Gm-Message-State: AD7BkJKIDZ22CR/bgdftE8zZ1NhAfEzDpfdRqRfWBfY+qZIh0nUQ4O5forzqNLK0IS2McpBvG5Y1tXSNxdz1vQ==
MIME-Version: 1.0
X-Received: by 10.28.45.132 with SMTP id t126mr154550wmt.86.1457640309455;
	Thu, 10 Mar 2016 12:05:09 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Thu, 10 Mar 2016 12:05:09 -0800 (PST)
In-Reply-To: <20160301202838.GE2904@bivouac.eciton.net>
References: <1456854103-12095-1-git-send-email-leif.lindholm@linaro.org>
	<1456854103-12095-2-git-send-email-leif.lindholm@linaro.org>
	<56D5F6CD.7070403@gmail.com>
	<CAEaD8JMQt-ef+DwgXgRRGKUJT64FxaMV5jz_T41igksr+g0N7A@mail.gmail.com>
	<20160301202838.GE2904@bivouac.eciton.net>
Date: Thu, 10 Mar 2016 21:05:09 +0100
Message-ID: <CAEaD8JNmJUg6Mh4r6k59r4WOaJFnvw5sN6B8hZaC50E6d+GopQ@mail.gmail.com>
Subject: Re: [RFC 1/3] efi: add configuration table search function
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11422832db043c052db754e0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22f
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
X-List-Received-Date: Thu, 10 Mar 2016 20:05:17 -0000

--001a11422832db043c052db754e0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tuesday, March 1, 2016, Leif Lindholm <leif.lindholm@linaro.org> wrote:

> On Tue, Mar 01, 2016 at 08:13:50PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > Le mar. 1 mars 2016 21:09, Andrei Borzenkov <arvidjaar@gmail.com
> <javascript:;>> a =C3=A9crit :
> >
> > > 01.03.2016 20:41, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > > > Several places in the code iterates through the configuration table=
s
> > > > presented by the system table.
> > > > Add new function grub_efi_find_config_table to use for this instead=
.
> > > > ---
> > > >  grub-core/kern/efi/efi.c | 18 ++++++++++++++++++
> > > >  include/grub/efi/efi.h   |  3 +++
> > > >  2 files changed, 21 insertions(+)
> > > >
> > > > diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> > > > index caf9bcc..41686ee 100644
> > > > --- a/grub-core/kern/efi/efi.c
> > > > +++ b/grub-core/kern/efi/efi.c
> > > > @@ -911,3 +911,21 @@ grub_efi_compare_device_paths (const
> > > grub_efi_device_path_t *dp1,
> > > >
> > > >    return 0;
> > > >  }
> > > > +
> > > > +/* Return pointer to vendor table identified by guid. */
> > > > +void *
> > > > +grub_efi_find_config_table (const grub_efi_guid_t *guid)
> > > > +{
> > > > +  grub_efi_uintn_t i;
> > > > +
> > > > +  for (i =3D 0; i < grub_efi_system_table->num_table_entries; i++)
> > > > +    {
> > > > +      grub_efi_configuration_table_t *table =3D
> > > > +     &grub_efi_system_table->configuration_table[i];
> > > > +
> > > > +      if (! grub_memcmp (&table->vendor_guid, guid,
> > > > +                      sizeof (grub_efi_packed_guid_t)))
> > >
> > > Either both types are exactly the same and one should be dropped or
> this
> > > cannot be right. In view of recent discussion about structure member
> > > alignments I am not sure why grub_efi_packed_guid_t is needed and the
> > > code already was inconsistent in usage.
> > >
> > Types differ only in alignment, not in internal structure. We can
> guarantee
> > alignment of structure that we allocated but not of some EFI pointer
>
> Of course you can.
> The UEFI specification explicitly states
> "Unless otherwise specified, aligned on a 64-bit boundary."
> which is double the natural alignment of the largest member
> defined in this struct.
>
> Lies, damn lies and firmware specifications. I'd avoid relying on firmwar=
e
not having subtle bugs with this.

> /
>     Leif
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


--=20
Regards
Vladimir 'phcoder' Serbinenko

--001a11422832db043c052db754e0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Tuesday, March 1, 2016, Leif Lindholm &lt;<a href=3D"mailto:leif=
.lindholm@linaro.org">leif.lindholm@linaro.org</a>&gt; wrote:<br><blockquot=
e class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc sol=
id;padding-left:1ex">On Tue, Mar 01, 2016 at 08:13:50PM +0000, Vladimir &#3=
9;phcoder&#39; Serbinenko wrote:<br>
&gt; Le mar. 1 mars 2016 21:09, Andrei Borzenkov &lt;<a href=3D"javascript:=
;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;arvidjaar@gmail.com&#39;)">arv=
idjaar@gmail.com</a>&gt; a =C3=A9crit :<br>
&gt;<br>
&gt; &gt; 01.03.2016 20:41, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<b=
r>
&gt; &gt; &gt; Several places in the code iterates through the configuratio=
n tables<br>
&gt; &gt; &gt; presented by the system table.<br>
&gt; &gt; &gt; Add new function grub_efi_find_config_table to use for this =
instead.<br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt;=C2=A0 grub-core/kern/efi/efi.c | 18 ++++++++++++++++++<br>
&gt; &gt; &gt;=C2=A0 include/grub/efi/efi.h=C2=A0 =C2=A0|=C2=A0 3 +++<br>
&gt; &gt; &gt;=C2=A0 2 files changed, 21 insertions(+)<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/e=
fi.c<br>
&gt; &gt; &gt; index caf9bcc..41686ee 100644<br>
&gt; &gt; &gt; --- a/grub-core/kern/efi/efi.c<br>
&gt; &gt; &gt; +++ b/grub-core/kern/efi/efi.c<br>
&gt; &gt; &gt; @@ -911,3 +911,21 @@ grub_efi_compare_device_paths (const<br=
>
&gt; &gt; grub_efi_device_path_t *dp1,<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 return 0;<br>
&gt; &gt; &gt;=C2=A0 }<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +/* Return pointer to vendor table identified by guid. */<br=
>
&gt; &gt; &gt; +void *<br>
&gt; &gt; &gt; +grub_efi_find_config_table (const grub_efi_guid_t *guid)<br=
>
&gt; &gt; &gt; +{<br>
&gt; &gt; &gt; +=C2=A0 grub_efi_uintn_t i;<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +=C2=A0 for (i =3D 0; i &lt; grub_efi_system_table-&gt;num_t=
able_entries; i++)<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 {<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 grub_efi_configuration_table_t *table =
=3D<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0&amp;grub_efi_system_table-&gt;configur=
ation_table[i];<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 if (! grub_memcmp (&amp;table-&gt;vend=
or_guid, guid,<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 sizeof (grub_efi_packed_guid_t)))<br>
&gt; &gt;<br>
&gt; &gt; Either both types are exactly the same and one should be dropped =
or this<br>
&gt; &gt; cannot be right. In view of recent discussion about structure mem=
ber<br>
&gt; &gt; alignments I am not sure why grub_efi_packed_guid_t is needed and=
 the<br>
&gt; &gt; code already was inconsistent in usage.<br>
&gt; &gt;<br>
&gt; Types differ only in alignment, not in internal structure. We can guar=
antee<br>
&gt; alignment of structure that we allocated but not of some EFI pointer<b=
r>
<br>
Of course you can.<br>
The UEFI specification explicitly states<br>
&quot;Unless otherwise specified, aligned on a 64-bit boundary.&quot;<br>
which is double the natural alignment of the largest member<br>
defined in this struct.<br>
<br></blockquote><div>Lies, damn lies and firmware specifications. I&#39;d =
avoid relying on firmware not having subtle bugs with this. =C2=A0</div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">
/<br>
=C2=A0 =C2=A0 Leif<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a11422832db043c052db754e0--

