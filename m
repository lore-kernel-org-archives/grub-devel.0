Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 28DB3EE49A0
	for <grub-devel@archiver.kernel.org>; Wed, 23 Aug 2023 12:27:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYmwl-0001mC-Vu; Wed, 23 Aug 2023 08:26:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYmwd-0001lr-QD
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:26:47 -0400
Received: from mail-lj1-x231.google.com ([2a00:1450:4864:20::231])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qYmwb-0001dD-V7
 for grub-devel@gnu.org; Wed, 23 Aug 2023 08:26:43 -0400
Received: by mail-lj1-x231.google.com with SMTP id
 38308e7fff4ca-2b962535808so88988711fa.0
 for <grub-devel@gnu.org>; Wed, 23 Aug 2023 05:26:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692793599; x=1693398399;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=oabhn7SMPRXGw3dTAnyKVm1ekIFpLFV323jlSh2Hgrw=;
 b=BSTpAG9IhbNZOYh8FEb1b6MC4U/lKvTX5KLZ/9/4kTf8+gV49nNWKwySNkmLG6pjBL
 BxeP2+4AJw4kO/FnrzTwMr3c3L/Rpi6GM9elqiEhbZidFgA3mXeUGxroFVAOBCunGZE5
 RvX9MlV0c50EBckdPagm8tlk8QJujVByyr+gjLsljP6RcfN0dWMgGPEx+38dEr+s9Bd+
 a41e0uOkNrNY/H/14qQA+DhdTsUrY34GEkD8vLrPLbmLKFr8Cm35EYQ86+ZoCrkYGKpX
 pG0Po5YF5/yfF2LseELL8jW7YBtn4sad6B8DeRdWn1RIxQ5ZI/gKD7kuFEvmmyZYheKe
 Az3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692793599; x=1693398399;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=oabhn7SMPRXGw3dTAnyKVm1ekIFpLFV323jlSh2Hgrw=;
 b=Ze7uLSSWm+B6z6urDKWvAHMrVoygLP+/N5XdHUjM0jq7568JtfiEaD/9Rb3E2LAuFQ
 oMD2adjFtDClxIELffYEDSCrZ/jFhVl9aRTI/njpNlxYvS/zQThk08U++/pJqfo+hL0/
 3gUSlKBPQeEmTQFUqJvrpOfknynv+YcAdsSbYCC9lCcBYh3J64WgkpgD1u2C+xK/QXT2
 Q99qvHLb8iUFXJKR7jJRZXYefLDgOpQc58rnUBvIspCuZ0Kih0wFkq0jTm46Ysrjbjwg
 Ezs9xbJbDEyqyVff6LPpZuI3R6DXmFktS0WflE1DS/V9gqrkzdSZM/3C6qECrGaTNW/9
 YVUg==
X-Gm-Message-State: AOJu0Yy+aOT3poSZR9UeOcyWjWoz8YGD6DfXrOE/1mmtg6IPSmXB8Tmm
 8y+77Jcgm9QB3ef1cDCkCwtaDcTd9EcOkF76s0bqM8iAXF8=
X-Google-Smtp-Source: AGHT+IHyQIW9Pr81x7PUeQZRhNrPvAwMbM/tcmyZyb9hS1al2Gpj18GOVC2uDndfuIuFzPJQoIQcpFZc1IF4IakGzhI=
X-Received: by 2002:a2e:851a:0:b0:2bc:d4ab:489e with SMTP id
 j26-20020a2e851a000000b002bcd4ab489emr3144197lji.11.1692793599163; Wed, 23
 Aug 2023 05:26:39 -0700 (PDT)
MIME-Version: 1.0
References: <20230822213924.183321-1-vitaly.kuzmichev@rtsoft.de>
 <20230822213924.183321-2-vitaly.kuzmichev@rtsoft.de>
 <CAEaD8JM0o=dc1nCUskY48gU4MibRO=JQAcA1BKQEvFkiQZrD-g@mail.gmail.com>
 <01c7731fc1bb956484dcbacce96043859bf82c09.camel@rtsoft.de>
