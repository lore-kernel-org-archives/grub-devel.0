Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D8DDFCCFA13
	for <grub-devel@archiver.kernel.org>; Thu,  6 Nov 2025 21:04:06 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vH78u-0007UI-Gb; Thu, 06 Nov 2025 16:03:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vH78t-0007UA-AF
 for grub-devel@gnu.org; Thu, 06 Nov 2025 16:03:39 -0500
Received: from mail-ed1-x532.google.com ([2a00:1450:4864:20::532])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1vH78r-0007Gw-HW
 for grub-devel@gnu.org; Thu, 06 Nov 2025 16:03:39 -0500
Received: by mail-ed1-x532.google.com with SMTP id
 4fb4d7f45d1cf-640e9a53ff6so140079a12.0
 for <grub-devel@gnu.org>; Thu, 06 Nov 2025 13:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1762463016; x=1763067816; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=LS6xLtluBJOZQ6bA1eSwiSdM/GT+s096CZJsXOEnKDY=;
 b=YqznXNGwWBsMyw1uauXDmpVJXBgSPDUcUuaZ9E93KOeyCkZxRXoC7lEso3mphhkGM8
 g9KpbXgTfJcVdfvpw7cyp8hdXHF8iKZRVtZpfeExr+sRJC5YniquU7vitVYQFwUfva2k
 dWupxsUW69WsqaqcP0hIpI7O3kI/lI/5V77tPtgCa1NP6fY7dqpl3N+9d3qBEojyojJZ
 1R9+2Rd541p1Db7SNyFco9YH0ZtNC2yW3+4YB2vKDBadLSB3+hfF2RFpWo4kwL1JgNil
 FHrKNacOUnDXe299FHrz9ge8bLFcTU3IWLYwBDvfYUpASyFszRQ6bYPfvaY8nxEDbi4u
 lY5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1762463016; x=1763067816;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=LS6xLtluBJOZQ6bA1eSwiSdM/GT+s096CZJsXOEnKDY=;
 b=jkDv2XivelX9pBlJui/VfhEdl6VOzLev2TWKo4JFr5QFS7TJ0vqGyrP4JbrJKmm0VV
 b8Tqao928k1Shv/LWyfAGJoGd41Ty+R5sQOXLFIVdhv7KF0NlgDm8OWpaW3O0oJqHf2U
 ReXlPOJg3m3IRKyMYwy7ZelA5k8ncRfzN6s+/n33QY07Vs+rwSmv+0BKYv7+TejabLIi
 XXiBYdXixasNBkmgWkYr6+gmbPMgFDPXhQMhcWg+SiSvo3BS8uPilQUg+Y/4dxIz733x
 0C8HE+5/DiHnVJOU4Ek3MFWHstrFz9SBjTVC9egGVehWPrDRPXM8J6sTCB5KsEJ8VJSp
 c6aA==
X-Gm-Message-State: AOJu0Yw+LzmJByMMwOAlVgdNBWwvcZfEEzZYtoooowOEi3wql5ofHySY
 tv4IqmI+MD5cQTlTUnr0k186MMDm4YC0m5jPLIPVhk6elNzNrEYp5q+2twS7uzGD+NxLuJMuCI8
 ebAFCWWuma//O4r6NwqcjrntKDlokJsvPea6a
X-Gm-Gg: ASbGncu3SIyR+tjmOpP0+n/sohCswa+4+VqaPMcl4WYw/Dn5/6PXZ5ocZh8Wc/95dWf
 p0MC4ZkD1d4IZFlqUI7Vsws2zz/Ufzv451HVc+4h5+RiDPMkwWS1G/qw8EHUOyDwcUlURZZx5eT
 aqw1DMP89ZToWpeTnmIfFacOMUf3uik59WkGiJW5L2kM02zfJs9gdwJK5TDlKqiZeZQaVeLZKyX
 i/ziWNFKIpEskNbH5xRikyx/AbLuna4AWwEVP/YoLu+hklcmuxnYRyYHsqS
