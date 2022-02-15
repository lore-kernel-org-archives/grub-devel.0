Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nK6aL-0008Hq-6P
	for mharc-grub-devel@gnu.org; Tue, 15 Feb 2022 17:46:13 -0500
Received: from eggs.gnu.org ([209.51.188.92]:53568)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nsane457@gmail.com>)
 id 1nK6aJ-0008Dl-0b
 for grub-devel@gnu.org; Tue, 15 Feb 2022 17:46:11 -0500
Received: from [2a00:1450:4864:20::429] (port=38690
 helo=mail-wr1-x429.google.com)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nsane457@gmail.com>)
 id 1nK6aH-00044I-53
 for grub-devel@gnu.org; Tue, 15 Feb 2022 17:46:10 -0500
Received: by mail-wr1-x429.google.com with SMTP id d27so458159wrb.5
 for <grub-devel@gnu.org>; Tue, 15 Feb 2022 14:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=CCBTQpuaVHLlPWtGq3QuBqvWQLlYDQBpXqWuDqN3eH8=;
 b=olFElY7bmbpWG3zGdsj/ScIgCYBBBBOV8mV0M/RAtTAj9YDsUcIvIssOKHqhZ5m5fH
 RZEpXbcG1WQTUE20RAyQk13UUFU/9NcuCBD0FCM02QQdzlyHZ4zO6R6I+wCQi/tRKwYn
 P2zefpbsFnNW66deYnDqekVHGCSZHsggOq2pBqcCKag7iy2I3lHyboRl6GplH5u1kCy5
 8H89uScUfVni4C6zQ8nGPK1ywmgGH19GHDMhtIaKUBy1d7ckaHEz4jd7IeGrQRhq/yb2
 PHjJ8exsA57qSjriufkfge7tuY5b06EiIwXRUrrOCHh1BvVTK7T3+Vje5EIB/gkqGrBA
 ewSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=CCBTQpuaVHLlPWtGq3QuBqvWQLlYDQBpXqWuDqN3eH8=;
 b=UxODtFvDc+tgH2a8IyL5ZYB9Yp5r9NzN9ZNeHVjj05p4KRvq10Jp7ihom9YhppSjSy
 u0O3/kyd0qy8Pu6MGii52F+LoH5jzbbqpUOfNpx5+XZ/IkSbDzEfmBIJF8AMC9IQDHnn
 1a7NtqWNm5pjCzutLV/CwUtgnUf16RYYpC7UsnqfuNIuPLjLH5wJ3h8BSG6eJcJHDsto
 yQAlcDhA5+wxg3UHRs+RwUCPFgC2nFre7bxxVPM1BU7Lbv3kpKkhtRo6gTEyFFSeifLX
 u5rTEo3/QRvR71mB/5ksuDpFLZssE//m7j/u+KjMp8Lxro61fpy0yvei7M0dr50Xy4/o
 1dlQ==
X-Gm-Message-State: AOAM531JqlBKBBpEji+5SDuIixWtP15At0BM9aENlifp7xc+UUhOVyhq
 0NAe4v2TmatMuk1AWLrqAYOXs4mteuPeoFDsDQdJN7ePtLY=
X-Google-Smtp-Source: ABdhPJyRjHGJXgNXHjGDkJA1ArCuMGz3ByBCJYtVFm+l4o99jyZ2cyVu4eaGx/7AJ/fXDJyfM43wgCFz6SAJxXa9Ga8=
X-Received: by 2002:adf:f844:0:b0:1e3:1cf9:5ba with SMTP id
 d4-20020adff844000000b001e31cf905bamr118856wrq.552.1644965167143; Tue, 15 Feb
 2022 14:46:07 -0800 (PST)
MIME-Version: 1.0
References: <20211222044745.883067-1-plevine457@gmail.com>
In-Reply-To: <20211222044745.883067-1-plevine457@gmail.com>
From: P Levine <plevine457@gmail.com>
Date: Tue, 15 Feb 2022 17:45:31 -0500
Message-ID: <CADX8ZBLdf9Z8jk9yrJNOP0kjX+8cSm=HSjLAkwmnQUkkJu9Cxw@mail.gmail.com>
Subject: Re: [PATCH] 30_os-prober: Properly handle multiple initrd paths
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000749f7b05d8164cac"
X-Host-Lookup-Failed: Reverse DNS lookup failed for 2a00:1450:4864:20::429
 (failed)
Received-SPF: pass client-ip=2a00:1450:4864:20::429;
 envelope-from=nsane457@gmail.com; helo=mail-wr1-x429.google.com
