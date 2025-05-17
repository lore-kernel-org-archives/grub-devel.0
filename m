Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8F71DC2D0CD
	for <grub-devel@archiver.kernel.org>; Sat, 17 May 2025 11:24:21 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uGFe2-0002re-Pg; Sat, 17 May 2025 07:23:58 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uGFe1-0002rG-J3
 for grub-devel@gnu.org; Sat, 17 May 2025 07:23:57 -0400
Received: from mail-lj1-x229.google.com ([2a00:1450:4864:20::229])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1uGFdz-0005jB-SS
 for grub-devel@gnu.org; Sat, 17 May 2025 07:23:57 -0400
Received: by mail-lj1-x229.google.com with SMTP id
 38308e7fff4ca-3288f926bc0so2317671fa.1
 for <grub-devel@gnu.org>; Sat, 17 May 2025 04:23:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1747481034; x=1748085834; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=wmH9RL1SBZDxP8QYqBL0iaeb4OzkjPRuc/HPlWhXYME=;
 b=TqqyVeBaViOZ1qLj/2jWoqHQuvipdLsepYIV+CKA5xeFBdb1z+Z+QWNUDgsjmbu5+Y
 OMKFCWcKoBny+Ogv1TkO66+nUW5UGxC8NAAkJpKXnUykYru/GUGJtS2g3RS1bZS6Trjg
 f5COh3n7jvyzBvLHivd8fivbgtQK9zYU2lcXJd4taRwOwznkmihC3AxgefWJKoLdvaFT
 i8TfnXNfN9Tk65BZfHFvxKUlj+1ogpsRDf2d7YwwA2jeiwTiuZ1BwuaA9mbnweqiF7yP
 +cTN/DIQZrwpTs2gEwtku9Znd6d/l3ePeR+YH/FWVJ+hRK9LLUH+QxikPVhQhUkXtKtg
 yOwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1747481034; x=1748085834;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=wmH9RL1SBZDxP8QYqBL0iaeb4OzkjPRuc/HPlWhXYME=;
 b=UWwq/1QcK9SMIiTTTMEC2MZF8Ui9qEhCJO+18Wj9QcGdVF9HDDPW1ex3OEhzPf/m+7
 /tp2cKy7C+PVZxGKyLpxtjt6ZegvK7PrdfWlj+U2AvwSDvUeZScLv0BgkZJAaGkuTFjf
 tQjlbA0WnYsRCK+0nZb0Bx69St57wNX+pWGwQhZHMfLiryCLfF9jtE6dzv/aFoPhH965
 cojCd5K5jQWaZJ853P1En/Fq7IqMDrdxqm2+iC24f9P4fYnsKvM6X2X9CIreSV8GuKOm
 Pfs47n7dr5iPyVPD781sS0du4orWYi2ybqIIQ+D+kqsxKQ4H4eg5J11cVdzPs9OeZZ5X
 xZPA==
X-Gm-Message-State: AOJu0YxoQ2wN/bJcsWOCbFNWSG8aJMz1W/rmd0pe5xA8D6EzkTZlPFLk
 iET0ApMVR3dUIgpI2tLF5oQu8OcSadZgfqXZezz8A0Scpm8qdODkcSqIBBXP4Y+zuMMFvXeKS4I
 oD9hwLMbJai72WE6WNxDEXeGRC0eULuo=
X-Gm-Gg: ASbGncvjL1et5O98K+ROyxnTnLQrf2fNzwZFFzz9PSgWyLg+fBDefg6tFdTp/6jYhGA
 j1AOumS8QcdHYDxh+vDst/HHmtTlYAocXtQ7ay/geFrETunurjuT1ta03J8VPBx5taM1v/wiYIB
 w/LLB8nf+WEVOMSW/zwOm+e4xAuydbpAdiNA==
X-Google-Smtp-Source: AGHT+IF0QNrc0Mp3jcbOTeYdZ5rV4lPagR0l1ccfQiP+8H9LxI6Fv5cfAszBG1LOiolLaIgl0cDGYFa3IbNLtJX7QGo=
X-Received: by 2002:a05:651c:41cb:b0:30b:d156:9e7e with SMTP id
 38308e7fff4ca-328076e704bmr20221171fa.2.1747481033589; Sat, 17 May 2025
 04:23:53 -0700 (PDT)
