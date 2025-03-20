Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9456CC28B30
	for <grub-devel@archiver.kernel.org>; Thu, 20 Mar 2025 23:20:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tvPAv-0002Ot-Mb; Thu, 20 Mar 2025 19:19:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvPAk-0002If-BV
 for grub-devel@gnu.org; Thu, 20 Mar 2025 19:19:36 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1tvPAh-0000Xx-KT
 for grub-devel@gnu.org; Thu, 20 Mar 2025 19:19:33 -0400
Received: by mail-ed1-x52a.google.com with SMTP id
 4fb4d7f45d1cf-5e6f4b3ebe5so2400571a12.0
 for <grub-devel@gnu.org>; Thu, 20 Mar 2025 16:19:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1742512767; x=1743117567; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=hy4MIrgo9izr5ioVD9TnE7n78A60SKRY1LrD3MYvCiI=;
 b=gbG1C7BHkc/AyjTVsR0sCBCONOHU9L7jlbaIKa3ukxgduMF98laVMygahMxfWHaq4i
 4k84oZCcT8L1XilrBvfrMYv18WlGVuttrCitYq0ieR4lCNtKtX4udw/1qmpimXc90vMU
 WuUhCxcYaKabEWbHnvCxC6V+jcAaO45yMgM2qecvl0JZMaGfRw6a05aLciAQo13vJLG8
 tiUTLtxJYLbISFw4n5pe+Vpc9Iq8vj3cDuFKNR4iealPkl2+Zky3uV4pL6RC7vz6lW2R
 HaGClBK05KqOXFu7nAqngk7sQevxR+II/QWuNk6g1roTBtUK+3i3uGkFvt4NFtW6Zgko
 O4TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742512767; x=1743117567;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=hy4MIrgo9izr5ioVD9TnE7n78A60SKRY1LrD3MYvCiI=;
 b=bOw+DfNpjduDtw/4QOeO9P+NNgEnEcJBN0g/I3skfTk4+ANCjPIkc0Z8GqhMU8tOXI
 enWEFV2dMKxgr5bJHnP/R4qBePIDGxJD1I7XhmPcQbmMI05NVwOR+MC/m681Le5NmghB
 3rfTNbHrQT90mMiWbeUlBRQWTt/k4XE1quNE720eeNLa949fThyyQxi501pe2f+SARBs
 G/FoD4ykZ8a8J8of55unyO+fs1SPEqmpGfLiGJjc3tRR3EnX9TygOZ+TYUe55HnDA+qS
 lXA/hI/G6mRTKAA5qIaI0kCeDeOdOvTatkFUBvN2H61oX66M24lYT1SC2C+LLyOytyoi
 LECg==
X-Gm-Message-State: AOJu0Yy7UPsWtz8i5kpSh+dZF0lS6qH6+rassYhV7N50VckfEcsUAWkW
 mhgdexTcAGj/0SmBmGpaw4C0pQsDR4F5s5Rz5VGSQtRs2hICM4Qao5N+Ma+Z96EekxJs2FYSwKg
 hXttAEAZJ/IjsD5GhICXdCS60Hzg=
X-Gm-Gg: ASbGncua8EW5MVR32rlRow6/8l9np57XwKImpxvUaX08SuxnlqxOYEnLWIAu5WaeteH
 SbfmpjTXRuYUfJE467d9y6xJST9UHB0uXyDLD4LnrP0+tjfW9uCLxTsDZhnsktwdOiM3vOCMxfM
 dODtkNKg+s+omg4sy+X4F1sUlNqpkL
X-Google-Smtp-Source: AGHT+IFE3mMlnyg0FxkWfnntnvCO/UBbJ9HDF0s8uyt1PzE5OtO16Li1DNwrDPXX45cFTDIJWoI7PxE4L61f9/V92KY=
X-Received: by 2002:a17:907:dab:b0:abf:514a:946a with SMTP id
 a640c23a62f3a-ac3f22389b2mr81631266b.28.1742512766808; Thu, 20 Mar 2025
 16:19:26 -0700 (PDT)
MIME-Version: 1.0
References: <20250320225420.4740-1-adhamilt@gmail.com>
 <CAEaD8JOE=X9V2Eq+i9sV=sx4n_tEsbJCCm4S=MziSwMk2jsijA@mail.gmail.com>
In-Reply-To: <CAEaD8JOE=X9V2Eq+i9sV=sx4n_tEsbJCCm4S=MziSwMk2jsijA@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Thu, 20 Mar 2025 18:19:15 -0500
X-Gm-Features: AQ5f1JruoH95jXgOZlYAgnla14RDXp-lEMqDFoZ5H2CUMaZDQy1jt9Qt6p-BWv8
Message-ID: <CA+04=DYWS60w-MLD_DUJDNxTG_VJZwKxoXRBM-qQ_RkB0hxWFA@mail.gmail.com>
Subject: Re: [PATCH v2] fs/ntfs: Check at->attr_cur after calling
 next_attribute()
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>, b@horn.uk,
 Daniel Kiper <dkiper@net-space.pl>, 
 mlewando@redhat.com, andreas.klauer@metamorpher.de, eric.valette@gmail.com, 
 fzielcke@z-51.de, Mate Kukri <mate.kukri@canonical.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=adhamilt@gmail.com; helo=mail-ed1-x52a.google.com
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
Content-Type: multipart/mixed; boundary="===============3021758702209038200=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3021758702209038200==
Content-Type: multipart/alternative; boundary="0000000000007b7fe80630ce5eb5"