X-Spam_score_int: -1
X-Spam_score: -0.2
X-Spam_bar: /
X-Spam_report: (-0.2 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 PDS_HP_HELO_NORDNS=0.904, RCVD_IN_DNSWL_NONE=-0.0001, RDNS_NONE=0.793,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Tue, 15 Feb 2022 22:46:11 -0000

--000000000000749f7b05d8164cac
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 21, 2021 at 11:47 PM Peter Levine <plevine457@gmail.com> wrote:

> os-prober now effectively handles multiple paths passed to initrd, but
> grub-mkconfig still truncates off any subsequent space-delimited paths.
>
> Support proper parsing of space-delimited initrd paths passed from
> os-prober for distributions, like Manjaro, that require it.
>
> Closes 47681
>
> Signed-off-by: Peter Levine <plevine457@gmail.com>
> ---
>  util/grub.d/30_os-prober.in | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/util/grub.d/30_os-prober.in b/util/grub.d/30_os-prober.in
> index 5984e92d2..daa603778 100644
> --- a/util/grub.d/30_os-prober.in
> +++ b/util/grub.d/30_os-prober.in
> @@ -210,7 +210,7 @@ EOF
>          LBOOT="`echo ${LINUX} | cut -d ':' -f 2`"
>          LLABEL="`echo ${LINUX} | cut -d ':' -f 3 | tr '^' ' '`"
>          LKERNEL="`echo ${LINUX} | cut -d ':' -f 4`"
> -        LINITRD="`echo ${LINUX} | cut -d ':' -f 5`"
> +        LINITRD="`echo ${LINUX} | cut -d ':' -f 5 | tr '^' ' '`"
>          LPARAMS="`echo ${LINUX} | cut -d ':' -f 6- | tr '^' ' '`"
>
>          if [ -z "${LLABEL}" ] ; then
> --
> 2.34.1
>
>
Any feedback?

--000000000000749f7b05d8164cac
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-family:tahoma,sans-serif;font-size:small"><span style=3D"font-family:Aria=
l,Helvetica,sans-serif">On Tue, Dec 21, 2021 at 11:47 PM Peter Levine &lt;<=
a href=3D"mailto:plevine457@gmail.com" target=3D"_blank">plevine457@gmail.c=
om</a>&gt; wrote:</span><br></div></div><div class=3D"gmail_quote"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex">os-prober now effectively handles=
 multiple paths passed to initrd, but<br>
grub-mkconfig still truncates off any subsequent space-delimited paths.<br>
<br>
Support proper parsing of space-delimited initrd paths passed from<br>
os-prober for distributions, like Manjaro, that require it.<br>
<br>
Closes 47681<br>
<br>
Signed-off-by: Peter Levine &lt;<a href=3D"mailto:plevine457@gmail.com" tar=
get=3D"_blank">plevine457@gmail.com</a>&gt;<br>
---<br>
=C2=A0util/grub.d/<a href=3D"http://30_os-prober.in" rel=3D"noreferrer" tar=
get=3D"_blank">30_os-prober.in</a> | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/util/grub.d/<a href=3D"http://30_os-prober.in" rel=3D"noreferr=
er" target=3D"_blank">30_os-prober.in</a> b/util/grub.d/<a href=3D"http://3=
0_os-prober.in" rel=3D"noreferrer" target=3D"_blank">30_os-prober.in</a><br=
>
index 5984e92d2..daa603778 100644<br>
--- a/util/grub.d/<a href=3D"http://30_os-prober.in" rel=3D"noreferrer" tar=
get=3D"_blank">30_os-prober.in</a><br>
+++ b/util/grub.d/<a href=3D"http://30_os-prober.in" rel=3D"noreferrer" tar=
get=3D"_blank">30_os-prober.in</a><br>
@@ -210,7 +210,7 @@ EOF<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0LBOOT=3D&quot;`echo ${LINUX} | cut -d &#3=
9;:&#39; -f 2`&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0LLABEL=3D&quot;`echo ${LINUX} | cut -d &#=
39;:&#39; -f 3 | tr &#39;^&#39; &#39; &#39;`&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0LKERNEL=3D&quot;`echo ${LINUX} | cut -d &=
#39;:&#39; -f 4`&quot;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 LINITRD=3D&quot;`echo ${LINUX} | cut -d &#39;:=
&#39; -f 5`&quot;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 LINITRD=3D&quot;`echo ${LINUX} | cut -d &#39;:=
&#39; -f 5 | tr &#39;^&#39; &#39; &#39;`&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0LPARAMS=3D&quot;`echo ${LINUX} | cut -d &=
#39;:&#39; -f 6- | tr &#39;^&#39; &#39; &#39;`&quot;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if [ -z &quot;${LLABEL}&quot; ] ; then<br=
>
-- <br>
2.34.1<br>
<br></blockquote><div>=C2=A0<br></div><div><span class=3D"gmail_default" st=
yle=3D"font-family:tahoma,sans-serif;font-size:small">Any feedback?</span>=
=C2=A0</div></div></div>

--000000000000749f7b05d8164cac--

