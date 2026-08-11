Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3E3C0C5AC67
	for <grub-devel@archiver.kernel.org>; Tue, 11 Aug 2026 21:13:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1wttmE-0001BK-FK; Tue, 11 Aug 2026 17:12:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wttmD-0001At-AG
 for grub-devel@gnu.org; Tue, 11 Aug 2026 17:12:49 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1wttmB-0002sO-8N
 for grub-devel@gnu.org; Tue, 11 Aug 2026 17:12:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1786482764;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Cgcj270j2+L/TPk6l89YpP0qHNbN34Z0ic44s6CQm9Q=;
 b=WQSMk1hp6HIf5+ETIHibB8chvCCMIqy8HxVeAK9fhJ8r7WPDt7YbB8s8GS/YQK1q+hcO0k
 gtYaLs4dPWf3AFN0+hGywuuyd3kdXqIqNbEyKrzYDpUzOdmuORz9PhqwBgfCd+y+m3comp
 /AV1YaYxFEBjKAzqB2+ytW5iybjXlxk=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-631-uxECmvMVP2KKsvG48g_W3w-1; Tue, 11 Aug 2026 17:12:33 -0400
X-MC-Unique: uxECmvMVP2KKsvG48g_W3w-1
X-Mimecast-MFC-AGG-ID: uxECmvMVP2KKsvG48g_W3w_1786482753
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-8ef8249f871so2896076d6.0
 for <grub-devel@gnu.org>; Tue, 11 Aug 2026 14:12:33 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1786482753; x=1787087553;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=Cgcj270j2+L/TPk6l89YpP0qHNbN34Z0ic44s6CQm9Q=;
 b=OeIeBKptZDQ8YIakkrORuf8V6vRrJAdKHvUu7oFybLRFrOxIIwPcnnINUd9YnGjdIC
 tI5fn2Kdio84z3s+tq8tQCeAgP51o5n5eN4yJchb/+u9FLiB1Hdi7TiqIf5nijoYo5YR
 cPig/iXzBK8tnhB6tAdcPMjBir13ZIOyRnkVqhbrTIluH61m9PJxV6CQCQpNcQuiHi3L
 8kFSy3Pu6MlkI43MTqZeioIUPmjNRtVGZIqKSuu7qOYE7dj44uMfpI1LW+lEY2ws7XB3
 B1NfgycX2XS6jnXZTheZ+fyC7RvTvcY8lBGNwOsyl0MbYqzfepVH78wMq0ZK/wrB2yjf
 Gq8g==
X-Gm-Message-State: AOJu0YyRjbTPQ+L6Q64Hv7vwESY/izJTgs8yQ3NgvSasbAOTLO7Qt39d
 +VCeT+Q+n/BILw40Vs5c1i4aBJDwORbkrKbDBeWT1ENDUmP8mfq3mBGORggu4h3JH6d2VECAcPu
 qFHbFDC1rilPjlEW7cDM5RCq1TedogU1G7WivBxQkl5QwLOZ/A/bjIxYLDX06pIBR5CtcTTs886
 RS0gdbVYWUPhMruPiazvluxLGO47dOHyT/KwJwUg==
X-Gm-Gg: AR+sD105K/wfKxyAAveociEwlfgBP59nJVP2tFUnfIMeRDQws86QE/PzaDUieIAkQR1
 6Lj4oBfET7wh1+NmOO+QGUfWdL+86HakA4+wMQYuKjmCSaqSJwmdvSyyh1qTzplVKekFYr2RhDg
 /ivOeBFk42UBdwyFgvLOJZ/FHXwEXISj9YRqvTKevhAppe5tn80raC5xM2/gF6yXwduD53xtqxf
 H9FtyX66bPKqjOq8xT3aGHGFAJED5r3++JC6Gy8+k9ILwzQyUoEAWM5Wt7n6g==
X-Received: by 2002:a0c:f40e:0:b0:908:951f:41f with SMTP id
 6a1803df08f44-90a6ff47f99mr226336d6.13.1786482752702; 
 Tue, 11 Aug 2026 14:12:32 -0700 (PDT)
X-Received: by 2002:a0c:f40e:0:b0:908:951f:41f with SMTP id
 6a1803df08f44-90a6ff47f99mr225886d6.13.1786482752258; Tue, 11 Aug 2026
 14:12:32 -0700 (PDT)