--0000000000007b7fe80630ce5eb5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Good feedback, I will update as suggested and send out a v3 shortly!

Thanks!
Andrew

On Thu, Mar 20, 2025 at 6:04=E2=80=AFPM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

>
>
> Le ven. 21 mars 2025, 01:54, Andrew Hamilton <adhamilt@gmail.com> a
> =C3=A9crit :
>
>> A regression was introduced recently as a part of the series of
>> filesystem related patches to address some CVEs found in GRUB.
>>
>> This issue may cause either an infinite loop at startup when
>> accessing certain valid NTFS file systems, or may cause a crash
>> due to a NULL pointer deference on systems where "NULL" address
>> is invalid (such as may happen when calling grub-mount from
>> the operating system level).
>>
>> Correct this issue by checking that at->attr_cur !=3D NULL inside
>> find_attr.
>>
>> Fixes: https://savannah.gnu.org/bugs/?66855
>>
>> Co-authored-by: B Horn <b@horn.uk>
>> Co-authored-by: Andrew Hamilton <adhamilt@gmail.com>
>> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
>> ---
>>  grub-core/fs/ntfs.c | 3 ++-
>>  1 file changed, 2 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
>> index 960833a34..a29e10401 100644
>> --- a/grub-core/fs/ntfs.c
>> +++ b/grub-core/fs/ntfs.c
>> @@ -387,7 +387,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t
>> attr)
>>      }
>>    at->attr_cur =3D at->attr_nxt;
>>    mft_end =3D at->mft->buf + (at->mft->data->mft_size <<
>> GRUB_NTFS_BLK_SHR);
>> -  while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
>> +  while (at->attr_cur !=3D NULL && at->attr_cur < mft_end
>> +         && *at->attr_cur !=3D 0xFF)
>>
> Why not while (at->attr_cur >=3D at->mft->buf && at->attr_cur < mft_end &=
&
> ... ?
>
>>      {
>>        at->attr_nxt =3D next_attribute (at->attr_cur, at->end);
>>        if (*at->attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBUTE_LIST)
>> --
>> 2.39.5
>>
>>

--0000000000007b7fe80630ce5eb5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Good feedback, I will update as suggested and send out a =
v3 shortly!</div><div dir=3D"auto"><br></div><div dir=3D"auto">Thanks!</div=
><div dir=3D"auto">Andrew</div><div><br><div class=3D"gmail_quote gmail_quo=
te_container"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, Mar 20, 2025 at=
 6:04=E2=80=AFPM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailt=
o:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex"><div dir=3D"auto"></div><div dir=3D"auto"><div><br><br><=
div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le ven. 21 =
mars 2025, 01:54, Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com"=
 target=3D"_blank">adhamilt@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">A regression was introduced recently as a pa=
rt of the series of<br>
filesystem related patches to address some CVEs found in GRUB.<br>
<br>
This issue may cause either an infinite loop at startup when<br>
accessing certain valid NTFS file systems, or may cause a crash<br>
due to a NULL pointer deference on systems where &quot;NULL&quot; address<b=
r>
is invalid (such as may happen when calling grub-mount from<br>
the operating system level).<br>
<br>
Correct this issue by checking that at-&gt;attr_cur !=3D NULL inside<br>
find_attr.<br>
<br>
Fixes: <a href=3D"https://savannah.gnu.org/bugs/?66855" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">https://savannah.gnu.org/bugs/?66855</a><br>
<br>
Co-authored-by: B Horn &lt;<a href=3D"mailto:b@horn.uk" rel=3D"noreferrer" =
target=3D"_blank">b@horn.uk</a>&gt;<br>
Co-authored-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" r=
el=3D"noreferrer" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" re=
l=3D"noreferrer" target=3D"_blank">adhamilt@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/ntfs.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
index 960833a34..a29e10401 100644<br>
--- a/grub-core/fs/ntfs.c<br>
+++ b/grub-core/fs/ntfs.c<br>
@@ -387,7 +387,8 @@ find_attr (struct grub_ntfs_attr *at, grub_uint8_t attr=
)<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0at-&gt;attr_cur =3D at-&gt;attr_nxt;<br>
=C2=A0 =C2=A0mft_end =3D at-&gt;mft-&gt;buf + (at-&gt;mft-&gt;data-&gt;mft_=
size &lt;&lt; GRUB_NTFS_BLK_SHR);<br>
-=C2=A0 while (at-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cur !=
=3D 0xFF)<br>
+=C2=A0 while (at-&gt;attr_cur !=3D NULL &amp;&amp; at-&gt;attr_cur &lt; mf=
t_end<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; *at-&gt;attr_cur !=3D 0xFF)<b=
r></blockquote></div></div></div><div dir=3D"auto"><div dir=3D"auto">Why no=
t while (at-&gt;attr_cur &gt;=3D at-&gt;mft-&gt;buf &amp;&amp; at-&gt;attr_=
cur &lt; mft_end &amp;&amp; ... ?=C2=A0</div></div><div dir=3D"auto"><div d=
ir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0at-&gt;attr_nxt =3D next_attribute (at-&gt;attr_=
cur, at-&gt;end);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (*at-&gt;attr_cur =3D=3D GRUB_NTFS_AT_ATTRIBU=
TE_LIST)<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div></div></div>
</blockquote></div></div>

--0000000000007b7fe80630ce5eb5--


--===============3021758702209038200==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3021758702209038200==--

