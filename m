Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXPtf-0007pq-8R
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2023 12:05:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pXPtd-0007pc-N8
 for grub-devel@gnu.org; Wed, 01 Mar 2023 12:05:41 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pXPtY-0001Md-UM
 for grub-devel@gnu.org; Wed, 01 Mar 2023 12:05:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1677690334;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=LsaWFIPgE5eA8nQruaoF17DiFd3h+WYFu8J4dYWxRDc=;
 b=Ym0gsN2kyxkorQ1Pc8rRUYx6042rOJ8NfF+zELNZ9n7lt2nvq2ydrdQE0nl/v9COk5Ypg9
 Xi1ERAe1l7gkLBxXFOgOBibJujA9c5AQ6NJmE1nHetmXvKqXTXmNOPMp9/fCpcMFlCVYKh
 2o1fSLkEqQsh+PAu8lPl0AxAXF68cZA=
Received: from mail-lf1-f69.google.com (mail-lf1-f69.google.com
 [209.85.167.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-307-cTdzl5pFO1-Twmyh3aoD6w-1; Wed, 01 Mar 2023 12:05:32 -0500
X-MC-Unique: cTdzl5pFO1-Twmyh3aoD6w-1
Received: by mail-lf1-f69.google.com with SMTP id
 i16-20020ac25b50000000b004b565e69540so4031871lfp.12
 for <grub-devel@gnu.org>; Wed, 01 Mar 2023 09:05:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=LsaWFIPgE5eA8nQruaoF17DiFd3h+WYFu8J4dYWxRDc=;
 b=4EUU935ytpEV41SOdpCvlVLU5MP3KDjUyXz7/s5XwxA8bzCI4M5B17kr8qkr1Yb/qU
 fbLWDLNM3Cw/An+nU0Lrsn6UX3j674qx2tIhxQUffoyT2tiN7tyJ17nDLJfsoYZQpSSS
 7SBs7mN8ZwFgMX3rQecI4t+VG4srbNqQgs0WfYFy5TIxdhar+d0ZzIgAj9F7cKCYaqPn
 Bro2Uhg+fxgDXgtjmJay+J9B3tYWNHc00PD56tGSMOe4I5RDVzTwSOVgusYwoS9T+Fa4
 w9HioSnP8w6hRZWc2gXkAa/Ko/SmLzT00Ga3Pjp9KN1iqDvEEnRjObaLjZ8dxKu9IcVN
 a3Kg==
X-Gm-Message-State: AO0yUKW7HKvHjk98HqUD4b9GfGPMIG0IhanFCY2wQiuHiu0PyNIVGQW1
 8FyRrFqUmoKuFwN1hbUzHX+YFmvvO5WgQw+WMhk2mjT0r7M0U88Q2R0vydzStfsZXh9aQ676S6y
 yy0VgcTYKpW1I4JAQjZHaAgGlRi+qkpxjFkw=
X-Received: by 2002:a19:750c:0:b0:4dd:a058:f088 with SMTP id
 y12-20020a19750c000000b004dda058f088mr2050157lfe.8.1677690329687; 
 Wed, 01 Mar 2023 09:05:29 -0800 (PST)
X-Google-Smtp-Source: AK7set9TTmfmuYdH0YhvL1NIjFcPJhhXauJ/s60LMKn0o2NPjmsdPWrix/aJ6PRqHUl3++rcEV3k55NG8X3h6NvH6as=
X-Received: by 2002:a19:750c:0:b0:4dd:a058:f088 with SMTP id
 y12-20020a19750c000000b004dda058f088mr2050138lfe.8.1677690329085; Wed, 01 Mar
 2023 09:05:29 -0800 (PST)
MIME-Version: 1.0
References: <20230116114053.3244249-1-osteffen@redhat.com>
 <20230116114053.3244249-3-osteffen@redhat.com>
 <20230215182703.rkvrkpkuommzzunz@tomti.i.net-space.pl>
 <CA+bRGFrZfDKHQRTnsuksbn527NeVVRHXxuS=NaRVa5d1+eEXGw@mail.gmail.com>
 <20230221153830.bjyotq72qdkw5g72@tomti.i.net-space.pl>
 <CA+bRGFo-UNgZ3nEDHXTMK+JmoxmxNRg2hfXKex+JZg8qF36cvA@mail.gmail.com>
In-Reply-To: <CA+bRGFo-UNgZ3nEDHXTMK+JmoxmxNRg2hfXKex+JZg8qF36cvA@mail.gmail.com>
From: Oliver Steffen <osteffen@redhat.com>
Date: Wed, 1 Mar 2023 18:05:17 +0100
Message-ID: <CA+bRGFrmd7rma0AGUJ5iGUmwscZMWff6XKdYUFbORN6fPnLU6g@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] Add a module for the Boot Loader Interface
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: kraxel@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/alternative; boundary="0000000000001bcd0405f5d9b832"
Received-SPF: pass client-ip=170.10.129.124; envelope-from=osteffen@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 01 Mar 2023 17:05:42 -0000

--0000000000001bcd0405f5d9b832
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Feb 28, 2023 at 11:31=E2=80=AFAM Oliver Steffen <osteffen@redhat.co=
m> wrote:

> On Tue, Feb 21, 2023 at 4:39=E2=80=AFPM Daniel Kiper <dkiper@net-space.pl=
> wrote:
>
>> On Mon, Feb 20, 2023 at 08:15:35AM -0800, Oliver Steffen wrote:
>> > Thank you for the comments, Daniel.
>> >
>> > Quoting Daniel Kiper (2023-02-15 19:27:03)
>> > > On Mon, Jan 16, 2023 at 12:40:53PM +0100, Oliver Steffen wrote:
>> > > > Add a new module named boot_loader_interface, which provides a
>> command
>> > >
>> > > I would prefer something shorter than boot_loader_interface. bli?
>> >
>> > Then bli it is.
>>
>> Cool! Thanks!
>>
>> > > > with the same name. It implements a small but quite useful part of
>> the
>> > > > Boot Loader Interface [0].  This interface uses EFI variables for
>> > > > communication between the boot loader and the operating system.
>> > > >
>> > > > This module sets two EFI variables under the vendor GUID
>> > > > 4a67b082-0a4c-41cf-b6c7-440b29bb8c4f:
>> > > >
>> > > > - LoaderInfo: contains GRUB + <version number>.
>> > > >   This allows the running operating system to identify the boot
>> loader
>> > > >   used during boot.
>> > > >
>> > > > - LoaderDevicePartUUID: contains the partition UUID of the
>> > > >   EFI System Partition (ESP).  This is used by
>> > > >   systemd-gpt-auto-generator [1] to find the root partitions (and
>> others
>> > > >   too), via partition type IDs [2].
>> > > >
>> > > > This module is only available on EFI platforms.
>> > > >
>> > > > [0] https://systemd.io/BOOT_LOADER_INTERFACE/
>> > > > [1]
>> https://www.freedesktop.org/software/systemd/man/systemd-gpt-auto-genera=
tor.html
>> > > > [2]
>> https://uapi-group.org/specifications/specs/discoverable_partitions_spec=
ification/
>> > > >
>> > > > Signed-off-by: Oliver Steffen <osteffen@redhat.com>
>> > > > ---
>> > > >  grub-core/Makefile.core.def                |   6 +
>> > > >  grub-core/commands/boot_loader_interface.c | 217
>> +++++++++++++++++++++
>> > > >  2 files changed, 223 insertions(+)
>> > > >  create mode 100644 grub-core/commands/boot_loader_interface.c
>> > > >
>> > > > diff --git a/grub-core/Makefile.core.def
>> b/grub-core/Makefile.core.def
>> > > > index ba967aac8..23455fb71 100644
>> > > > --- a/grub-core/Makefile.core.def
>> > > > +++ b/grub-core/Makefile.core.def
>> > > > @@ -2547,3 +2547,9 @@ module =3D {
>> > > >    common =3D commands/i386/wrmsr.c;
>> > > >    enable =3D x86;
>> > > >  };
>> > > > +
>> > > > +module =3D {
>> > > > +  name =3D boot_loader_interface;
>> > >
>> > > s/boot_loader_interface/bli/?
>> > >
>> > > > +  efi =3D commands/boot_loader_interface.c;
>> > >
>> > > Ditto and below if needed...
>> > >
>> > > > +  enable =3D efi;
>> > > > +};
>> > > > diff --git a/grub-core/commands/boot_loader_interface.c
>> b/grub-core/commands/boot_loader_interface.c
>> > > > new file mode 100644
>> > > > index 000000000..ccd7fa3d9
>> > > > --- /dev/null
>> > > > +++ b/grub-core/commands/boot_loader_interface.c
>> > > > @@ -0,0 +1,217 @@
>> > > > +/*-*- Mode: C; c-basic-offset: 2; indent-tabs-mode: t -*-*/
>> > >
>> > > Could you move this to the end of the file? Good example you can fin=
d
>> in
>> > > the Xen project [1].
>> >
>> > I personally do not care about this, it was just part of the file I us=
ed
>> > as a template. Is this wanted, or can we just drop it?
>>
>> If you do not need it please drop it.
>>
>> [...]
>>
>> > > > +  guid =3D &entry.guid;
>> > > > +  *part_uuid =3D grub_xasprintf (
>> > > > +      "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
>> > > > +      grub_le_to_cpu32 (guid->data1), grub_le_to_cpu16
>> (guid->data2),
>> > > > +      grub_le_to_cpu16 (guid->data3), guid->data4[0],
>> guid->data4[1],
>> > > > +      guid->data4[2], guid->data4[3], guid->data4[4],
>> guid->data4[5],
>> > > > +      guid->data4[6], guid->data4[7]);
>> > >
>> > > I think this is generic thing and can be converted into a function.
>> > > Similar code is in the grub-core/commands/probe.c and
>> util/grub-probe.c.
>> > > It seems to me it is at least easy to make one function for the GRUB
>> > > core code. Please do that. Of course in separate patch.
>> >
>> > There are multiple representations of a GUID:
>> >  - grub_gpt_part_guid (gpt_partition.h)
>> >  - grub_efi_guid (efi/api.h)
>> >  - grub_efi_packed_guid (efi/api.h)
>> >
>> > I would add a function for the first kind to gpt_partition.h and
>> > partmap/gpt.c that prints into a string buffer (length checked).
>> >
>> > It would be nice to add a format specifier for GUIDs to the printf
>> > implementation,
>> > but that only makes much sense (I think) if the GUID repesentations
>> > could be unified into one first, in a central place.
>>
>> Could you do the unification and introduce format specifier for GUIDs?
>>
>
> Assume there is a common GUID struct.
> Then we have the following options (AFAIK):
> - add a format specifier for it, lets say '%g' or '%y'.
>   This causes problems with the -Wformat checks. We could
>   disable it, but that's a bad idea.
> - use an additional qualifier for %p, for example %p{GUID}.
>   This way gcc will not complain (%p takes void *). But it is
>   ugly if one wants to print a '{' after a GUID.
> - Do not use a custom format specifier at all; just provide a
>   "to-string" function. To print a guid one needs a temporary
>    buffer (less convenient, but still better than repeating the
>   raw printf statement for GUID everywhere, like it is now).
>

I think something like a suffix for %p is a good idea.  Like Linux kernel
does:
https://www.kernel.org/doc/Documentation/core-api/printk-formats.rst
This avoids the warnings about the format string.  I am proposing %pG for
GUIDs.

I am almost done implementing this, incl. the GUID unification, and also
with the
comments from v2.

- Oliver

--0000000000001bcd0405f5d9b832
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote"><div dir=3D"lt=
r" class=3D"gmail_attr">On Tue, Feb 28, 2023 at 11:31=E2=80=AFAM Oliver Ste=
ffen &lt;<a href=3D"mailto:osteffen@redhat.com">osteffen@redhat.com</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">O=
n Tue, Feb 21, 2023 at 4:39=E2=80=AFPM Daniel Kiper &lt;<a href=3D"mailto:d=
kiper@net-space.pl" target=3D"_blank">dkiper@net-space.pl</a>&gt; wrote:<br=
></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;=
border-left:1px solid rgb(204,204,204);padding-left:1ex">On Mon, Feb 20, 20=
23 at 08:15:35AM -0800, Oliver Steffen wrote:<br>
&gt; Thank you for the comments, Daniel.<br>
&gt;<br>
&gt; Quoting Daniel Kiper (2023-02-15 19:27:03)<br>
&gt; &gt; On Mon, Jan 16, 2023 at 12:40:53PM +0100, Oliver Steffen wrote:<b=
r>
&gt; &gt; &gt; Add a new module named boot_loader_interface, which provides=
 a command<br>
&gt; &gt;<br>
&gt; &gt; I would prefer something shorter than boot_loader_interface. bli?=
<br>
&gt;<br>
&gt; Then bli it is.<br>
<br>
Cool! Thanks!<br>
<br>
&gt; &gt; &gt; with the same name. It implements a small but quite useful p=
art of the<br>
&gt; &gt; &gt; Boot Loader Interface [0].=C2=A0 This interface uses EFI var=
iables for<br>
&gt; &gt; &gt; communication between the boot loader and the operating syst=
em.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; This module sets two EFI variables under the vendor GUID<br>
&gt; &gt; &gt; 4a67b082-0a4c-41cf-b6c7-440b29bb8c4f:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; - LoaderInfo: contains GRUB + &lt;version number&gt;.<br>
&gt; &gt; &gt;=C2=A0 =C2=A0This allows the running operating system to iden=
tify the boot loader<br>
&gt; &gt; &gt;=C2=A0 =C2=A0used during boot.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; - LoaderDevicePartUUID: contains the partition UUID of the<b=
r>
&gt; &gt; &gt;=C2=A0 =C2=A0EFI System Partition (ESP).=C2=A0 This is used b=
y<br>
&gt; &gt; &gt;=C2=A0 =C2=A0systemd-gpt-auto-generator [1] to find the root =
partitions (and others<br>
&gt; &gt; &gt;=C2=A0 =C2=A0too), via partition type IDs [2].<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; This module is only available on EFI platforms.<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; [0] <a href=3D"https://systemd.io/BOOT_LOADER_INTERFACE/" re=
l=3D"noreferrer" target=3D"_blank">https://systemd.io/BOOT_LOADER_INTERFACE=
/</a><br>
&gt; &gt; &gt; [1] <a href=3D"https://www.freedesktop.org/software/systemd/=
man/systemd-gpt-auto-generator.html" rel=3D"noreferrer" target=3D"_blank">h=
ttps://www.freedesktop.org/software/systemd/man/systemd-gpt-auto-generator.=
html</a><br>
&gt; &gt; &gt; [2] <a href=3D"https://uapi-group.org/specifications/specs/d=
iscoverable_partitions_specification/" rel=3D"noreferrer" target=3D"_blank"=
>https://uapi-group.org/specifications/specs/discoverable_partitions_specif=
ication/</a><br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Signed-off-by: Oliver Steffen &lt;<a href=3D"mailto:osteffen=
@redhat.com" target=3D"_blank">osteffen@redhat.com</a>&gt;<br>
&gt; &gt; &gt; ---<br>
&gt; &gt; &gt;=C2=A0 grub-core/Makefile.core.def=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A06 +<br>
&gt; &gt; &gt;=C2=A0 grub-core/commands/boot_loader_interface.c | 217 +++++=
++++++++++++++++<br>
&gt; &gt; &gt;=C2=A0 2 files changed, 223 insertions(+)<br>
&gt; &gt; &gt;=C2=A0 create mode 100644 grub-core/commands/boot_loader_inte=
rface.c<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; diff --git a/grub-core/Makefile.core.def b/grub-core/Makefil=
e.core.def<br>
&gt; &gt; &gt; index ba967aac8..23455fb71 100644<br>
&gt; &gt; &gt; --- a/grub-core/Makefile.core.def<br>
&gt; &gt; &gt; +++ b/grub-core/Makefile.core.def<br>
&gt; &gt; &gt; @@ -2547,3 +2547,9 @@ module =3D {<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 common =3D commands/i386/wrmsr.c;<br>
&gt; &gt; &gt;=C2=A0 =C2=A0 enable =3D x86;<br>
&gt; &gt; &gt;=C2=A0 };<br>
&gt; &gt; &gt; +<br>
&gt; &gt; &gt; +module =3D {<br>
&gt; &gt; &gt; +=C2=A0 name =3D boot_loader_interface;<br>
&gt; &gt;<br>
&gt; &gt; s/boot_loader_interface/bli/?<br>
&gt; &gt;<br>
&gt; &gt; &gt; +=C2=A0 efi =3D commands/boot_loader_interface.c;<br>
&gt; &gt;<br>
&gt; &gt; Ditto and below if needed...<br>
&gt; &gt;<br>
&gt; &gt; &gt; +=C2=A0 enable =3D efi;<br>
&gt; &gt; &gt; +};<br>
&gt; &gt; &gt; diff --git a/grub-core/commands/boot_loader_interface.c b/gr=
ub-core/commands/boot_loader_interface.c<br>
&gt; &gt; &gt; new file mode 100644<br>
&gt; &gt; &gt; index 000000000..ccd7fa3d9<br>
&gt; &gt; &gt; --- /dev/null<br>
&gt; &gt; &gt; +++ b/grub-core/commands/boot_loader_interface.c<br>
&gt; &gt; &gt; @@ -0,0 +1,217 @@<br>
&gt; &gt; &gt; +/*-*- Mode: C; c-basic-offset: 2; indent-tabs-mode: t -*-*/=
<br>
&gt; &gt;<br>
&gt; &gt; Could you move this to the end of the file? Good example you can =
find in<br>
&gt; &gt; the Xen project [1].<br>
&gt;<br>
&gt; I personally do not care about this, it was just part of the file I us=
ed<br>
&gt; as a template. Is this wanted, or can we just drop it?<br>
<br>
If you do not need it please drop it.<br>
<br>
[...]<br>
<br>
&gt; &gt; &gt; +=C2=A0 guid =3D &amp;entry.guid;<br>
&gt; &gt; &gt; +=C2=A0 *part_uuid =3D grub_xasprintf (<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 &quot;%08x-%04x-%04x-%02x%02x-%02x%02x=
%02x%02x%02x%02x&quot;,<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 grub_le_to_cpu32 (guid-&gt;data1), gru=
b_le_to_cpu16 (guid-&gt;data2),<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 grub_le_to_cpu16 (guid-&gt;data3), gui=
d-&gt;data4[0], guid-&gt;data4[1],<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 guid-&gt;data4[2], guid-&gt;data4[3], =
guid-&gt;data4[4], guid-&gt;data4[5],<br>
&gt; &gt; &gt; +=C2=A0 =C2=A0 =C2=A0 guid-&gt;data4[6], guid-&gt;data4[7]);=
<br>
&gt; &gt;<br>
&gt; &gt; I think this is generic thing and can be converted into a functio=
n.<br>
&gt; &gt; Similar code is in the grub-core/commands/probe.c and util/grub-p=
robe.c.<br>
&gt; &gt; It seems to me it is at least easy to make one function for the G=
RUB<br>
&gt; &gt; core code. Please do that. Of course in separate patch.<br>
&gt;<br>
&gt; There are multiple representations of a GUID:<br>
&gt;=C2=A0 - grub_gpt_part_guid (gpt_partition.h)<br>
&gt;=C2=A0 - grub_efi_guid (efi/api.h)<br>
&gt;=C2=A0 - grub_efi_packed_guid (efi/api.h)<br>
&gt;<br>
&gt; I would add a function for the first kind to gpt_partition.h and<br>
&gt; partmap/gpt.c that prints into a string buffer (length checked).<br>
&gt;<br>
&gt; It would be nice to add a format specifier for GUIDs to the printf<br>
&gt; implementation,<br>
&gt; but that only makes much sense (I think) if the GUID repesentations<br=
>
&gt; could be unified into one first, in a central place.<br>
<br>
Could you do the unification and introduce format specifier for GUIDs?<br><=
/blockquote><div><br></div><div><div style=3D"font-size:small">Assume there=
 is a common GUID struct.</div><div style=3D"font-size:small">Then we have =
the following options (AFAIK):</div><div style=3D"font-size:small">- add a =
format specifier for it, lets say &#39;%g&#39; or &#39;%y&#39;.</div><div s=
tyle=3D"font-size:small">=C2=A0 This causes problems with the -Wformat chec=
ks. We could</div><div style=3D"font-size:small">=C2=A0 disable it, but tha=
t&#39;s a bad idea.</div><div style=3D"font-size:small">- use an additional=
 qualifier for %p, for example %p{GUID}.</div><div style=3D"font-size:small=
">=C2=A0 This way gcc will not complain (%p takes void *). But it is</div><=
div style=3D"font-size:small">=C2=A0 ugly if one wants to print a &#39;{&#3=
9; after a GUID.</div><div style=3D"font-size:small">- Do not use a custom =
format specifier at all; just provide a</div><div style=3D"font-size:small"=
>=C2=A0 &quot;to-string&quot; function. To print a guid one needs a tempora=
ry</div><div style=3D"font-size:small">=C2=A0=C2=A0 buffer (less convenient=
, but still better than repeating the</div><div style=3D"font-size:small">=
=C2=A0 raw printf statement for GUID everywhere, like it is now).</div></di=
v></div></div></blockquote><div><br></div><div style=3D"font-size:small" cl=
ass=3D"gmail_default">I think something like a suffix for %p is a good idea=
.=C2=A0 Like Linux kernel does:</div><div style=3D"font-size:small" class=
=3D"gmail_default"><a href=3D"https://www.kernel.org/doc/Documentation/core=
-api/printk-formats.rst">https://www.kernel.org/doc/Documentation/core-api/=
printk-formats.rst</a><br></div><div style=3D"font-size:small" class=3D"gma=
il_default">This avoids the warnings about the format string.=C2=A0 I am pr=
oposing %pG for GUIDs.</div><div style=3D"font-size:small" class=3D"gmail_d=
efault"><br></div><div style=3D"font-size:small" class=3D"gmail_default">I =
am almost done implementing this, incl. the GUID unification, and also with=
 the</div><div style=3D"font-size:small" class=3D"gmail_default">comments f=
rom v2.<br></div><div style=3D"font-size:small" class=3D"gmail_default"><br=
></div><div style=3D"font-size:small" class=3D"gmail_default">- Oliver<br><=
/div></div></div>

--0000000000001bcd0405f5d9b832--