MIME-Version: 1.0
References: <anqhaAq4ITWnZGRH@fw13.lan> <2142111.0S5aU1g85B@debian-ei>
 <1957669.R1toDxpfAE@debian-ei> <20260811162645.GF1495695@tack.einval.com>
 <CAJ0EP41FcwerF7S=V3yzH1ymVM2S_RRY8QZYQ7KsOETJUjDYRg@mail.gmail.com>
In-Reply-To: <CAJ0EP41FcwerF7S=V3yzH1ymVM2S_RRY8QZYQ7KsOETJUjDYRg@mail.gmail.com>
Date: Tue, 11 Aug 2026 15:12:19 -0600
X-Gm-Features: AUfX_mywwkTlMbCSSxl-9wl-ojYVleoI7QEtOjjbBDNPHOzcFwHJQ_Iy9YcQftM
Message-ID: <CACF7NTgHa__HxaDgR_3YFhgqAVnjUNWbERqr2gTUDKz6D0ahXw@mail.gmail.com>
Subject: Re: Bug#1144079: Mismerge of CVE-2025-13151
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 9O7-NBAkow2JuZsZWPP3lJiy31t1r-794JBNgNhHpTY_1786482753
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.102,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Cc: Leo Sandoval <lsandova@redhat.com>, Bastien Roucaries <rouca@debian.org>,
 1144079@bugs.debian.org, Carlos Henrique Lima Melara <charles@debian.org>,
 Debian Security Team <team@security.debian.org>,
 Gajendra Nath Soren <gajendranath025@gmail.com>, tagrain@gmail.com
Content-Type: multipart/mixed; boundary="===============1672367844234461754=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1672367844234461754==
Content-Type: multipart/alternative; boundary="000000000000d8a52a0658cbed02"

--000000000000d8a52a0658cbed02
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

+ Thomas Grainger

Thanks Mike for reporting it.

In resume, there is a MR which would solve this
https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/177

Thomas, correct me if I am wrong?


On Tue, Aug 11, 2026 at 2:56=E2=80=AFPM Mike Gilbert <floppym@gentoo.org> w=
rote:

> On Tue, Aug 11, 2026 at 12:26=E2=80=AFPM Steve McIntyre <steve@einval.com=
> wrote:
> >
> > Adding the GRUB upstream development list on this too; the information
> > is already public in the Debian BTS so there's no point trying to keep
> > thie embargoed.
> >
> > On Tue, Aug 11, 2026 at 10:20:10AM +0200, Bastien Roucaries wrote:
> > >Le mardi 11 ao=C3=BBt 2026, 06:19:06 heure d=E2=80=99=C3=A9t=C3=A9 d=
=E2=80=99Europe centrale Carlos
> Henrique Lima Melara a =C3=A9crit :
> > >> Control: found -1 2.14~git20250718.0e36779-1
> > >>
> > >> Hi,
> > >>
> > >> On Mon, Aug 10, 2026 at 09:50:59PM +0200, Bastien Roucaries wrote:
> > >> >
> > >> > CVE-2025-13151 (libtasn1 - off-by-one in asn1_expand_octet_string,
> fixed in
> > >> > 4.20.0)
> > >> >
> > >> > The fix changes:
> > >> >   char name[2 * ASN1_MAX_NAME_SIZE + 1]
> > >> >
> > >> >  to:
> > >> >    char name[2 * ASN1_MAX_NAME_SIZE + 2]
> > >> >
> > >> > This applies to two functions: asn1_expand_any_defined_by and
> > >> > asn1_expand_octet_string.
> > >> >
> > >> > Grub2 vendor libtasn1 internally and show a partial fix -
> > >> > asn1_expand_any_defined_by has been updated (+ 2 present) but
> > >> > asn1_expand_octet_string still carries the vulnerable version (+ 1=
):
> > >> >    - grub2 (grub-core/lib/libtasn1/lib/decoding.c)
> > >> >         asn1_expand_any_defined_by: patched
> > >> >      asn1_expand_octet_string: VULNERABLE
> > >> >      Note: grub2 carries two separate embedded copies (libtasn1 an=
d
> > >> >  libtasn1-grub)
> > >> >
> > >> > Thanks to Gajendra Nath Soren
> > >>
> > >> This embedded copy was added in 9a26abbc368 (grub-2.14-rc1), so it
> only
> > >> (possibly) affects forky/sid.
> > >
> > >Can we report upstream ?
> > >
> > >rouca
> > >>
> > >> Cheers,
> > >> Charles
> > >>
> > >
>
> Thanks for the heads-up. I created a task on the new GRUB issue tracker.
>
> https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/66
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000000000000d8a52a0658cbed02
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>+ Thomas Grainger<br></div><div><br></div>Thanks Mike=
 for reporting it.<div><br><div>In resume, there is a MR which would solve =
