Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pWxH9-0001T4-Ig
	for mharc-grub-devel@gnu.org; Tue, 28 Feb 2023 05:32:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pWxH6-0001Sd-KQ
 for grub-devel@gnu.org; Tue, 28 Feb 2023 05:32:01 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <osteffen@redhat.com>)
 id 1pWxH4-0008QE-7s
 for grub-devel@gnu.org; Tue, 28 Feb 2023 05:32:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1677580316;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=JZEEuu53w1zZE40yB2zHsFNKXDv8ZVEpfCjNVlyN/Yc=;
 b=EKTwhAtPZoXSagq9uNlPvVT9cPkp6ccN2vN7uqWyh22rg/T4lXA0ktig0LAioOysbmAM6T
 3ZNtpWEN1IE6QswGVOqF4s46LwPJa02LfvhxOpXst0lwuCDwcBj0iKUMY3AyM9YZ2ppxm5
 1z/b0FmSuN+jFeXfjmHI4YBmf6ZbqRE=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_128_GCM_SHA256) id
 us-mta-462-wwZK5gUfMNaf5BrJwWtqnA-1; Tue, 28 Feb 2023 05:31:55 -0500
X-MC-Unique: wwZK5gUfMNaf5BrJwWtqnA-1
Received: by mail-lj1-f197.google.com with SMTP id
 f4-20020a05651c160400b002959ea5bc51so2614376ljq.9
 for <grub-devel@gnu.org>; Tue, 28 Feb 2023 02:31:54 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=JZEEuu53w1zZE40yB2zHsFNKXDv8ZVEpfCjNVlyN/Yc=;
 b=8C4fh/E9ikSixE/ZTMVvMWoZzcii4LdvwgJ8KydckiUuFTZR7SZWSpH+8GopjypMSv
 FjeWWoZ8ceJmvzxu+v7+IwRAmo+uHObXrCWOnu/eN+dR0vcBy0v91n904cQR+R6YusFP
 5g7fPtIt/H0GQ5QQlT5pXgEZ1z/ogfMOZIx7hrSg4/g0IlZu7aBDufeZN8aqzkVE+12N
 6TzJN9oKIemseFUs+ktbi5qO4whJsxOTrmJzNfAkI5VgGZZtT/wm8GYVTOyrn9/hCDju
 B2Era48MXDwqMb2lCbRgRR7TZMjZ/uOlWG1W8Wh0M+m+XaHfpw40mhfd+uvleFd308nZ
 R1BA==
X-Gm-Message-State: AO0yUKXT/bqF1FQLlCQmrPRDZdX56a1NkZWsAxco4CX/Ftz+0m6re4Y8
 Rgwu1pGbwKWCbeHcKuVr4lzgDZIl8aebktxiX9Kri9eOFLwOh6oBdn6SKWlk88V5yUxwXdyvouL
 5KTZNy5XYPm3gH9avApNVmpESKZ9r+7Tf
X-Received: by 2002:a05:6512:3d90:b0:4db:b4:c8d7 with SMTP id
 k16-20020a0565123d9000b004db00b4c8d7mr1336067lfv.2.1677580313274; 
 Tue, 28 Feb 2023 02:31:53 -0800 (PST)
X-Google-Smtp-Source: AK7set96NOBlYrHxxqJZyX8jLIwFAXu3P7+s6T+btELaMCFxa/MV7WpcWf2AA89s45r9/uJBWuUfCSFKJdAYOoT4vzs=
X-Received: by 2002:a05:6512:3d90:b0:4db:b4:c8d7 with SMTP id
 k16-20020a0565123d9000b004db00b4c8d7mr1336056lfv.2.1677580312882; Tue, 28 Feb
 2023 02:31:52 -0800 (PST)
MIME-Version: 1.0
References: <20230116114053.3244249-1-osteffen@redhat.com>
 <20230116114053.3244249-3-osteffen@redhat.com>
 <20230215182703.rkvrkpkuommzzunz@tomti.i.net-space.pl>
 <CA+bRGFrZfDKHQRTnsuksbn527NeVVRHXxuS=NaRVa5d1+eEXGw@mail.gmail.com>
 <20230221153830.bjyotq72qdkw5g72@tomti.i.net-space.pl>
