Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pXbWA-0008ED-8I
	for mharc-grub-devel@gnu.org; Thu, 02 Mar 2023 00:30:14 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pXbW7-0008Dv-Nf
 for grub-devel@gnu.org; Thu, 02 Mar 2023 00:30:11 -0500
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1pXbW3-0003Sj-Fc
 for grub-devel@gnu.org; Thu, 02 Mar 2023 00:30:11 -0500
Received: by mail-qt1-x829.google.com with SMTP id r5so16964130qtp.4
 for <grub-devel@gnu.org>; Wed, 01 Mar 2023 21:30:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112; t=1677735005;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=8D0Ch/aHgRuhAhD8fW1IvgV7DMIBhd9phnzGn4z+CNY=;
 b=EVibAlkbRzqRUUFO1xCEavgoycPN+tZltYdfrbRaQ1ui5QH+DdF0YWnmXBOasi5aza
 KtIvDE3jVfZqWRnHdapsyu49/l2NekX7imRp5kJ4E6CQLtzLbzINq2wMDRddd4JJqhXR
 6i60O0klAi2KuVli3ULQxJ6Ry9o8zSddDyPNixDzqpa64ZFnZGT2b9IY5sMsgDXnchGp
 uv3v2hmzJmXfWHQWUa4CRFiY8OUHm6Nse8wTBjNl10CehcDvcpglRA1EJ0eh/vwGv1h2
 AK0CwAMZaKVtjosCfka38jrWewKZ9bCaxwyk88hBeXLCesMNpomC4f4auE+qcNQqeX5q
 BB5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112; t=1677735005;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=8D0Ch/aHgRuhAhD8fW1IvgV7DMIBhd9phnzGn4z+CNY=;
 b=Ujfkv+Cw9+rdExGBWzuDPF7sBhQRj09daWSYH22NYlST6YQPHuRq1+J8c0e2w9Q67t
 +QcJdflJ2bhu1fNdOXReDB2AB6wWgY46o73ob46ELJvEPW11cotkNYjgwu3nS09J+/XE
 kNkXvSRXBB0pZbVQun9Ms5uyQrDesCrn5KgOOzaI/vzxoRO1vPGVekN7DIKXWkQuU3G5
 pJJ2OJMGJUUT5U4xkvqheRFUFXHhiJSwpr9MmCgHvr/A8JyKec0xYqCG62rppvDPBIng
 KY2GS15XR/QBhAKy1sglX4q3Axhqn9ZvPIUJRShEkpptUU0EpAH5ZORrl54bdbdJfFUZ
 Dh3w==
X-Gm-Message-State: AO0yUKUoXDqSYdQbn8fsAIbJEtSChCodz7yuD6/llyTrZS9QDj7raSZ3
 ZkFk4W8J2rK6sf985nbvYOK/qQ==
X-Google-Smtp-Source: AK7set+MBl28BHyHgIjY4Mai+waau+Fd22jpXLkKuVCpoNbPjcog6n3jzNv4IupIKqvUfSmA5N/fOg==
X-Received: by 2002:a05:622a:184:b0:3ba:2203:6c92 with SMTP id
 s4-20020a05622a018400b003ba22036c92mr15306369qtw.10.1677735005483; 
 Wed, 01 Mar 2023 21:30:05 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 p1-20020ac84601000000b003bd01b232dbsm9682286qtn.43.2023.03.01.21.30.03
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 01 Mar 2023 21:30:04 -0800 (PST)
Date: Wed, 1 Mar 2023 23:29:56 -0600
From: Glenn Washburn <development@efficientek.com>
To: Oliver Steffen <osteffen@redhat.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, kraxel@redhat.com
Subject: Re: [PATCH v1 2/2] Add a module for the Boot Loader Interface
Message-ID: <20230301232956.79e240f9@crass-HP-ZBook-15-G2>
In-Reply-To: <CA+bRGFo-UNgZ3nEDHXTMK+JmoxmxNRg2hfXKex+JZg8qF36cvA@mail.gmail.com>
References: <20230116114053.3244249-1-osteffen@redhat.com>
 <20230116114053.3244249-3-osteffen@redhat.com>
 <20230215182703.rkvrkpkuommzzunz@tomti.i.net-space.pl>
 <CA+bRGFrZfDKHQRTnsuksbn527NeVVRHXxuS=NaRVa5d1+eEXGw@mail.gmail.com>
 <20230221153830.bjyotq72qdkw5g72@tomti.i.net-space.pl>
 <CA+bRGFo-UNgZ3nEDHXTMK+JmoxmxNRg2hfXKex+JZg8qF36cvA@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 02 Mar 2023 05:30:12 -0000

On Tue, 28 Feb 2023 11:31:41 +0100
Oliver Steffen <osteffen@redhat.com> wrote:

> On Tue, Feb 21, 2023 at 4:39=E2=80=AFPM Daniel Kiper <dkiper@net-space.pl>
> wrote:
>=20
> > On Mon, Feb 20, 2023 at 08:15:35AM -0800, Oliver Steffen wrote:
> > > Thank you for the comments, Daniel.
> > >
> > > Quoting Daniel Kiper (2023-02-15 19:27:03)
> > > > On Mon, Jan 16, 2023 at 12:40:53PM +0100, Oliver Steffen wrote:
> > > > > Add a new module named boot_loader_interface, which provides a
> > command
> > > >
> > > > I would prefer something shorter than boot_loader_interface.
> > > > bli?
> > >
> > > Then bli it is.
> >
> > Cool! Thanks!
> >
> > > > > with the same name. It implements a small but quite useful
> > > > > part of
> > the
> > > > > Boot Loader Interface [0].  This interface uses EFI variables
> > > > > for communication between the boot loader and the operating
> > > > > system.
> > > > >
> > > > > This module sets two EFI variables under the vendor GUID
> > > > > 4a67b082-0a4c-41cf-b6c7-440b29bb8c4f:
> > > > >
> > > > > - LoaderInfo: contains GRUB + <version number>.
> > > > >   This allows the running operating system to identify the
> > > > > boot
> > loader
> > > > >   used during boot.
> > > > >
> > > > > - LoaderDevicePartUUID: contains the partition UUID of the
> > > > >   EFI System Partition (ESP).  This is used by
> > > > >   systemd-gpt-auto-generator [1] to find the root partitions
> > > > > (and
> > others
> > > > >   too), via partition type IDs [2].
> > > > >
> > > > > This module is only available on EFI platforms.
> > > > >
> > > > > [0] https://systemd.io/BOOT_LOADER_INTERFACE/
> > > > > [1]
> > https://www.freedesktop.org/software/systemd/man/systemd-gpt-auto-gener=
ator.html
> > > > > [2]
> > https://uapi-group.org/specifications/specs/discoverable_partitions_spe=
cification/
> > > > >
> > > > > Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> > > > > ---
> > > > >  grub-core/Makefile.core.def                |   6 +
> > > > >  grub-core/commands/boot_loader_interface.c | 217
> > +++++++++++++++++++++
> > > > >  2 files changed, 223 insertions(+)
> > > > >  create mode 100644 grub-core/commands/boot_loader_interface.c
> > > > >
> > > > > diff --git a/grub-core/Makefile.core.def
> > b/grub-core/Makefile.core.def
> > > > > index ba967aac8..23455fb71 100644
> > > > > --- a/grub-core/Makefile.core.def
> > > > > +++ b/grub-core/Makefile.core.def
> > > > > @@ -2547,3 +2547,9 @@ module =3D {
> > > > >    common =3D commands/i386/wrmsr.c;
> > > > >    enable =3D x86;
> > > > >  };
> > > > > +
> > > > > +module =3D {
> > > > > +  name =3D boot_loader_interface;
> > > >
> > > > s/boot_loader_interface/bli/?
> > > >
> > > > > +  efi =3D commands/boot_loader_interface.c;
> > > >
> > > > Ditto and below if needed...
> > > >
> > > > > +  enable =3D efi;
> > > > > +};
> > > > > diff --git a/grub-core/commands/boot_loader_interface.c
> > b/grub-core/commands/boot_loader_interface.c
> > > > > new file mode 100644
> > > > > index 000000000..ccd7fa3d9
> > > > > --- /dev/null
> > > > > +++ b/grub-core/commands/boot_loader_interface.c
> > > > > @@ -0,0 +1,217 @@
> > > > > +/*-*- Mode: C; c-basic-offset: 2; indent-tabs-mode: t -*-*/
> > > >
> > > > Could you move this to the end of the file? Good example you
> > > > can find
> > in
> > > > the Xen project [1].
> > >
> > > I personally do not care about this, it was just part of the file
> > > I used as a template. Is this wanted, or can we just drop it?
> >
> > If you do not need it please drop it.
> >
> > [...]
> >
> > > > > +  guid =3D &entry.guid;
> > > > > +  *part_uuid =3D grub_xasprintf (
> > > > > +      "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> > > > > +      grub_le_to_cpu32 (guid->data1), grub_le_to_cpu16
> > (guid->data2),
> > > > > +      grub_le_to_cpu16 (guid->data3), guid->data4[0],
> > guid->data4[1],
> > > > > +      guid->data4[2], guid->data4[3], guid->data4[4],
> > guid->data4[5],
> > > > > +      guid->data4[6], guid->data4[7]);
> > > >
> > > > I think this is generic thing and can be converted into a
> > > > function. Similar code is in the grub-core/commands/probe.c and
> > util/grub-probe.c.
> > > > It seems to me it is at least easy to make one function for the
> > > > GRUB core code. Please do that. Of course in separate patch.
> > >
> > > There are multiple representations of a GUID:
> > >  - grub_gpt_part_guid (gpt_partition.h)
> > >  - grub_efi_guid (efi/api.h)
> > >  - grub_efi_packed_guid (efi/api.h)
> > >
> > > I would add a function for the first kind to gpt_partition.h and
> > > partmap/gpt.c that prints into a string buffer (length checked).
> > >
> > > It would be nice to add a format specifier for GUIDs to the printf
> > > implementation,
> > > but that only makes much sense (I think) if the GUID
> > > repesentations could be unified into one first, in a central
> > > place.
> >
> > Could you do the unification and introduce format specifier for
> > GUIDs?
> >
>=20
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
>=20
> Pick your poison... :-)
> Or does anybody have a better idea?

What about doing similarly to what the kernel[1] does and have a %pG?
This is similar to your second option without the brackets and
accompanying issue. One issue with these both is that the argument
must be cast to a void*, which might be a little confusing to the
reader.

Here's the GCC issue[2] on adding extra format specifiers for the printf
checking. Its 10 years old and apparently no progress, so doesn't seem
like we'll get any help there.

Glenn

[1] https://www.kernel.org/doc/Documentation/printk-formats.txt
[2] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=3D47781