MIME-Version: 1.0
References: <20250517012646.73523-1-adhamilt@gmail.com>
 <20250517012646.73523-3-adhamilt@gmail.com>
 <CAEaD8JPaS+3PWNVADZzrg-g9UgKULLD_b2D820Ben6kKpNGzCw@mail.gmail.com>
In-Reply-To: <CAEaD8JPaS+3PWNVADZzrg-g9UgKULLD_b2D820Ben6kKpNGzCw@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 17 May 2025 14:23:42 +0300
X-Gm-Features: AX0GCFtmuDcSjZ5ct1z7KGEeJuoHWXi3fTnKX6faHwkkD2okWghjvtC4Sre3ImY
Message-ID: <CAEaD8JOLThLhjW7C+EBrqySvrFdpcf5dv34kV6DrZjRhx5TvHg@mail.gmail.com>
Subject: Re: [PATCH 2/3] fs/fshelp: Avoid possible NULL pointer deference
To: Andrew Hamilton <adhamilt@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>, 
 Glenn Washburn <development@efficientek.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::229;
 envelope-from=phcoder@gmail.com; helo=mail-lj1-x229.google.com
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
Content-Type: multipart/mixed; boundary="===============0172484318789956665=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0172484318789956665==
Content-Type: multipart/alternative; boundary="00000000000042491906355322b8"

--00000000000042491906355322b8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Another comment: ERR_BAD_FS might be a better fit given how it can be
triggered.

Regards

Le sam. 17 mai 2025, 14:09, Vladimir 'phcoder' Serbinenko <phcoder@gmail.co=
m>
a =C3=A9crit :

>
> Small comment, otherwise looks good
>
> Le sam. 17 mai 2025, 04:26, Andrew Hamilton <adhamilt@gmail.com> a =C3=A9=
crit :
>
>> Avoid attempting to defererence a NULL pointer to call read_symlink when
>> the given filesystem does not provide a read_symlink function. This coul=
d
>> be triggered if the calling filesystem had a file marked as a symlink.
>> This appears possible for HFS and was observed during fuzzing of NTFS.
>>
>> Signed-off-by: Andrew Hamilton <adhamilt@gmail.com>
>> ---
>>  grub-core/fs/fshelp.c | 5 ++++-
>>  1 file changed, 4 insertions(+), 1 deletion(-)
>>
>> diff --git a/grub-core/fs/fshelp.c b/grub-core/fs/fshelp.c
>> index cb41934b4..a9d24a908 100644
>> --- a/grub-core/fs/fshelp.c
>> +++ b/grub-core/fs/fshelp.c
>> @@ -226,7 +226,10 @@ find_file (char *currpath,
>>             return grub_error (GRUB_ERR_SYMLINK_LOOP,
>>                                N_("too deep nesting of symlinks"));
>>
>> -         symlink =3D read_symlink (ctx->currnode->node);
>> +         if (read_symlink !=3D NULL)
>> +           symlink =3D read_symlink (ctx->currnode->node);
>> +         else
>> +           return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("read_symlink i=
s
>> NULL"));
>>
>
> Not worth translating. Otherwise
> Reviewed-by: Vladimir Serbinenko <phcoder@gmail.com>
>
>>
>>           if (!symlink)
>>             return grub_errno;
>> --
>> 2.39.5
>>
>>

--00000000000042491906355322b8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto"><div>Another comment: ERR_BAD_FS might =
be a better fit given how it can be triggered.=C2=A0</div><div><br></div><d=
iv data-smartmail=3D"gmail_signature">Regards</div></div><br><div class=3D"=
gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 17 mai 2025, 14:=
09, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gma=
il.com" target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"auto"=
><div><div><br></div>Small comment, otherwise looks good<br><br><div class=
=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le sam. 17 mai 2025,=
 04:26, Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com" rel=3D"no=
referrer noreferrer" target=3D"_blank">adhamilt@gmail.com</a>&gt; a =C3=A9c=
rit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">Avoid attempting to defe=
rerence a NULL pointer to call read_symlink when the given filesystem does =
not provide a read_symlink function. This could be triggered if the calling=
 filesystem had a file marked as a symlink.<br>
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

--00000000000042491906355322b8--


--===============0172484318789956665==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0172484318789956665==--