X-Google-Smtp-Source: AGHT+IGUTIBubu5O5iZW88dBXrJz2Q/tBAxwmmJcfFYEQLW8mmsv4miHB5icbwEWBN76ZE6bwwP2vb9lcG172el4Sis=
X-Received: by 2002:a17:907:6eaa:b0:b6d:76a9:e7de with SMTP id
 a640c23a62f3a-b72c08dca22mr71512666b.8.1762463015557; Thu, 06 Nov 2025
 13:03:35 -0800 (PST)
MIME-Version: 1.0
References: <20250907134041.2313-1-adhamilt@gmail.com>
 <20251106132119.4zpwqzfades662ee@tomti.i.net-space.pl>
 <20251106202913.cq5i4l6ft55qh7p3@tomti.i.net-space.pl>
In-Reply-To: <20251106202913.cq5i4l6ft55qh7p3@tomti.i.net-space.pl>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 6 Nov 2025 15:03:24 -0600
X-Gm-Features: AWmQ_bmS8A0BDDmvDNtbq7Lbox7QRc27b_KZzjPuuRmkFL6mFiaT2tcEikaNGec
Message-ID: <CA+04=DaO4Muz2aTzg-it_DxDWGi-p722vxVhZfDPJuzmoeEkrg@mail.gmail.com>
Subject: Re: [PATCH] docs: Add Security Hardening Suggestions
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::532;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x532.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============7861040973358660664=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7861040973358660664==
Content-Type: multipart/alternative; boundary="000000000000f8dd4c0642f365c6"

--000000000000f8dd4c0642f365c6
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Yes, will do!

On Thu, Nov 6, 2025 at 2:29=E2=80=AFPM Daniel Kiper <dkiper@net-space.pl> w=
rote:

> On Thu, Nov 06, 2025 at 02:21:19PM +0100, Daniel Kiper wrote:
> > On Sun, Sep 07, 2025 at 08:40:41AM -0500, Andrew Hamilton wrote:
> > > Add some suggestions to the security section on maximizing the
> > > security hardening of GRUB.
> > >
> > > Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
> > > ---
> > >  docs/grub.texi | 45 +++++++++++++++++++++++++++++++++++++++++++++
> > >  1 file changed, 45 insertions(+)
> > >
> > > diff --git a/docs/grub.texi b/docs/grub.texi
> > > index 34b3484dc..55170e589 100644
> > > --- a/docs/grub.texi
> > > +++ b/docs/grub.texi
> > > @@ -8675,6 +8675,7 @@ environment variables and commands are listed i=
n
> the same order.
> > >  * Measured Boot::                    Measuring boot components
> > >  * Lockdown::                         Lockdown when booting on a
> secure setup
> > >  * TPM2 key protector::               Managing disk key with TPM2 key
> protector
> > > +* Hardening::                        Configuration and customization
> to maximize security
> > >  @end menu
> > >
> > >  @node Authentication and authorisation
> > > @@ -9363,6 +9364,50 @@ which increases the risk of password leakage
> during the process. Moreover, the
> > >  superuser list must be well maintained, and the password used cannot
> be
> > >  synchronized with LUKS key rotation.
> > >
> > > +@node Hardening
> > > +@section Hardening
> > > +
> > > +Security hardening involves additional / optional configuration and
> > > +customization steps to GRUB to maximize security. The extent to whic=
h
> > > +hardening can be accomplished depends on the threats attempting to b=
e
> > > +mitigated for a given system / device, the device architecture, and
> number
> > > +of GRUB features required. The following is a listing of hardening
> steps which
> > > +may be considered:
> > > +
> > > +@itemize
> > > +@item (EFI Only) Enable secure boot to enable lockdown mode. This
> will limit
> > > +the attack surface of GRUB by limiting the commands and file systems
> > > +supported. (@pxref{Lockdown})
> > > +@item (EFI Only) No-Execute capability of memory segments will be
> configured
> > > +by GRUB as indicated by the UEFI. This makes some classes of
> vulnerabilities
> > > +more difficult by providing support for marking memory as either
> writable or
> >
> > s/difficult/difficult to exploit/
> >
> > I will fix this for you.
> >
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>
> Well, the patch does not apply on latest master. May I ask you to rebase
> the patch on top of it?
>
> Daniel
>

