Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E863FD1BDC0
	for <grub-devel@archiver.kernel.org>; Mon,  4 Nov 2024 16:25:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t7zt9-0005s4-Lo; Mon, 04 Nov 2024 11:25:11 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t7zt7-0005rC-Sr
 for grub-devel@gnu.org; Mon, 04 Nov 2024 11:25:09 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t7zt5-0001zP-GZ
 for grub-devel@gnu.org; Mon, 04 Nov 2024 11:25:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1730737504;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=z+be1Fz1rT4xuGLXEdAtdSNeDHvbkCd1Zgd0qoCvZfg=;
 b=c0CwbTd5Lo7oPC1DrX/6laPoRxzCRAS2SbnyKZUFnQA3mWh/U7ettFqJl7T7/9UtetnHe6
 MtmSBfyi/lk/pv7PEQWKikKaZ9WWvHIPFXJ9yaAyJVf3/Ae1F1wDP+AJwS216the26VMQl
 CjvP+I5LgcVcirmE1nvrjAtQDqnErvw=
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com
 [209.85.221.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-195--UhTmGrKMoGQhlbyVa8O5A-1; Mon, 04 Nov 2024 11:25:02 -0500
X-MC-Unique: -UhTmGrKMoGQhlbyVa8O5A-1
Received: by mail-vk1-f199.google.com with SMTP id
 71dfb90a1353d-50de86db16fso3788665e0c.1
 for <grub-devel@gnu.org>; Mon, 04 Nov 2024 08:25:02 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1730737501; x=1731342301;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=z+be1Fz1rT4xuGLXEdAtdSNeDHvbkCd1Zgd0qoCvZfg=;
 b=uYyWWw20XRWP600u7oOAsh+6EG0KQj/ft2RWZ3YCWTPShwznvy+VKmvXyMRPDZizef
 4yhUmSeGzU+fHqpFGuZhwvTQjK3GIw+iMAcSMV/J1GojTmkngIRgDG5Mii9PeM2b+xMJ
 8w5XMPgsMJs/+WmU/2lRRuxHUhIuj60WlQcoCg9ALth63anQ+SdOI6+EMy4TzPMVfuQ3
 zgKeehr+AuqTKYFdm7+w5oc8ETnrO5/zShfGKEFS/OD4gZ4p9RzRX7RnDC9GAiWtW1Zw
 XyB4bsv36TMJDN+T0f5XCVJgWUzz3KLNa9cMB8qjfYGWf2Xzud39Jn1JIiFEJBYuZFAI
 CgoA==
X-Gm-Message-State: AOJu0Ywe0pscw+MwLaYF8fkI4FQy8aV0tUpt/9a/KRRVnkgmxK3V6+fI
 xg43017ovMeIzDqnRwTGZCnutaJK42tRVRF1AJ73e+11C8T/kHV/pS0cyymuV2P1cav2dtJeRJS
 +KgJ8uXhs4GM2w+40btHo6QcxfJBm4WluMPIxW++iyqQavX2Elcsu7BZWv8WVTAZp1SVwRkwm7f
 SPHhzfELleJxRJDSo8Oju1uVsWbzui0v4=
X-Received: by 2002:a05:6122:3c4d:b0:50d:34fe:fef0 with SMTP id
 71dfb90a1353d-5106fcb8b86mr11381530e0c.6.1730737501379; 
 Mon, 04 Nov 2024 08:25:01 -0800 (PST)
X-Google-Smtp-Source: AGHT+IF0iqanbrTC5atidjiIHqIcGxI9AQ/ioXW7brCtS4T+glk+bMKBzF2YvDIIcyOCUaiO7ckrWefDRITi+aqtgGo=
X-Received: by 2002:a05:6122:3c4d:b0:50d:34fe:fef0 with SMTP id
 71dfb90a1353d-5106fcb8b86mr11381475e0c.6.1730737500909; Mon, 04 Nov 2024
 08:25:00 -0800 (PST)
MIME-Version: 1.0
References: <20241031194258.246417-1-lsandova@redhat.com>
 <20241031194258.246417-15-lsandova@redhat.com>
 <CAEg-Je-NpVoA3RMLPu6ZB2GRsnfhEvUY+oC6vmtpkB7kU_4oBw@mail.gmail.com>
In-Reply-To: <CAEg-Je-NpVoA3RMLPu6ZB2GRsnfhEvUY+oC6vmtpkB7kU_4oBw@mail.gmail.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Mon, 4 Nov 2024 10:24:50 -0600
Message-ID: <CACF7NTh1+k+4+FNrCRL1WjCHM3Y3Ho8EgzVWGbrvBuB6Nj4DfQ@mail.gmail.com>
Subject: Re: [PATCH v1 14/15] grub-install: install on EFI if forced
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.34,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============3806704784590207101=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3806704784590207101==
Content-Type: multipart/alternative; boundary="000000000000f10506062618b92b"

--000000000000f10506062618b92b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 3, 2024 at 7:09=E2=80=AFPM Neal Gompa <ngompa13@gmail.com> wrot=
e:

> On Thu, Oct 31, 2024 at 3:43=E2=80=AFPM Leo Sandoval <lsandova@redhat.com=
> wrote:
> >
> > From: Marta Lewandowska <mlewando@redhat.com>
> >
> > UEFI Secure Boot requires signed grub binaries to work, so grub-
> > install should not be used. However, users who have Secure Boot
> > disabled and wish to use the command should not be prevented from
> > doing so if they invoke --force.
> >
> > fixes bz#1917213 / bz#2240994
> >
> > Signed-off-by: Marta Lewandowska <mlewando@redhat.com>
> > ---
> >  util/grub-install.c | 38 +++++++++++++++++++-------------------
> >  1 file changed, 19 insertions(+), 19 deletions(-)
> >
> > diff --git a/util/grub-install.c b/util/grub-install.c
> > index ee61b042b..b924c2d34 100644
> > --- a/util/grub-install.c
> > +++ b/util/grub-install.c
> > @@ -910,25 +910,6 @@ main (int argc, char *argv[])
> >
> >    platform =3D grub_install_get_target (grub_install_source_directory)=
;
> >
> > -  switch (platform)
> > -    {
> > -    case GRUB_INSTALL_PLATFORM_ARM_EFI:
> > -    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_I386_EFI:
> > -    case GRUB_INSTALL_PLATFORM_IA64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_LOONGARCH64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_RISCV32_EFI:
> > -    case GRUB_INSTALL_PLATFORM_RISCV64_EFI:
> > -    case GRUB_INSTALL_PLATFORM_X86_64_EFI:
> > -      is_efi =3D 1;
> > -      grub_util_error (_("this utility cannot be used for EFI platform=
s"
> > -                         " because it does not support UEFI Secure
> Boot"));
> > -      break;
> > -    default:
> > -      is_efi =3D 0;
> > -      break;
> > -    }
> > -
> >    {
> >      char *platname =3D grub_install_get_platform_name (platform);
> >      fprintf (stderr, _("Installing for %s platform.\n"), platname);
> > @@ -1045,6 +1026,22 @@ main (int argc, char *argv[])
> >
> >    switch (platform)
> >      {
> > +    case GRUB_INSTALL_PLATFORM_ARM_EFI:
> > +    case GRUB_INSTALL_PLATFORM_ARM64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_I386_EFI:
> > +    case GRUB_INSTALL_PLATFORM_IA64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_LOONGARCH64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_RISCV32_EFI:
> > +    case GRUB_INSTALL_PLATFORM_RISCV64_EFI:
> > +    case GRUB_INSTALL_PLATFORM_X86_64_EFI:
> > +      is_efi =3D 1;
> > +      if (!force)
> > +        grub_util_error (_("This utility should not be used for EFI
> platforms"
> > +                          " because it does not support UEFI Secure
> Boot."
> > +                          " If you really wish to proceed, invoke the
> --force"
> > +                          " option.\nMake sure Secure Boot is disabled
> before"
> > +                          " proceeding"));
> > +      break;
> >      case GRUB_INSTALL_PLATFORM_I386_IEEE1275:
> >      case GRUB_INSTALL_PLATFORM_POWERPC_IEEE1275:
> >  #ifdef __linux__
> > @@ -1053,6 +1050,9 @@ main (int argc, char *argv[])
> >          try_open ("/dev/nvram");
> >  #endif
> >        break;
> > +      /* pacify warning.  */
> > +    case GRUB_INSTALL_PLATFORM_MAX:
> > +      break;
> >      default:
> >        break;
> >      }
> > --
> > 2.46.2
> >
>
> This should be merged with the patch that breaks grub-install for EFI
> and re-sent as one *new* patch. It's not okay to break it and then fix
> it in the same patch series, since we don't want broken functionality
> in a commit applied to git.
>

Partially agree with you and also thought about it, however this is a new
feature  where a new parameter is included, so at the end I decided to
leave both and keep the authorship. Based on the above, I will also drop
this one from the series and the reason is that this patch is based on a
previous patch that is broken.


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
>

--000000000000f10506062618b92b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 3, 2024 at 7:09=E2=80=AFP=
M Neal Gompa &lt;<a href=3D"mailto:ngompa13@gmail.com">ngompa13@gmail.com</=
a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0p=
x 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On=
 Thu, Oct 31, 2024 at 3:43=E2=80=AFPM Leo Sandoval &lt;<a href=3D"mailto:ls=
andova@redhat.com" target=3D"_blank">lsandova@redhat.com</a>&gt; wrote:<br>
&gt;<br>
&gt; From: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat.com" tar=
get=3D"_blank">mlewando@redhat.com</a>&gt;<br>
&gt;<br>
&gt; UEFI Secure Boot requires signed grub binaries to work, so grub-<br>
&gt; install should not be used. However, users who have Secure Boot<br>
&gt; disabled and wish to use the command should not be prevented from<br>
&gt; doing so if they invoke --force.<br>
&gt;<br>
&gt; fixes bz#1917213 / bz#2240994<br>
&gt;<br>
&gt; Signed-off-by: Marta Lewandowska &lt;<a href=3D"mailto:mlewando@redhat=
.com" target=3D"_blank">mlewando@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 util/grub-install.c | 38 +++++++++++++++++++-------------------<=
br>
&gt;=C2=A0 1 file changed, 19 insertions(+), 19 deletions(-)<br>
&gt;<br>
&gt; diff --git a/util/grub-install.c b/util/grub-install.c<br>
&gt; index ee61b042b..b924c2d34 100644<br>
&gt; --- a/util/grub-install.c<br>
&gt; +++ b/util/grub-install.c<br>
&gt; @@ -910,25 +910,6 @@ main (int argc, char *argv[])<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 platform =3D grub_install_get_target (grub_install_source=
_directory);<br>
&gt;<br>
&gt; -=C2=A0 switch (platform)<br>
&gt; -=C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_ARM_EFI:<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_ARM64_EFI:<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_I386_EFI:<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_IA64_EFI:<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_LOONGARCH64_EFI:<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_RISCV32_EFI:<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_RISCV64_EFI:<br>
&gt; -=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_X86_64_EFI:<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 is_efi =3D 1;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 grub_util_error (_(&quot;this utility cannot be =
used for EFI platforms&quot;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0&quot; because it does not support UEFI Secure Boot&qu=
ot;));<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; -=C2=A0 =C2=A0 default:<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 is_efi =3D 0;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; -=C2=A0 =C2=A0 }<br>
&gt; -<br>
&gt;=C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 char *platname =3D grub_install_get_platform_name =
(platform);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 fprintf (stderr, _(&quot;Installing for %s platfor=
m.\n&quot;), platname);<br>
&gt; @@ -1045,6 +1026,22 @@ main (int argc, char *argv[])<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 switch (platform)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_ARM_EFI:<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_ARM64_EFI:<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_I386_EFI:<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_IA64_EFI:<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_LOONGARCH64_EFI:<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_RISCV32_EFI:<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_RISCV64_EFI:<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_X86_64_EFI:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 is_efi =3D 1;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!force)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (_(&quot;This utility sho=
uld not be used for EFI platforms&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &quot; because it does not support UEFI Secure Boot.&=
quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &quot; If you really wish to proceed, invoke the --fo=
rce&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &quot; option.\nMake sure Secure Boot is disabled bef=
ore&quot;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &quot; proceeding&quot;));<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_I386_IEEE1275:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_POWERPC_IEEE1275:<br>
&gt;=C2=A0 #ifdef __linux__<br>
&gt; @@ -1053,6 +1050,9 @@ main (int argc, char *argv[])<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 try_open (&quot;/dev/nvram&quot;);<b=
r>
&gt;=C2=A0 #endif<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /* pacify warning.=C2=A0 */<br>
&gt; +=C2=A0 =C2=A0 case GRUB_INSTALL_PLATFORM_MAX:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 default:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt; --<br>
&gt; 2.46.2<br>
&gt;<br>
<br>
This should be merged with the patch that breaks grub-install for EFI<br>
and re-sent as one *new* patch. It&#39;s not okay to break it and then fix<=
br>
it in the same patch series, since we don&#39;t want broken functionality<b=
r>
in a commit applied to git.<br></blockquote><div><br></div><div>Partially a=
gree with you and also thought about it, however this is a new feature=C2=
=A0 where a new parameter is included, so at the end I decided to leave bot=
h and keep=C2=A0the authorship. Based on the above, I will also drop this o=
ne from the series and the reason is that this patch is based on a previous=
 patch that is broken.</div><div>=C2=A0</div><blockquote class=3D"gmail_quo=
te" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204=
);padding-left:1ex">
<br>
<br>
<br>
-- <br>
=E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=EF=
=BC=81/ Always, there&#39;s only one truth!<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000f10506062618b92b--



--===============3806704784590207101==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3806704784590207101==--


