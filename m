Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1EB4DFD530A
	for <grub-devel@archiver.kernel.org>; Fri, 27 Feb 2026 19:47:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vw3nJ-0005W4-Nr; Fri, 27 Feb 2026 14:46:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1vw3n8-0005S1-0N
 for grub-devel@gnu.org; Fri, 27 Feb 2026 14:46:30 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1vw3n5-0005qb-6a
 for grub-devel@gnu.org; Fri, 27 Feb 2026 14:46:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1772221581;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=hNKGXZ/VOREsiraH/3UZAOOC+a55sY8/TOGtjm4TRKs=;
 b=bgahl5kj6TL6sBvq7jDaMQM0DPnN01IXRO5AmUA67Py1p3VMLMtYJ/kWCnUFnL4ffwxYva
 P8eW3NwrnPIWBYdMoDWdNhCOQ59Q+r/2NuzZb2hetmRFztW0Ce4PLiAtSNNU6+b4Wkr+FR
 aU4KMFulhrjzuZWWDzHheB0qwVvKkd4=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-564-15u5FsdjNUCcYvRit3BzYg-1; Fri, 27 Feb 2026 14:45:01 -0500
X-MC-Unique: 15u5FsdjNUCcYvRit3BzYg-1
X-Mimecast-MFC-AGG-ID: 15u5FsdjNUCcYvRit3BzYg_1772221501
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-89718626897so285860266d6.1
 for <grub-devel@gnu.org>; Fri, 27 Feb 2026 11:45:01 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1772221501; x=1772826301;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=hNKGXZ/VOREsiraH/3UZAOOC+a55sY8/TOGtjm4TRKs=;
 b=AiO6bu/yO2NB1vlQAsDgLZ4b6EO7HVBwwRey6AVHMhkCQtXVY2zR76Ibd8TF6/9nrj
 TX1f73aXpfzMZqveHyEIM1mM2412zH4w45SiS8ppsFNby/QEMETqS9KSzHmyF0ulSf4l
 n/NAjd9nFZ/ov6/K2nu8K5WBN6Nqnzf8V8to8IC+AG+pj59KPdvpO3DWvZ90qluCtneb
 2gezDdUJNTPA4x8aaOleGumb5ajXB3thyltXu6VN1Fb2UNTFtI8LfN1GkDS34GWNGKeO
 BGDMDy93GzZtkAXbi+LUrCWJcMyzszUw1PUZizc++rUnp5y14MhNWps2H7RGAy8KheLH
 SDhQ==
X-Forwarded-Encrypted: i=1;
 AJvYcCWpJZHNCb9J+MshGi6DnB6JLJyfRSzywzYvkdp5J2W/LOJgcPF7c3mnDN23fRXRyjeBomzmFmbP9g0j@gnu.org
X-Gm-Message-State: AOJu0Yw81noQVkNScE5JqmLhaGwaVO0joo0e1QwQnLFoR+8/p5ypbrHs
 aEojBY11tRVdRbKKrHaah+WbTKMRAVrX21j2N90TiJDBTs1+baZjmIPw+Xs7vHkG7DERcRAPTTW
 dzlzPN2uRh/TlaKCk74NCkZyqyW7C0+fzzapck1nQu7o1J+xqlkvT9EySeMtUXWLaMJz8ILp37w
 F2O/BefJSgDIX84ytAg5f8CYq/BjY=
X-Gm-Gg: ATEYQzyXVFkw22Ca5gLHm2a6ZttUWjoy2ChJzQURwAg3sdm6Cps4I100ekg0WF1g3sU
 vTf8gaGHlAKcoOodCO2Nqlw5UZmNiBNauZOilxobmo9PCOe9nAs2/NMoNTrZqBFnGJIxFzcte35
 MnDZR8TTJkobHZAuZH4briDoJUmVhsd9AvuxJ++KR0HpxZMrbyA+SX8pKAmIwna+eYOYrqJQsnE
 4bCr109
X-Received: by 2002:ad4:5d4b:0:b0:899:b42f:9de8 with SMTP id
 6a1803df08f44-899d1dde739mr61897326d6.27.1772221501242; 
 Fri, 27 Feb 2026 11:45:01 -0800 (PST)
X-Received: by 2002:ad4:5d4b:0:b0:899:b42f:9de8 with SMTP id
 6a1803df08f44-899d1dde739mr61896906d6.27.1772221500826; Fri, 27 Feb 2026
 11:45:00 -0800 (PST)
