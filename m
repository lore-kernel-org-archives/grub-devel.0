Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4300DC2D0CD
	for <grub-devel@archiver.kernel.org>; Mon, 19 May 2025 17:07:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uH3wg-0004GO-AX; Mon, 19 May 2025 13:06:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uH3we-0004G5-Fy
 for grub-devel@gnu.org; Mon, 19 May 2025 13:06:32 -0400
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1uH3wc-00016l-Kg
 for grub-devel@gnu.org; Mon, 19 May 2025 13:06:32 -0400
Received: by mail-ej1-x62e.google.com with SMTP id
 a640c23a62f3a-ac34257295dso671930966b.2
 for <grub-devel@gnu.org>; Mon, 19 May 2025 10:06:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747674389; x=1748279189; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=1wzH4ST44DWdtr8ov2Auhjg9QDBUZJ36hFO5FYK8k3g=;
 b=Ke+M7PiWj3y34FsjNXfx2m9IJg8hEsG9PAh1j+xdMUqvyhW2O/no1RFwk1o9uo3gpJ
 HZ1Az78ZcNMhd9Sl12AIHK95afdGWw4uXCe+TXdKx+myYX1c6c0AIBWDywi0DUT2F2bI
 UXRFjE5LEe1MxzLVf0TFUca12xVwF1WphqpfbD+yA80BjZpNRvnlPkPeeZ7vW7KDYqSG
 K6zQvdyAZ6PJFBP2DjXmsgbl/Flxmefr1w9HYy6XWne9a4zfGSEJ4teOpFcyty9x5e6E
 U66wWnl2WfuQHytpz8rz42m7tz078EhNCctLZzp2qTdL95TCHzkbNO3VlXpGTosItyt8
 zQEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747674389; x=1748279189;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=1wzH4ST44DWdtr8ov2Auhjg9QDBUZJ36hFO5FYK8k3g=;
 b=O9q5YXu3JmCt1CcunyArhZfBnNTx7Eijurm0iCQa0jkxQe8S099urbH8DY6DOG70ti
 Tb/3BOS5D3g7adO88yhHYFBp/606KdsiCYyKv0GvHaH5oXAYUXveisDgPIaEaso+YFdo
 4nOBElfay3gT67T1SXtr3RLs4kbnTNgduNBftHEm+60oKRIoQahXPKFKObRMwnKJk2DE
 YJ327DrtT+LzQZZ0z/1XTn0Bc1RdoXikyhNBAXzGkgpMj9gEi2AcYLf9D945gRBXmlAS
 T9uDUAYMHWr1aEXraenZ5vpfJEzleFGkDgfjHGejJ283RHvKclFrb4xsxFvRb4cIgJ1g
 r4gg==
X-Gm-Message-State: AOJu0Yx1bPY1wCpAsPHdB9a8H64doj94kVvmhc661jqeJquTq5LmNRaM
 J5sZy6dqHuGNQEIUqgcQM1B+UNWV5/WNPTY6N1knmKTbtvLCduSyVentXkDTYZcTD0T+eB8P1Hj
 s0KW2zoPOplyjErOSqzxtQesW4lo4ttxNpuMK
X-Gm-Gg: ASbGncvVrb8D4e/c5f49xe9bfW3jU5BdjGcMHGLJwP7KLnSUObw80h1DNR8m2gCewmp
 sNIqFrEgOZutL6fCtfa6BoXF9E/lEcyLP1DI4b2CRJkkYaSC4i7zqD0QAwb5huQSe9Dnl6uEyF+
 AC+HAZSGw7bFAEjOXFnF9aS6J8fhhjBhHtJw5DcJ5g4SI=
X-Google-Smtp-Source: AGHT+IF0BHXoMXDh5nV53HKHKsvc65O8zDMql6xMAF3K3J1ffaB0fM4pgsViOUxbzktaVIx9QWOGDHKCW99URihx04s=
X-Received: by 2002:a17:907:72c9:b0:ad5:2137:cc9e with SMTP id
 a640c23a62f3a-ad52d438319mr1425250266b.3.1747674388662; Mon, 19 May 2025
 10:06:28 -0700 (PDT)
