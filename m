Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 60877CCF9E9
	for <grub-devel@archiver.kernel.org>; Thu, 26 Sep 2024 08:54:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1stkGF-0004w3-6X; Thu, 26 Sep 2024 04:54:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1stkGC-0004vX-UR
 for grub-devel@gnu.org; Thu, 26 Sep 2024 04:54:05 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1stkGA-0006Dz-OS
 for grub-devel@gnu.org; Thu, 26 Sep 2024 04:54:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1727340841;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=8m723KsuxphphZH6fe1CpDQj0OITNLc2IS3hyWTrUlw=;
 b=jAJwu1GkDsuJHQngH5GjCxFvDpa9wvCVxbRFOcWGkGeleTUL7cW5c93kXDRNRPEc9DUtP2
 +VoANxBel50IKewHBrIEicKDbgXimzE+Gh/hcPKGmzDYQFBJ2zbdBBAf4r2mnoW/IpF9JF
 Y/RK4qkCBxUBllW2aZK8aikeOLRl1Ic=
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-296-1MKknQnjOImK7XvnT94V2w-1; Thu, 26 Sep 2024 04:52:42 -0400
X-MC-Unique: 1MKknQnjOImK7XvnT94V2w-1
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-2e08fca19b9so782853a91.2
 for <grub-devel@gnu.org>; Thu, 26 Sep 2024 01:52:42 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1727340761; x=1727945561;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=8m723KsuxphphZH6fe1CpDQj0OITNLc2IS3hyWTrUlw=;
 b=HXUy3hkyelYb+t+I9UK/dMPR7o+vHXRJmx1xv3pqsely2cm+OioC5FcTIFRbt0GXro
 a4couVnOP5XxIk7ZWibHc7e0BJV733zDasZcP8oXBUfEjKmIpom5JNGnOXg1yQJa1ckg
 J4hcxvJ7/lCKKUq940/KIySt9OoIeCRz2Bs4g0/Eu6kyCtnwal7mhdTzQmpxDavdx9nS
 +YWNOuvuMwk8G3qjPYG65HruKDwZCJlvQOY0ypMD1aHOmeVd1lR12mp9UIlB3r2MeMAD
 zFmlrqEMvcFH1ric0NW1dhcgYWYCc7vchBs98N23M5QSU+4gAlN3PS2EwH4yfTnHRKJ1
 WEHg==
X-Gm-Message-State: AOJu0YwbfWDXPIDdKKV35ONA5jcbWQGnabTxjB3NYKhG6lKR9hyds/mV
 4qvwh7dt41oFTw/qaVjBiGf1yRoXVh7fsE7/+rI3Z2Wd5AXTKf7OC4cW3RND3p46P3TtefDFbae
 R/DQMSLcRr0qxrS9XTXNWc05Iu/e1VlZR1sMYG5RyMnbUs9ki/P5iIvhs23MVWl1nWkc5NKtlar
 huuMPYWqwk78HaCb4LEIWM4e+FwnAHNqg=
X-Received: by 2002:a17:90a:c68b:b0:2e0:a926:19b1 with SMTP id
 98e67ed59e1d1-2e0a9261da8mr316924a91.38.1727340761328; 
 Thu, 26 Sep 2024 01:52:41 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFx2G9PcrFwwlquXqcICELl4mJnhdPy8gXgUzXLApv7sbbf8sETRPmnwuWy7jhkZcdxDmxWy6wrUAV3pHf5OJI=
X-Received: by 2002:a17:90a:c68b:b0:2e0:a926:19b1 with SMTP id
 98e67ed59e1d1-2e0a9261da8mr316912a91.38.1727340760807; Thu, 26 Sep 2024
 01:52:40 -0700 (PDT)