MIME-Version: 1.0
References: <CAEg-Je-f=LSXBnVJjBUKBHp+Zph5D0U9o-QYdROGG=EkTu_akw@mail.gmail.com>
In-Reply-To: <CAEg-Je-f=LSXBnVJjBUKBHp+Zph5D0U9o-QYdROGG=EkTu_akw@mail.gmail.com>
Date: Fri, 27 Feb 2026 13:44:49 -0600
X-Gm-Features: AaiRm51kU91zIgqNbExqBGzjdG8p_Ru4cHni390AyrSoY_eDjDfXlcLGS3gw96Q
Message-ID: <CACF7NTjTo=MJSe0hCGSHE65EL96VKQ99dq-4--o8UTop8i7OXA@mail.gmail.com>
Subject: Re: "efi" command support in blscfg?
To: Neal Gompa <ngompa13@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: NnKFY-ta6E4hUv8zSK69VfXbg0WwQdxcn37KUq9L3RI_1772221501
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -9
X-Spam_score: -1.0
X-Spam_bar: -
X-Spam_report: (-1.0 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.706,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.401, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>, Alec Brown <alec.r.brown@oracle.com>,
 Marta Lewandoska <mlewando@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============4207723077846866483=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============4207723077846866483==
Content-Type: multipart/alternative; boundary="000000000000053677064bd3794b"

--000000000000053677064bd3794b
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Neal,


On Fri, Feb 27, 2026 at 6:00=E2=80=AFAM Neal Gompa <ngompa13@gmail.com> wro=
te:

> Hey folks,
>
> I was wondering if there were plans to implement support for the "efi"
> command in the blscfg/blsuki module? For some reason I had thought
> this was implemented when the blscfg module was extended to support
> UKIs, but upon re-review, it isn't actually there.
>

The name of the command is 'uki', can you give it a try?


Just make sure that the UKI file(s) is present /boot/efi/EFI/Linux, which
is what uki cmd looks by default but you can set other paths with the
--path arg.


grub> uki --help
Usage: uki [-p|--path] DIR [-f|--enable-fallback] [-d|--show-default]
[-n|--show-non-default] [-e|--entry] FILE
Import Unified Kernel Images

-p, --path=3DDIR          Specify path to find UKI entries.
-f, --enable-fallback   Fallback to the default BLS path if --path fails to
find UKI entries.
-d, --show-default      Allow the default UKI entry to be added to the GRUB
menu.
-n, --show-non-default  Allow the non-default UKI entries to be added to th=
e
GRUB menu.
-e, --entry=3DFILE        Allow specificUKII entries to be added to the GRU=
B
menu.
-h, --help              Display this help and exit.
-u, --usage             Display the usage of this command and exit.
grub>


>
> It would be useful to have this for being able to offer drop-in files
> to chainload things like memtest86+ or other EFI utilities from GRUB.
> Or even chainload another boot manager (for e.g. Windows/ReactOS or
> something else odd).
>

Right, those are all good scenarios.


>
> Thanks in advance and best regards!
>
> --
> =E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=
=EF=BC=81/ Always, there's only one truth!
>
>

--000000000000053677064bd3794b
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">Hi Neal,<div><br></div></div><br><div cla=
ss=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_at=
tr">On Fri, Feb 27, 2026 at 6:00=E2=80=AFAM Neal Gompa &lt;<a href=3D"mailt=
o:ngompa13@gmail.com">ngompa13@gmail.com</a>&gt; wrote:<br></div><blockquot=
e class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px s=
olid rgb(204,204,204);padding-left:1ex">Hey folks,<br>
<br>
I was wondering if there were plans to implement support for the &quot;efi&=
quot;<br>
command in the blscfg/blsuki module? For some reason I had thought<br>
this was implemented when the blscfg module was extended to support<br>
UKIs, but upon re-review, it isn&#39;t actually there.<br></blockquote><div=
><br></div><div><div>The name of the command is &#39;uki&#39;, can you give=
 it a try?</div><div><br></div><div><br></div><div>Just make sure that the =
UKI file(s) is present /boot/efi/EFI/Linux, which is what uki cmd looks by =
default but you can set other paths with the --path arg.</div></div><div><b=
r></div><div><br></div><div>grub&gt; uki --help <br>Usage: uki [-p|--path] =
DIR [-f|--enable-fallback] [-d|--show-default]<br>[-n|--show-non-default] [=
-e|--entry] FILE<br>Import Unified Kernel Images<br><br>-p, --path=3DDIR =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0Specify path to find UKI entries.<br>-f, =
--enable-fallback =C2=A0 Fallback to the default BLS path if --path fails t=
o<br>find UKI entries.<br>-d, --show-default =C2=A0 =C2=A0 =C2=A0Allow the =
default UKI entry to be added to the GRUB<br>menu.<br>-n, --show-non-defaul=
t =C2=A0Allow the non-default UKI entries to be added to the<br>GRUB menu.<=
br>-e, --entry=3DFILE =C2=A0 =C2=A0 =C2=A0 =C2=A0Allow specificUKII entries=
 to be added to the GRUB<br>menu.<br>-h, --help =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0Display this help and exit.<br>-u, --usage =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Display the usage of this command and exit.=
<br>grub&gt;=C2=A0</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">
<br>
It would be useful to have this for being able to offer drop-in files<br>
to chainload things like memtest86+ or other EFI utilities from GRUB.<br>
Or even chainload another boot manager (for e.g. Windows/ReactOS or<br>
something else odd).<br></blockquote><div><br></div><div>Right, those are a=
ll good scenarios.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" =
style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pa=
dding-left:1ex">
<br>
Thanks in advance and best regards!<br>
<br>
-- <br>
=E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=EF=
=BC=81/ Always, there&#39;s only one truth!<br>
<br>
</blockquote></div></div>

--000000000000053677064bd3794b--



--===============4207723077846866483==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4207723077846866483==--