In-Reply-To: <20230221153830.bjyotq72qdkw5g72@tomti.i.net-space.pl>
From: Oliver Steffen <osteffen@redhat.com>
Date: Tue, 28 Feb 2023 11:31:41 +0100
Message-ID: <CA+bRGFo-UNgZ3nEDHXTMK+JmoxmxNRg2hfXKex+JZg8qF36cvA@mail.gmail.com>
Subject: Re: [PATCH v1 2/2] Add a module for the Boot Loader Interface
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: kraxel@redhat.com
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Content-Type: multipart/alternative; boundary="000000000000a1c0e605f5c01a55"
Received-SPF: pass client-ip=170.10.133.124; envelope-from=osteffen@redhat.com;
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
X-List-Received-Date: Tue, 28 Feb 2023 10:32:01 -0000

--000000000000a1c0e605f5c01a55
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Feb 21, 2023 at 4:39=E2=80=AFPM Daniel Kiper <dkiper@net-space.pl> =
wrote:

> On Mon, Feb 20, 2023 at 08:15:35AM -0800, Oliver Steffen wrote:
> > Thank you for the comments, Daniel.
> >
> > Quoting Daniel Kiper (2023-02-15 19:27:03)
> > > On Mon, Jan 16, 2023 at 12:40:53PM +0100, Oliver Steffen wrote:
> > > > Add a new module named boot_loader_interface, which provides a
> command
> > >
> > > I would prefer something shorter than boot_loader_interface. bli?
> >
> > Then bli it is.
>
> Cool! Thanks!
>
> > > > with the same name. It implements a small but quite useful part of
> the
> > > > Boot Loader Interface [0].  This interface uses EFI variables for
> > > > communication between the boot loader and the operating system.
> > > >
> > > > This module sets two EFI variables under the vendor GUID
> > > > 4a67b082-0a4c-41cf-b6c7-440b29bb8c4f:
> > > >
> > > > - LoaderInfo: contains GRUB + <version number>.
> > > >   This allows the running operating system to identify the boot
> loader
> > > >   used during boot.
> > > >
> > > > - LoaderDevicePartUUID: contains the partition UUID of the
> > > >   EFI System Partition (ESP).  This is used by
> > > >   systemd-gpt-auto-generator [1] to find the root partitions (and
> others
> > > >   too), via partition type IDs [2].
> > > >
> > > > This module is only available on EFI platforms.
> > > >
> > > > [0] https://systemd.io/BOOT_LOADER_INTERFACE/
> > > > [1]
> https://www.freedesktop.org/software/systemd/man/systemd-gpt-auto-generat=
or.html
> > > > [2]
> https://uapi-group.org/specifications/specs/discoverable_partitions_speci=
fication/
> > > >
> > > > Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> > > > ---
> > > >  grub-core/Makefile.core.def                |   6 +
> > > >  grub-core/commands/boot_loader_interface.c | 217
> +++++++++++++++++++++
> > > >  2 files changed, 223 insertions(+)
> > > >  create mode 100644 grub-core/commands/boot_loader_interface.c
> > > >
> > > > diff --git a/grub-core/Makefile.core.def
> b/grub-core/Makefile.core.def
> > > > index ba967aac8..23455fb71 100644
> > > > --- a/grub-core/Makefile.core.def
> > > > +++ b/grub-core/Makefile.core.def
> > > > @@ -2547,3 +2547,9 @@ module =3D {
> > > >    common =3D commands/i386/wrmsr.c;
> > > >    enable =3D x86;
> > > >  };
> > > > +
> > > > +module =3D {
> > > > +  name =3D boot_loader_interface;
> > >
> > > s/boot_loader_interface/bli/?
> > >
> > > > +  efi =3D commands/boot_loader_interface.c;
> > >
> > > Ditto and below if needed...
> > >
> > > > +  enable =3D efi;
> > > > +};
> > > > diff --git a/grub-core/commands/boot_loader_interface.c
> b/grub-core/commands/boot_loader_interface.c
> > > > new file mode 100644
> > > > index 000000000..ccd7fa3d9
> > > > --- /dev/null
> > > > +++ b/grub-core/commands/boot_loader_interface.c
> > > > @@ -0,0 +1,217 @@
> > > > +/*-*- Mode: C; c-basic-offset: 2; indent-tabs-mode: t -*-*/
> > >
> > > Could you move this to the end of the file? Good example you can find
> in
> > > the Xen project [1].
> >
> > I personally do not care about this, it was just part of the file I use=
d
> > as a template. Is this wanted, or can we just drop it?
>
> If you do not need it please drop it.
>
> [...]
>
> > > > +  guid =3D &entry.guid;
> > > > +  *part_uuid =3D grub_xasprintf (
> > > > +      "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> > > > +      grub_le_to_cpu32 (guid->data1), grub_le_to_cpu16
> (guid->data2),
> > > > +      grub_le_to_cpu16 (guid->data3), guid->data4[0],
> guid->data4[1],
> > > > +      guid->data4[2], guid->data4[3], guid->data4[4],
> guid->data4[5],
> > > > +      guid->data4[6], guid->data4[7]);
> > >
> > > I think this is generic thing and can be converted into a function.
> > > Similar code is in the grub-core/commands/probe.c and
> util/grub-probe.c.
> > > It seems to me it is at least easy to make one function for the GRUB
> > > core code. Please do that. Of course in separate patch.
> >
> > There are multiple representations of a GUID:
> >  - grub_gpt_part_guid (gpt_partition.h)
> >  - grub_efi_guid (efi/api.h)
> >  - grub_efi_packed_guid (efi/api.h)
> >
> > I would add a function for the first kind to gpt_partition.h and
> > partmap/gpt.c that prints into a string buffer (length checked).
> >
> > It would be nice to add a format specifier for GUIDs to the printf
> > implementation,
> > but that only makes much sense (I think) if the GUID repesentations
> > could be unified into one first, in a central place.
>
> Could you do the unification and introduce format specifier for GUIDs?
>