In-Reply-To: <01c7731fc1bb956484dcbacce96043859bf82c09.camel@rtsoft.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 23 Aug 2023 14:26:27 +0200
Message-ID: <CAEaD8JNM0DxjRhAC-GQtAj8y1zjppoGbje9PuSPPkUbVc1ZSdg@mail.gmail.com>
Subject: Re: [PATCH v5 01/16] partmap/gpt: Add grub_gpt_partition_get_uuid()
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::231;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x231.google.com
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
Content-Type: multipart/mixed; boundary="===============6417123524345862902=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6417123524345862902==
Content-Type: multipart/alternative; boundary="00000000000028033906039639c5"

--00000000000028033906039639c5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 23 ao=C3=BBt 2023, 13:55, Vitaly Kuzmichev <vitaly.kuzmichev@rtsoft=
.de>
a =C3=A9crit :

> Hi Vladimir,
>
> On Wed, 2023-08-23 at 00:02 +0200, Vladimir 'phcoder' Serbinenko wrote:
> >
> > >
> > > +       {
> > > +         disk =3D grub_disk_open (dev->disk->name);
> > > +         if (disk && grub_disk_read (disk, pt->offset, pt->index,
> > > +                                     sizeof (gptdata), &gptdata)
> > > =3D=3D 0)
> > Did you test this? It looks like you're missing a line
> > disk->partition =3D disk->partition->parent;
> > And the restore disk->partition
>
> Yes, I tested this code multiple times and it works as it is.
> I did not find any place in Grub that would use the code you suggested.
> I do not think it is needed.
> What is the purpose of this code?
>
I see what you have done here. You open the disk again. This is not needed
and in fact some OFW variants dislike it. Also it breaks nested partition
case (rare for gpt but possible). Instead of doing grub_disk_open do:
disk =3D dev->disk;
pt =3D disk->partition:
disk->partition =3D pt->parent;
<Use disk>
disk->partition =3D pt;

Similar code is used in couple of places which neednto access parent
device. E.g.
https://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/parttool/msdospar=
t.c#n53

--00000000000028033906039639c5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 23 ao=C3=BBt 2023, 13:55, Vitaly Kuzmichev &lt=
;<a href=3D"mailto:vitaly.kuzmichev@rtsoft.de">vitaly.kuzmichev@rtsoft.de</=
a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Hi Vladi=
mir,<br>
<br>
On Wed, 2023-08-23 at 00:02 +0200, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; <br>
&gt; &gt; <br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0disk =3D grub_disk_open (dev-&=
gt;disk-&gt;name);<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (disk &amp;&amp; grub_disk_=
read (disk, pt-&gt;offset, pt-&gt;index,<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sizeof=
 (gptdata), &amp;gptdata)<br>
&gt; &gt; =3D=3D 0)<br>
&gt; Did you test this? It looks like you&#39;re missing a line<br>
&gt; disk-&gt;partition =3D disk-&gt;partition-&gt;parent;<br>
&gt; And the restore disk-&gt;partition=C2=A0<br>
<br>
Yes, I tested this code multiple times and it works as it is.<br>
I did not find any place in Grub that would use the code you suggested.<br>
I do not think it is needed.<br>
What is the purpose of this code?<br></blockquote></div></div><div dir=3D"a=
uto">I see what you have done here. You open the disk again. This is not ne=
eded and in fact some OFW variants dislike it. Also it breaks nested partit=
ion case (rare for gpt but possible). Instead of doing grub_disk_open do:</=
div><div dir=3D"auto">disk =3D dev-&gt;disk;</div><div dir=3D"auto">pt =3D =
disk-&gt;partition:</div><div dir=3D"auto">disk-&gt;partition =3D pt-&gt;pa=
rent;</div><div dir=3D"auto">&lt;Use disk&gt;</div><div dir=3D"auto">disk-&=
gt;partition =3D pt;</div><div dir=3D"auto"><br></div><div dir=3D"auto">Sim=
ilar code is used in couple of places which neednto access parent device. E=
.g.=C2=A0<a href=3D"https://git.savannah.gnu.org/cgit/grub.git/tree/grub-co=
re/parttool/msdospart.c#n53">https://git.savannah.gnu.org/cgit/grub.git/tre=
e/grub-core/parttool/msdospart.c#n53</a></div></div>

--00000000000028033906039639c5--


--===============6417123524345862902==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6417123524345862902==--