--000000000000f8dd4c0642f365c6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Yes, will do!</div><div><br><div class=3D"gmail_quote gma=
il_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Nov 6, 20=
25 at 2:29=E2=80=AFPM Daniel Kiper &lt;<a href=3D"mailto:dkiper@net-space.p=
l">dkiper@net-space.pl</a>&gt; wrote:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">On Thu, Nov 06, 2025 at 02:21:19PM +0100, Daniel Kiper wrote:<br>
&gt; On Sun, Sep 07, 2025 at 08:40:41AM -0500, Andrew Hamilton wrote:<br>
&gt; &gt; Add some suggestions to the security section on maximizing the<br=
>
&gt; &gt; security hardening of GRUB.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gma=
il.com" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 docs/grub.texi | 45 +++++++++++++++++++++++++++++++++++++++=
++++++<br>
&gt; &gt;=C2=A0 1 file changed, 45 insertions(+)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/docs/grub.texi b/docs/grub.texi<br>
&gt; &gt; index 34b3484dc..55170e589 100644<br>
&gt; &gt; --- a/docs/grub.texi<br>
&gt; &gt; +++ b/docs/grub.texi<br>
&gt; &gt; @@ -8675,6 +8675,7 @@ environment variables and commands are list=
ed in the same order.<br>
&gt; &gt;=C2=A0 * Measured Boot::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Measuring boot components<br>
&gt; &gt;=C2=A0 * Lockdown::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Lockdown when booting on a sec=
ure setup<br>
&gt; &gt;=C2=A0 * TPM2 key protector::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0Managing disk key with TPM2 key protector<br>
&gt; &gt; +* Hardening::=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Configuration and customization to maxim=
ize security<br>
&gt; &gt;=C2=A0 @end menu<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 @node Authentication and authorisation<br>
&gt; &gt; @@ -9363,6 +9364,50 @@ which increases the risk of password leaka=
ge during the process. Moreover, the<br>
&gt; &gt;=C2=A0 superuser list must be well maintained, and the password us=
ed cannot be<br>
&gt; &gt;=C2=A0 synchronized with LUKS key rotation.<br>
&gt; &gt;<br>
&gt; &gt; +@node Hardening<br>
&gt; &gt; +@section Hardening<br>
&gt; &gt; +<br>
&gt; &gt; +Security hardening involves additional / optional configuration =
and<br>
&gt; &gt; +customization steps to GRUB to maximize security. The extent to =
which<br>
&gt; &gt; +hardening can be accomplished depends on the threats attempting =
to be<br>
&gt; &gt; +mitigated for a given system / device, the device architecture, =
and number<br>
&gt; &gt; +of GRUB features required. The following is a listing of hardeni=
ng steps which<br>
&gt; &gt; +may be considered:<br>
&gt; &gt; +<br>
&gt; &gt; +@itemize<br>
&gt; &gt; +@item (EFI Only) Enable secure boot to enable lockdown mode. Thi=
s will limit<br>
&gt; &gt; +the attack surface of GRUB by limiting the commands and file sys=
tems<br>
&gt; &gt; +supported. (@pxref{Lockdown})<br>
&gt; &gt; +@item (EFI Only) No-Execute capability of memory segments will b=
e configured<br>
&gt; &gt; +by GRUB as indicated by the UEFI. This makes some classes of vul=
nerabilities<br>
&gt; &gt; +more difficult by providing support for marking memory as either=
 writable or<br>
&gt;<br>
&gt; s/difficult/difficult to exploit/<br>
&gt;<br>
&gt; I will fix this for you.<br>
&gt;<br>
&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.co=
m" target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
<br>
Well, the patch does not apply on latest master. May I ask you to rebase<br=
>
the patch on top of it?<br>
<br>
Daniel<br>
</blockquote></div></div>

--000000000000f8dd4c0642f365c6--


--===============7861040973358660664==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7861040973358660664==--