MIME-Version: 1.0
References: <20250517012646.73523-1-adhamilt@gmail.com>
 <20250517012646.73523-3-adhamilt@gmail.com>
 <CAEaD8JPaS+3PWNVADZzrg-g9UgKULLD_b2D820Ben6kKpNGzCw@mail.gmail.com>
 <CAEaD8JOLThLhjW7C+EBrqySvrFdpcf5dv34kV6DrZjRhx5TvHg@mail.gmail.com>
In-Reply-To: <CAEaD8JOLThLhjW7C+EBrqySvrFdpcf5dv34kV6DrZjRhx5TvHg@mail.gmail.com>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Mon, 19 May 2025 12:06:17 -0500
X-Gm-Features: AX0GCFvO7B4Q_he-RGcnGnY2tv_Xc4E81OHHbolf7JKfzscKjR8l9RU6v8zALrY
Message-ID: <CA+04=DZNQXLPZKi2jT4kX1U22cpNKLaJVSeUaeJSrPzLj7hUaQ@mail.gmail.com>
Subject: Re: [PATCH 2/3] fs/fshelp: Avoid possible NULL pointer deference
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::62e;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x62e.google.com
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
Content-Type: multipart/mixed; boundary="===============5222190745319653924=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============5222190745319653924==
Content-Type: multipart/alternative; boundary="0000000000001e8d2d0635802774"

--0000000000001e8d2d0635802774
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks I will make the suggested fixes and sent out a v2 later.

- Andrew