this=C2=A0<a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_r=
equests/177">https://gitlab.freedesktop.org/gnu-grub/grub/-/merge_requests/=
177</a></div></div><div><br></div><div>Thomas, correct me if I am wrong?</d=
iv><div><br></div></div><br><div class=3D"gmail_quote gmail_quote_container=
"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Aug 11, 2026 at 2:56=E2=80=
=AFPM Mike Gilbert &lt;<a href=3D"mailto:floppym@gentoo.org">floppym@gentoo=
.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">On Tue, Aug 11, 2026 at 12:26=E2=80=AFPM Steve McIntyre &lt;<a href=3D"=
mailto:steve@einval.com" target=3D"_blank">steve@einval.com</a>&gt; wrote:<=
br>
&gt;<br>
&gt; Adding the GRUB upstream development list on this too; the information=
<br>
&gt; is already public in the Debian BTS so there&#39;s no point trying to =
keep<br>
&gt; thie embargoed.<br>
&gt;<br>
&gt; On Tue, Aug 11, 2026 at 10:20:10AM +0200, Bastien Roucaries wrote:<br>
&gt; &gt;Le mardi 11 ao=C3=BBt 2026, 06:19:06 heure d=E2=80=99=C3=A9t=C3=A9=
 d=E2=80=99Europe centrale Carlos Henrique Lima Melara a =C3=A9crit :<br>
&gt; &gt;&gt; Control: found -1 2.14~git20250718.0e36779-1<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Hi,<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; On Mon, Aug 10, 2026 at 09:50:59PM +0200, Bastien Roucaries w=
rote:<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; CVE-2025-13151 (libtasn1 - off-by-one in asn1_expand_oct=
et_string, fixed in<br>
&gt; &gt;&gt; &gt; 4.20.0)<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; The fix changes:<br>
&gt; &gt;&gt; &gt;=C2=A0 =C2=A0char name[2 * ASN1_MAX_NAME_SIZE + 1]<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt;=C2=A0 to:<br>
&gt; &gt;&gt; &gt;=C2=A0 =C2=A0 char name[2 * ASN1_MAX_NAME_SIZE + 2]<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; This applies to two functions: asn1_expand_any_defined_b=
y and<br>
&gt; &gt;&gt; &gt; asn1_expand_octet_string.<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; Grub2 vendor libtasn1 internally and show a partial fix =
-<br>
&gt; &gt;&gt; &gt; asn1_expand_any_defined_by has been updated (+ 2 present=
) but<br>
&gt; &gt;&gt; &gt; asn1_expand_octet_string still carries the vulnerable ve=
rsion (+ 1):<br>
&gt; &gt;&gt; &gt;=C2=A0 =C2=A0 - grub2 (grub-core/lib/libtasn1/lib/decodin=
g.c)<br>
&gt; &gt;&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0asn1_expand_any_defined=
_by: patched<br>
&gt; &gt;&gt; &gt;=C2=A0 =C2=A0 =C2=A0 asn1_expand_octet_string: VULNERABLE=
<br>
&gt; &gt;&gt; &gt;=C2=A0 =C2=A0 =C2=A0 Note: grub2 carries two separate emb=
edded copies (libtasn1 and<br>
&gt; &gt;&gt; &gt;=C2=A0 libtasn1-grub)<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; Thanks to Gajendra Nath Soren<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; This embedded copy was added in 9a26abbc368 (grub-2.14-rc1), =
so it only<br>
&gt; &gt;&gt; (possibly) affects forky/sid.<br>
&gt; &gt;<br>
&gt; &gt;Can we report upstream ?<br>
&gt; &gt;<br>
&gt; &gt;rouca<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Cheers,<br>
&gt; &gt;&gt; Charles<br>
&gt; &gt;&gt;<br>
&gt; &gt;<br>
<br>
Thanks for the heads-up. I created a task on the new GRUB issue tracker.<br=
>
<br>
<a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items/66" re=
l=3D"noreferrer" target=3D"_blank">https://gitlab.freedesktop.org/gnu-grub/=
grub/-/work_items/66</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote></div>

--000000000000d8a52a0658cbed02--



--===============1672367844234461754==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1672367844234461754==--