Assume there is a common GUID struct.
Then we have the following options (AFAIK):
- add a format specifier for it, lets say '%g' or '%y'.
  This causes problems with the -Wformat checks. We could
  disable it, but that's a bad idea.
- use an additional qualifier for %p, for example %p{GUID}.
  This way gcc will not complain (%p takes void *). But it is
  ugly if one wants to print a '{' after a GUID.
- Do not use a custom format specifier at all; just provide a
  "to-string" function. To print a guid one needs a temporary
   buffer (less convenient, but still better than repeating the
  raw printf statement for GUID everywhere, like it is now).

Pick your poison... :-)
Or does anybody have a better idea?
Thanks,
  Oliver

--000000000000a1c0e605f5c01a55
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail=
_attr">On Tue, Feb 21, 2023 at 4:39=E2=80=AFPM Daniel Kiper &lt;<a href=3D"=
mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex">On Mon, Feb 20, 2023 at 08:1=
5:35AM -0800, Oliver Steffen wrote:<br>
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
/blockquote><div><br></div><div><div style=3D"font-size:small" class=3D"gma=
il_default">Assume there is a common GUID struct.</div><div style=3D"font-s=
ize:small" class=3D"gmail_default">Then we have the following options (AFAI=
K):</div><div style=3D"font-size:small" class=3D"gmail_default">- add a for=
mat specifier for it, lets say &#39;%g&#39; or &#39;%y&#39;.</div><div styl=
e=3D"font-size:small" class=3D"gmail_default">=C2=A0 This causes problems w=
ith the -Wformat checks. We could</div><div style=3D"font-size:small" class=
=3D"gmail_default">=C2=A0 disable it, but that&#39;s a bad idea.</div><div =
style=3D"font-size:small" class=3D"gmail_default">- use an additional quali=
fier for %p, for example %p{GUID}.</div><div style=3D"font-size:small" clas=
s=3D"gmail_default">=C2=A0 This way gcc will not complain (%p takes void *)=
. But it is</div><div style=3D"font-size:small" class=3D"gmail_default">=C2=
=A0 ugly if one wants to print a &#39;{&#39; after a GUID.</div><div style=
=3D"font-size:small" class=3D"gmail_default">- Do not use a custom format s=
pecifier at all; just provide a</div><div style=3D"font-size:small" class=
=3D"gmail_default">=C2=A0 &quot;to-string&quot; function. To print a guid o=
ne needs a temporary</div><div style=3D"font-size:small" class=3D"gmail_def=
ault">=C2=A0=C2=A0 buffer (less convenient, but still better than repeating=
 the</div><div style=3D"font-size:small" class=3D"gmail_default">=C2=A0 raw=
 printf statement for GUID everywhere, like it is now).</div><div style=3D"=
font-size:small" class=3D"gmail_default"><br></div><div style=3D"font-size:=
small" class=3D"gmail_default">Pick your poison... :-)</div><div style=3D"f=
ont-size:small" class=3D"gmail_default">Or does anybody have a better idea?=
</div></div></div><div class=3D"gmail_quote"><div style=3D"font-size:small"=
 class=3D"gmail_default"></div><div style=3D"font-size:small" class=3D"gmai=
l_default">Thanks,</div><div style=3D"font-size:small" class=3D"gmail_defau=
lt">=C2=A0 Oliver</div><br></div></div>

--000000000000a1c0e605f5c01a55--