On Sat, May 17, 2025 at 6:23=E2=80=AFAM Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> Another comment: ERR_BAD_FS might be a better fit given how it can be
> triggered.
>
> Regards
>
> Le sam. 17 mai 2025, 14:09, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> a =C3=A9crit :
>
>>
>> Small comment, otherwise looks good
>>
>> Le sam. 17 mai 2025, 04:26, Andrew Hamilton <adhamilt@gmail.com> a
>> =C3=A9crit :
>>
>>> Avoid attempting to defererence a NULL pointer to call read_symlink whe=
n
>>> the given filesystem does not provide a read_symlink function. This cou=
ld
>>> be triggered if the calling filesystem had a file marked as a symlink.
>>> This appears possible for HFS and was observed during fuzzing of NTFS.
>>>
>>> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
>>> ---
>>>  grub-core/fs/fshelp.c | 5 ++++-
>>>  1 file changed, 4 insertions(+), 1 deletion(-)
>>>
>>> diff --git a/grub-core/fs/fshelp.c b/grub-core/fs/fshelp.c
>>> index cb41934b4..a9d24a908 100644
>>> --- a/grub-core/fs/fshelp.c
>>> +++ b/grub-core/fs/fshelp.c
>>> @@ -226,7 +226,10 @@ find_file (char *currpath,
>>>             return grub_error (GRUB_ERR_SYMLINK_LOOP,
>>>                                N_("too deep nesting of symlinks"));
>>>
>>> -         symlink =3D read_symlink (ctx->currnode->node);
>>> +         if (read_symlink !=3D NULL)
>>> +           symlink =3D read_symlink (ctx->currnode->node);
>>> +         else
>>> +           return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("read_symlink
>>> is NULL"));
>>>
>>
>> Not worth translating. Otherwise
>> Reviewed-by: Vladimir Serbinenko <phcoder@gmail.com>
>>
>>>
>>>           if (!symlink)
>>>             return grub_errno;
>>> --
>>> 2.39.5
>>>
>>>

--0000000000001e8d2d0635802774
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div><div><div dir=3D"auto" style=3D"color:rgb(0,0,0);font-family:&#39;-app=
le-system&#39;,&#39;helveticaneue&#39;;font-size:16px;font-style:normal;fon=
t-weight:400;letter-spacing:normal;text-indent:0px;text-transform:none;whit=
e-space:normal;word-spacing:0px;text-decoration:none">Thanks I will make th=
e suggested fixes and sent out a v2 later.</div><div dir=3D"auto" style=3D"=
color:rgb(0,0,0);font-family:&#39;-apple-system&#39;,&#39;helveticaneue&#39=
;;font-size:16px;font-style:normal;font-weight:400;letter-spacing:normal;te=
xt-indent:0px;text-transform:none;white-space:normal;word-spacing:0px;text-=
decoration:none"><br></div><div dir=3D"auto" style=3D"color:rgb(0,0,0);font=
-family:&#39;-apple-system&#39;,&#39;helveticaneue&#39;;font-size:16px;font=
-style:normal;font-weight:400;letter-spacing:normal;text-indent:0px;text-tr=
ansform:none;white-space:normal;word-spacing:0px;text-decoration:none">-=C2=
=A0Andrew</div></div><br></div><div><br><div class=3D"gmail_quote gmail_quo=
te_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sat, May 17, 2025 at=
 6:23=E2=80=AFAM Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailt=
o:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex"><div dir=3D"auto"><div dir=3D"auto"><div>Another comment=
: ERR_BAD_FS might be a better fit given how it can be triggered.=C2=A0</di=
v><div><br></div><div data-smartmail=3D"gmail_signature">Regards</div></div=
></div><div dir=3D"auto"><br><div class=3D"gmail_quote"><div dir=3D"ltr" cl=
ass=3D"gmail_attr">Le sam. 17 mai 2025, 14:09, Vladimir &#39;phcoder&#39; S=
erbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" rel=3D"noreferrer" targe=
t=3D"_blank">phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex"><div dir=3D"auto"><div><div><br></div>Small comment=
, otherwise looks good<br><br><div class=3D"gmail_quote"><div dir=3D"ltr" c=
lass=3D"gmail_attr">Le sam. 17 mai 2025, 04:26, Andrew Hamilton &lt;<a href=
=3D"mailto:adhamilt@gmail.com" rel=3D"noreferrer noreferrer" target=3D"_bla=
nk">adhamilt@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">Avoid attempting to defererence a NULL pointer to call read=
_symlink when the given filesystem does not provide a read_symlink function=
. This could be triggered if the calling filesystem had a file marked as a =
symlink.<br>
This appears possible for HFS and was observed during fuzzing of NTFS.<br>
<br>
Signed-off-by: Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" re=
l=3D"noreferrer noreferrer noreferrer" target=3D"_blank">adhamilt@gmail.com=
</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/fshelp.c | 5 ++++-<br>
=C2=A01 file changed, 4 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/fshelp.c b/grub-core/fs/fshelp.c<br>
index cb41934b4..a9d24a908 100644<br>
--- a/grub-core/fs/fshelp.c<br>
+++ b/grub-core/fs/fshelp.c<br>
@@ -226,7 +226,10 @@ find_file (char *currpath,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_SYMLI=
NK_LOOP,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;too deep nesting of symlinks=
&quot;));<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0symlink =3D read_symlink (ctx-&gt;currno=
de-&gt;node);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (read_symlink !=3D NULL)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0symlink =3D read_symlink (ctx-&gt=
;currnode-&gt;node);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_A=
RGUMENT, N_(&quot;read_symlink is NULL&quot;));<br></blockquote></div></div=
><div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex"></blockquote></div></div><div dir=3D"auto">No=
t worth translating. Otherwise</div><div dir=3D"auto">Reviewed-by: Vladimir=
 Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" rel=3D"noreferrer nore=
ferrer" target=3D"_blank">phcoder@gmail.com</a>&gt;</div><div dir=3D"auto">=
<div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!symlink)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
-- <br>
2.39.5<br>
<br>
</blockquote></div></div></div>
</blockquote></div></div>
</blockquote></div></div>

--0000000000001e8d2d0635802774--


--===============5222190745319653924==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============5222190745319653924==--