MIME-Version: 1.0
References: <CAPUGrJHniaiw3WH9v1q9ets375R_3gqUTd8=eA+NXgkAazOkag@mail.gmail.com>
 <39399c3a-fac8-4fe5-9742-234a13692f03@oracle.com>
 <CAAfJHtovDt+q2BA0D57aMWc-p4Kh0B4c2q8ksH7g4R2qaOjzAA@mail.gmail.com>
In-Reply-To: <CAAfJHtovDt+q2BA0D57aMWc-p4Kh0B4c2q8ksH7g4R2qaOjzAA@mail.gmail.com>
From: Marta Lewandowska <mlewando@redhat.com>
Date: Thu, 26 Sep 2024 10:52:29 +0200
Message-ID: <CA+tGYp60TceWaQubLLoco9nN5B=mh5d3V+DTnk9Z9a3vSuDECQ@mail.gmail.com>
Subject: Re: small mkconfig patch
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.108,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URI_NOVOWEL=0.5 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============8248201127237243204=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8248201127237243204==
Content-Type: multipart/alternative; boundary="00000000000074537a062301dcbd"

--00000000000074537a062301dcbd
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On fedora. centos, rhel-9 (and rhel-10 once released) etc, the main config
file is at /boot/grub2/grub.cfg

-marta

On Thu, Sep 26, 2024 at 10:00=E2=80=AFAM Mate Kukri <mate.kukri@canonical.c=
om>
wrote:

> The main GRUB2 config is still at /boot/grub/grub.cfg on Debian and
> its derivatives today.
>
> Mate
>
> On Wed, Sep 25, 2024 at 10:54=E2=80=AFPM Ross Philipson via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > On 9/25/24 11:45 AM, gabriel.barros wrote:
> > > Hi. With most every project using .conf nowadays, i happened to waste
> > > some time when I had to install grub without my automation scripts
> > > yesterday. I think this would help new users coming from the new-conf
> world.
> > >
> > > --- util/grub-mkconfig.in
> > > <
> https://urldefense.com/v3/__http://grub-mkconfig.in__;!!ACWV5N9M2RV99hQ!J=
5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1t=
QG54m7Pa0t3-eOJV$
> >
> > > +++ util/grub-mkconfig.in
> > > <
> https://urldefense.com/v3/__http://grub-mkconfig.in__;!!ACWV5N9M2RV99hQ!J=
5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1t=
QG54m7Pa0t3-eOJV$
> >
> > > @@ -56,6 +56,7 @@ export TEXTDOMAINDIR=3D"@localedir@"
> > >   usage () {
> > >       gettext_printf "Usage: %s [OPTION]\n" "$self"
> > >       gettext "Generate a grub config file"; echo
> > > +    gettext "Usually expected as /boot/grub/grub.cfg"; echo
> >
> > On recent installations of GRUB2 the config file is usually found in
> > /boot/grub2 or /boot/efi/EFI/<vendor>/
> >
> > Does this tool usually generate it in /boot/grub when run?
> >
> > Thanks
> > Ross
> >
> > >       echo
> > >       print_option_help "-o, --output=3D$(gettext FILE)" "$(gettext
> > > "output generated config to FILE [default=3Dstdout]")"
> > >       print_option_help "-h, --help" "$(gettext "print this message a=
nd
> > > exit")"
> > >
> > >
> > > cheers,
> > > -- gabriel
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > >
> https://urldefense.com/v3/__https://lists.gnu.org/mailman/listinfo/grub-d=
evel__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5k=
zFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0iX676Qg$
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000074537a062301dcbd
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>On fedora. centos, rhel-9 (and rhel-10 once released)=
 etc, the main config</div><div>file is at /boot/grub2/grub.cfg</div><div><=
br></div><div>-marta<br></div></div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">On Thu, Sep 26, 2024 at 10:00=E2=80=AFAM Mate=
 Kukri &lt;<a href=3D"mailto:mate.kukri@canonical.com">mate.kukri@canonical=
