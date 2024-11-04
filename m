Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94FFCD1BDC2
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 16:15:57 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7zjj-0003oq-3e; Mon, 04 Nov 2024 11:15:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t7zjg-0003mo-9w
 for grub-devel@gnu.org; Mon, 04 Nov 2024 11:15:25 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t7zja-0000sf-F0
 for grub-devel@gnu.org; Mon, 04 Nov 2024 11:15:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730736915;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Z2RJrpvB9svCVjzGm/YLvyRNFf3kAW4y5FSTUIaLyrE=;
 b=CKbDR6MKWGnePMwwZC4s7sfbYdtKt5vm3yHqKGm8T90HDxgVTLGsIZohtmULu0k0yGUyjn
 AaAbUhv/j6PTVfyX0YGbD+TlgVYsm7H+3VBQTDT+uJn67+/s0z4bD0zP+KLOJLE/PXDJiN
 KF5u7mlgmuCqjpb6iKr/O0tkvsSbxBs=
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com
 [209.85.161.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-588-D9dNsZAJPmOULWyNuTRGZg-1; Mon, 04 Nov 2024 11:15:14 -0500
X-MC-Unique: D9dNsZAJPmOULWyNuTRGZg-1
Received: by mail-oo1-f72.google.com with SMTP id
 006d021491bc7-5eb892b366bso4554735eaf.1
 for <grub-devel@gnu.org>; Mon, 04 Nov 2024 08:15:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730736914; x=1731341714;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=Z2RJrpvB9svCVjzGm/YLvyRNFf3kAW4y5FSTUIaLyrE=;
 b=RsTQJob2fjMr7AFv48c/+2U28tTIuBGTlWMwYg+/Abla7uQCaxqfWdNYV/pWhVHhQc
 hsAF/HenN6mAq4koGk2ttS4Kay4TLmoujvtg9W2QXejjWcyd5UQ8tJmbnhzgTWfZ8DoY
 XJlvNrUSUllZO6ZrbaDrjKtrATmYsAjXCx2w52xxyCcqrk5NXkr6w9obQflvZ2IoBpNy
 g7DgubBsjmKDKjqh43mIe+OfbErw3e8Ua+uOUC6ioUoAGTAbhRbYdE9VhXpFsiXMpcXI
 mU32MnoQSv9uTG1I6z7C4HwzN3TUd6qzOfhfa2XhuWccA9E0q+EvufpA1ZnEOJEx3o8V
 i8Iw==
X-Gm-Message-State: AOJu0Yy5BYl7opLH7IdshwSFvwAQppAKbwPH35JznaWU+PQJYbgrKcCO
 6459d+mUHud4LRy5a0sVAe7T53c5XfSQ+WZOdD7aPXKYvWQozA1atFTpFjJ0XdlwSNze7ahT0FA
 ZweNNtGu+LOubQ2Tya3lDpVccVpxb91QSgf6b7OTx9ihnQWfHFRBj5lk80W60aK2RVXjH79AZH3
 STvofpdO/L6JQMSZoFeeLKtohgxPjbGWA=
X-Received: by 2002:a05:6358:7e88:b0:1b8:5022:327 with SMTP id
 e5c5f4694b2df-1c3f9f61693mr1417947555d.17.1730736912227; 
 Mon, 04 Nov 2024 08:15:12 -0800 (PST)
X-Google-Smtp-Source: AGHT+IGoKaiWcvBNjtW4HGxA9MGgdwHFUYbT7nf4CQqsmIXjji0okpAGQWOe1dyHvPMldnlAeMKEgsA/jOf3xfurTUA=
X-Received: by 2002:a05:6358:7e88:b0:1b8:5022:327 with SMTP id
 e5c5f4694b2df-1c3f9f61693mr1417944255d.17.1730736911837; Mon, 04 Nov 2024
 08:15:11 -0800 (PST)
MIME-Version: 1.0
References: <20241031194258.246417-1-lsandova@redhat.com>
 <20241031194258.246417-12-lsandova@redhat.com>
 <CAEg-Je-+6Yur_fiQ8XgD2p_myAnNJnvOKeY1zhWOW+PwSN+7OQ@mail.gmail.com>
In-Reply-To: <CAEg-Je-+6Yur_fiQ8XgD2p_myAnNJnvOKeY1zhWOW+PwSN+7OQ@mail.gmail.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Mon, 4 Nov 2024 10:15:00 -0600
Message-ID: <CACF7NTjiAb=NMz-ey11KBH5bpsY1g6_t7NyhhgjwK59TxFYSig@mail.gmail.com>
Subject: Re: [PATCH v1 11/15] grub-install: disable support for EFI platforms
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.34,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8329434371450825574=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8329434371450825574==
Content-Type: multipart/alternative; boundary="000000000000d48da206261896b4"

--000000000000d48da206261896b4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 3, 2024 at 7:08=E2=80=AFPM Neal Gompa <ngompa13@gmail.com> wrot=
e:
>
> On Thu, Oct 31, 2024 at 3:43=E2=80=AFPM Leo Sandoval <lsandova@redhat.com=
> wrote:
> >
> > From: Jan Hlavac <jhlavc@redhat.com>
> >
> > For each platform, GRUB is shipped as a kernel image and a set of
> > modules. These files are then used by the grub-install utility to
> > install GRUB on a specific device. However, in order to support UEFI
> > Secure Boot, the resulting EFI binary must be signed by a recognized
> > private key. For this reason, for EFI platforms, most distributions als=
o
> > ship prebuilt EFI binaries signed by a distribution-specific private
> > key. In this case, however, the grub-install utility should not be used
> > because it would overwrite the signed EFI binary.
> >
> > The current fix is suboptimal because it preserves all EFI-related code=
.
> > A better solution could be to modularize the code and provide a
> > build-time option.
> >
> > Resolves: rhbz#1737444
> >
> > Signed-off-by: Jan Hlavac <jhlavac@redhat.com>
> > [rharwood: drop man page]
> > ---
> >  docs/grub.texi      |  7 +++++++
> >  util/grub-install.c | 41 +++++++++++++++++++----------------------
> >  2 files changed, 26 insertions(+), 22 deletions(-)
> >
> > diff --git a/docs/grub.texi b/docs/grub.texi
> > index a225f9a88..bc9791794 100644
> > --- a/docs/grub.texi
> > +++ b/docs/grub.texi
> > @@ -7080,6 +7080,13 @@ grub-install @var{install_device}
> >  The device name @var{install_device} is an OS device name or a GRUB
> >  device name.
> >
> > +In order to support UEFI Secure Boot, the resulting GRUB EFI binary
must
> > +be signed by a recognized private key. For this reason, for EFI
> > +platforms, most distributions also ship prebuilt GRUB EFI binaries
> > +signed by a distribution-specific private key. In this case, however,
> > +@command{grub2-install} should not be used because it would overwrite
> > +the signed EFI binary.
> > +
> >  @command{grub-install} accepts the following options:
> >
> >  @table @option
> > diff --git a/util/grub-install.c b/util/grub-install.c
> > index c245d9359..ee61b042b 100644
> > --- a/util/grub-install.c
> > +++ b/util/grub-install.c
> > @@ -910,6 +910,25 @@ main (int argc, char *argv[])
> >
> >    platform =3D grub_install_get_target (grub_install_source_directory)=
;
> >
> > +  switch (platform)
> > +    {
> > +    case GRUB_INSTALL_PLATFORM_ARM_EFI:
> > +    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_I386_EFI:
> > +    case GRUB_INSTALL_PLATFORM_IA64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_LOONGARCH64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_RISCV32_EFI:
> > +    case GRUB_INSTALL_PLATFORM_RISCV64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_X86_64_EFI:
> > +      is_efi =3D 1;
> > +      grub_util_error (_("this utility cannot be used for EFI
platforms"
> > +                         " because it does not support UEFI Secure
Boot"));
> > +      break;
> > +    default:
> > +      is_efi =3D 0;
> > +      break;
> > +    }
> > +
> >    {
> >      char *platname =3D grub_install_get_platform_name (platform);
> >      fprintf (stderr, _("Installing for %s platform.\n"), platname);
> > @@ -1024,27 +1043,6 @@ main (int argc, char *argv[])
> >    grub_hostfs_init ();
> >    grub_host_init ();
> >
> > -  switch (platform)
> > -    {
> > -    case GRUB_INSTALL_PLATFORM_I386_EFI:
> > -    case GRUB_INSTALL_PLATFORM_X86_64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_ARM_EFI:
> > -    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_LOONGARCH64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_RISCV32_EFI:
> > -    case GRUB_INSTALL_PLATFORM_RISCV64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_IA64_EFI:
> > -      is_efi =3D 1;
> > -      break;
> > -    default:
> > -      is_efi =3D 0;
> > -      break;
> > -
> > -      /* pacify warning.  */
> > -    case GRUB_INSTALL_PLATFORM_MAX:
> > -      break;
> > -    }
> > -
> >    switch (platform)
> >      {
> >      case GRUB_INSTALL_PLATFORM_I386_IEEE1275:
> > @@ -1060,7 +1058,6 @@ main (int argc, char *argv[])
> >      }
> >
> >    /* Find the EFI System Partition.  */
> > -
> >    if (is_efi)
> >      {
> >        grub_fs_t fs;
> > --
> > 2.46.2
>
> This patch should not be upstreamed as-is, since it completely breaks
> the ability to generate grub-efi binaries on the system with the
> assumption that pre-existing ones have been shipped by a distributor.


Right. This one fits nicely on Fedora (and perhaps others distros)  thus
making this one non-distro
agnostic patch.

>
>
> The rework mentioned in the commit message body needs to happen here,
> because it's unacceptable to just completely break stuff.


For the moment I will drop this patch, pending a better approach as the
author/you mentioned.

>
>
>
>
> --
> =E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=
=EF=BC=81/ Always, there's only one truth!
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--000000000000d48da206261896b4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br>On Sun, Nov 3, 2024 at 7:08=E2=80=AFPM Neal Gompa =
&lt;<a href=3D"mailto:ngompa13@gmail.com">ngompa13@gmail.com</a>&gt; wrote:=
<br>&gt;<br>&gt; On Thu, Oct 31, 2024 at 3:43=E2=80=AFPM Leo Sandoval &lt;<=
a href=3D"mailto:lsandova@redhat.com">lsandova@redhat.com</a>&gt; wrote:<br=
>&gt; &gt;<br>&gt; &gt; From: Jan Hlavac &lt;<a href=3D"mailto:jhlavc@redha=
t.com">jhlavc@redhat.com</a>&gt;<br>&gt; &gt;<br>&gt; &gt; For each platfor=
m, GRUB is shipped as a kernel image and a set of<br>&gt; &gt; modules. The=
se files are then used by the grub-install utility to<br>&gt; &gt; install =
GRUB on a specific device. However, in order to support UEFI<br>&gt; &gt; S=
ecure Boot, the resulting EFI binary must be signed by a recognized<br>&gt;=
 &gt; private key. For this reason, for EFI platforms, most distributions a=
lso<br>&gt; &gt; ship prebuilt EFI binaries signed by a distribution-specif=
ic private<br>&gt; &gt; key. In this case, however, the grub-install utilit=
y should not be used<br>&gt; &gt; because it would overwrite the signed EFI=
 binary.<br>&gt; &gt;<br>&gt; &gt; The current fix is suboptimal because it=
 preserves all EFI-related code.<br>&gt; &gt; A better solution could be to=
 modularize the code and provide a<br>&gt; &gt; build-time option.<br>&gt; =
&gt;<br>&gt; &gt; Resolves: rhbz#1737444<br>&gt; &gt;<br>&gt; &gt; Signed-o=
ff-by: Jan Hlavac &lt;<a href=3D"mailto:jhlavac@redhat.com">jhlavac@redhat.=
com</a>&gt;<br>&gt; &gt; [rharwood: drop man page]<br>&gt; &gt; ---<br>&gt;=
 &gt; =C2=A0docs/grub.texi =C2=A0 =C2=A0 =C2=A0| =C2=A07 +++++++<br>&gt; &g=
t; =C2=A0util/grub-install.c | 41 +++++++++++++++++++----------------------=
<br>&gt; &gt; =C2=A02 files changed, 26 insertions(+), 22 deletions(-)<br>&=
gt; &gt;<br>&gt; &gt; diff --git a/docs/grub.texi b/docs/grub.texi<br>&gt; =
&gt; index a225f9a88..bc9791794 100644<br>&gt; &gt; --- a/docs/grub.texi<br=
>&gt; &gt; +++ b/docs/grub.texi<br>&gt; &gt; @@ -7080,6 +7080,13 @@ grub-in=
stall @var{install_device}<br>&gt; &gt; =C2=A0The device name @var{install_=
device} is an OS device name or a GRUB<br>&gt; &gt; =C2=A0device name.<br>&=
gt; &gt;<br>&gt; &gt; +In order to support UEFI Secure Boot, the resulting =
GRUB EFI binary must<br>&gt; &gt; +be signed by a recognized private key. F=
or this reason, for EFI<br>&gt; &gt; +platforms, most distributions also sh=
ip prebuilt GRUB EFI binaries<br>&gt; &gt; +signed by a distribution-specif=
ic private key. In this case, however,<br>&gt; &gt; +@command{grub2-install=
} should not be used because it would overwrite<br>&gt; &gt; +the signed EF=
I binary.<br>&gt; &gt; +<br>&gt; &gt; =C2=A0@command{grub-install} accepts =
the following options:<br>&gt; &gt;<br>&gt; &gt; =C2=A0@table @option<br>&g=
t; &gt; diff --git a/util/grub-install.c b/util/grub-install.c<br>&gt; &gt;=
 index c245d9359..ee61b042b 100644<br>&gt; &gt; --- a/util/grub-install.c<b=
r>&gt; &gt; +++ b/util/grub-install.c<br>&gt; &gt; @@ -910,6 +910,25 @@ mai=
n (int argc, char *argv[])<br>&gt; &gt;<br>&gt; &gt; =C2=A0 =C2=A0platform =
=3D grub_install_get_target (grub_install_source_directory);<br>&gt; &gt;<b=
r>&gt; &gt; + =C2=A0switch (platform)<br>&gt; &gt; + =C2=A0 =C2=A0{<br>&gt;=
 &gt; + =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_ARM_EFI:<br>&gt; &gt; + =C2=
=A0 =C2=A0case GRUB_INSTALL_PLATFORM_ARM64_EFI:<br>&gt; &gt; + =C2=A0 =C2=
=A0case GRUB_INSTALL_PLATFORM_I386_EFI:<br>&gt; &gt; + =C2=A0 =C2=A0case GR=
UB_INSTALL_PLATFORM_IA64_EFI:<br>&gt; &gt; + =C2=A0 =C2=A0case GRUB_INSTALL=
_PLATFORM_LOONGARCH64_EFI:<br>&gt; &gt; + =C2=A0 =C2=A0case GRUB_INSTALL_PL=
ATFORM_RISCV32_EFI:<br>&gt; &gt; + =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_=
RISCV64_EFI:<br>&gt; &gt; + =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_X86_64_=
EFI:<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0is_efi =3D 1;<br>&gt; &gt; + =C2=A0=
 =C2=A0 =C2=A0grub_util_error (_(&quot;this utility cannot be used for EFI =
platforms&quot;<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot; because it does not suppor=
t UEFI Secure Boot&quot;));<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0break;<br>&g=
t; &gt; + =C2=A0 =C2=A0default:<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0is_efi =
=3D 0;<br>&gt; &gt; + =C2=A0 =C2=A0 =C2=A0break;<br>&gt; &gt; + =C2=A0 =C2=
=A0}<br>&gt; &gt; +<br>&gt; &gt; =C2=A0 =C2=A0{<br>&gt; &gt; =C2=A0 =C2=A0 =
=C2=A0char *platname =3D grub_install_get_platform_name (platform);<br>&gt;=
 &gt; =C2=A0 =C2=A0 =C2=A0fprintf (stderr, _(&quot;Installing for %s platfo=
rm.\n&quot;), platname);<br>&gt; &gt; @@ -1024,27 +1043,6 @@ main (int argc=
, char *argv[])<br>&gt; &gt; =C2=A0 =C2=A0grub_hostfs_init ();<br>&gt; &gt;=
 =C2=A0 =C2=A0grub_host_init ();<br>&gt; &gt;<br>&gt; &gt; - =C2=A0switch (=
platform)<br>&gt; &gt; - =C2=A0 =C2=A0{<br>&gt; &gt; - =C2=A0 =C2=A0case GR=
UB_INSTALL_PLATFORM_I386_EFI:<br>&gt; &gt; - =C2=A0 =C2=A0case GRUB_INSTALL=
_PLATFORM_X86_64_EFI:<br>&gt; &gt; - =C2=A0 =C2=A0case GRUB_INSTALL_PLATFOR=
M_ARM_EFI:<br>&gt; &gt; - =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_ARM64_EFI=
:<br>&gt; &gt; - =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_LOONGARCH64_EFI:<b=
r>&gt; &gt; - =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_RISCV32_EFI:<br>&gt; =
&gt; - =C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_RISCV64_EFI:<br>&gt; &gt; - =
=C2=A0 =C2=A0case GRUB_INSTALL_PLATFORM_IA64_EFI:<br>&gt; &gt; - =C2=A0 =C2=
=A0 =C2=A0is_efi =3D 1;<br>&gt; &gt; - =C2=A0 =C2=A0 =C2=A0break;<br>&gt; &=
gt; - =C2=A0 =C2=A0default:<br>&gt; &gt; - =C2=A0 =C2=A0 =C2=A0is_efi =3D 0=
;<br>&gt; &gt; - =C2=A0 =C2=A0 =C2=A0break;<br>&gt; &gt; -<br>&gt; &gt; - =
=C2=A0 =C2=A0 =C2=A0/* pacify warning. =C2=A0*/<br>&gt; &gt; - =C2=A0 =C2=
=A0case GRUB_INSTALL_PLATFORM_MAX:<br>&gt; &gt; - =C2=A0 =C2=A0 =C2=A0break=
;<br>&gt; &gt; - =C2=A0 =C2=A0}<br>&gt; &gt; -<br>&gt; &gt; =C2=A0 =C2=A0sw=
itch (platform)<br>&gt; &gt; =C2=A0 =C2=A0 =C2=A0{<br>&gt; &gt; =C2=A0 =C2=
=A0 =C2=A0case GRUB_INSTALL_PLATFORM_I386_IEEE1275:<br>&gt; &gt; @@ -1060,7=
 +1058,6 @@ main (int argc, char *argv[])<br>&gt; &gt; =C2=A0 =C2=A0 =C2=A0=
}<br>&gt; &gt;<br>&gt; &gt; =C2=A0 =C2=A0/* Find the EFI System Partition. =
=C2=A0*/<br>&gt; &gt; -<br>&gt; &gt; =C2=A0 =C2=A0if (is_efi)<br>&gt; &gt; =
=C2=A0 =C2=A0 =C2=A0{<br>&gt; &gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_fs_t fs;=
<br>&gt; &gt; --<br>&gt; &gt; 2.46.2<br>&gt;<br>&gt; This patch should not =
be upstreamed as-is, since it completely breaks<br>&gt; the ability to gene=
rate grub-efi binaries on the system with the<br>&gt; assumption that pre-e=
xisting ones have been shipped by a distributor.<br><br><br>Right. This one=
 fits nicely on Fedora (and perhaps others distros) =C2=A0thus making this =
one non-distro<br>agnostic patch.<br>=C2=A0<br>&gt;<br>&gt;<br>&gt; The rew=
ork mentioned in the commit message body needs to happen here,<br>&gt; beca=
use it&#39;s unacceptable to just completely break stuff.<br><br><br>For th=
e moment I will drop this patch, pending a better approach as the author/yo=
u mentioned.<br>=C2=A0<br>&gt;<br>&gt;<br>&gt;<br>&gt;<br>&gt; --<br>&gt; =
=E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=EF=
=BC=81/ Always, there&#39;s only one truth!<br>&gt;<br>&gt; _______________=
________________________________<br>&gt; Grub-devel mailing list<br>&gt; <a=
 href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>&gt; <a href=
=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://lists.gnu.or=
g/mailman/listinfo/grub-devel</a></div>

--000000000000d48da206261896b4--



--===============8329434371450825574==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8329434371450825574==--