.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex">The main GRUB2 config is still at /boot/grub/grub.cfg on Debian and<br>
its derivatives today.<br>
<br>
Mate<br>
<br>
On Wed, Sep 25, 2024 at 10:54=E2=80=AFPM Ross Philipson via Grub-devel<br>
&lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a>&gt; wrote:<br>
&gt;<br>
&gt; On 9/25/24 11:45 AM, gabriel.barros wrote:<br>
&gt; &gt; Hi. With most every project using .conf nowadays, i happened to w=
aste<br>
&gt; &gt; some time when I had to install grub without my automation script=
s<br>
&gt; &gt; yesterday. I think this would help new users coming from the new-=
conf world.<br>
&gt; &gt;<br>
&gt; &gt; --- util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" t=
arget=3D"_blank">grub-mkconfig.in</a><br>
&gt; &gt; &lt;<a href=3D"https://urldefense.com/v3/__http://grub-mkconfig.i=
n__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI=
9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$" rel=3D"noreferrer" target=3D"_bla=
nk">https://urldefense.com/v3/__http://grub-mkconfig.in__;!!ACWV5N9M2RV99hQ=
!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ=
1tQG54m7Pa0t3-eOJV$</a>&gt;<br>
&gt; &gt; +++ util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" t=
arget=3D"_blank">grub-mkconfig.in</a><br>
&gt; &gt; &lt;<a href=3D"https://urldefense.com/v3/__http://grub-mkconfig.i=
n__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI=
9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0t3-eOJV$" rel=3D"noreferrer" target=3D"_bla=
nk">https://urldefense.com/v3/__http://grub-mkconfig.in__;!!ACWV5N9M2RV99hQ=
!J5IO70BVZHaSHbC8ko2SWiEss51L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ=
1tQG54m7Pa0t3-eOJV$</a>&gt;<br>
&gt; &gt; @@ -56,6 +56,7 @@ export TEXTDOMAINDIR=3D&quot;@localedir@&quot;<=
br>
&gt; &gt;=C2=A0 =C2=A0usage () {<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0gettext_printf &quot;Usage: %s [OPTION]=
\n&quot; &quot;$self&quot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0gettext &quot;Generate a grub config fi=
le&quot;; echo<br>
&gt; &gt; +=C2=A0 =C2=A0 gettext &quot;Usually expected as /boot/grub/grub.=
cfg&quot;; echo<br>
&gt;<br>
&gt; On recent installations of GRUB2 the config file is usually found in<b=
r>
&gt; /boot/grub2 or /boot/efi/EFI/&lt;vendor&gt;/<br>
&gt;<br>
&gt; Does this tool usually generate it in /boot/grub when run?<br>
&gt;<br>
&gt; Thanks<br>
&gt; Ross<br>
&gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0echo<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0print_option_help &quot;-o, --output=3D=
$(gettext FILE)&quot; &quot;$(gettext<br>
&gt; &gt; &quot;output generated config to FILE [default=3Dstdout]&quot;)&q=
uot;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0print_option_help &quot;-h, --help&quot=
; &quot;$(gettext &quot;print this message and<br>
&gt; &gt; exit&quot;)&quot;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; cheers,<br>
&gt; &gt; -- gabriel<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-deve=
l@gnu.org</a><br>
&gt; &gt; <a href=3D"https://urldefense.com/v3/__https://lists.gnu.org/mail=
man/listinfo/grub-devel__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss51L7BK=
f5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0iX676Qg$" rel=3D"nore=
ferrer" target=3D"_blank">https://urldefense.com/v3/__https://lists.gnu.org=
/mailman/listinfo/grub-devel__;!!ACWV5N9M2RV99hQ!J5IO70BVZHaSHbC8ko2SWiEss5=
1L7BKf5jPYxwwBcVT1o4zS5kzFI9Hzl9OKUQzl7xlSSvx5NQ1tQG54m7Pa0iX676Qg$</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--00000000000074537a062301dcbd--



--===============8248201127237243204==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8248201127237243204==--


