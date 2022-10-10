Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1ohvsP-00053a-UC
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 12:43:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:43694)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tphan@ventanamicro.com>)
 id 1ohvsO-0004zn-5x
 for grub-devel@gnu.org; Mon, 10 Oct 2022 12:43:36 -0400
Received: from mail-ed1-x52c.google.com ([2a00:1450:4864:20::52c]:44824)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tphan@ventanamicro.com>)
 id 1ohvsM-0004Y5-CV
 for grub-devel@gnu.org; Mon, 10 Oct 2022 12:43:35 -0400
Received: by mail-ed1-x52c.google.com with SMTP id g27so16670550edf.11
 for <grub-devel@gnu.org>; Mon, 10 Oct 2022 09:43:33 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ventanamicro.com; s=google;
 h=cc:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=4TdgzgBUMcd/FHSpzWqU8jtLA4ho99CkArug7vJb0uE=;
 b=H5nFtSpqduBtFNlEKSz2f60NiO4fxm5KfjstFV2914XB8YJJ1fD0NhcsbiAD/H1XJF
 IlVnvGobJ+M/rjfErTND6nVEDSvk4Bceh7TSk5EB9bo1haoWUhoUtksSzCzfUDeDffS8
 vfwuOnV4kD9cHSOynaxyJXrVja31rGZJIXrWkwABtLAe4KTBIe6q4olhTjXzb9b2PzoG
 ZfpAGb0/wxo4GIteLVIETgnovHfgScTYyE+RO/kCUzuBBX4tSWz4TwnperVxybnqlqSA
 dZoq7wWNfqAkHNAM0xfNoAGtQ31bBA/Z51iDDK2jspl0vVkSlM3CH1QZ9azTnvIvsXWM
 X+yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4TdgzgBUMcd/FHSpzWqU8jtLA4ho99CkArug7vJb0uE=;
 b=WFNdkwn7kU1/x0bIVi3rMGr0X1cds0bGiCQJ16yDsPl/AdkyKHaS7cZ1LMTaY60Ig5
 eEjHJBPdJga8g4oQN7N9equqlDOsDT30wm1AHopf2tAuulrDD2fwpv9ecCGqmxCGvPGJ
 qaMCE19mGwc9pno5SGWBwpAxO9qMWT+rJG7pSpNV+yH1wLDV/s/1q4UNDIBgqVTx4VAO
 UZaFxT5udlQK+vwlPOm5PIU2T8yoeM6fvGhNVteDEKgAEzsGPeg0ghmG2Y9IeSBNIEA8
 QU2XEff+euwHKsGcuAJhgWqJNx25GqtE3+ZtLyEagXBKRCQmTqXBgICFPSBmWCaP4jZT
 dg+A==
X-Gm-Message-State: ACrzQf04FnfUEKGDTN8QzTLbN6GdvtivO9VHi534d+JDLeCfLV9Cqv/j
 fB6sFfLZlSKgcJg31av4eoGkSIFXt7CKubgBtXDA2t/yhVM=
X-Received: by 2002:a50:ed85:0:b0:458:755b:d1c4 with SMTP id
 h5-20020a50ed85000000b00458755bd1c4mt11346607edr.413.1665420211834; Mon, 10
 Oct 2022 09:43:31 -0700 (PDT)
MIME-Version: 1.0
References: <20221003152600.n5gyqa3yichfapal@tomti.i.net-space.pl>
 <20221003182921.15998-1-tphan@ventanamicro.com>
In-Reply-To: <20221003182921.15998-1-tphan@ventanamicro.com>
From: Tuan Phan <tphan@ventanamicro.com>
Date: Mon, 10 Oct 2022 09:43:20 -0700
Message-ID: <CABYABGR-G=k02Uh48yZXL7VpHL85F9+g1b2zvw8NDDv-uFrfRA@mail.gmail.com>
Subject: Re: [PATCH v2] Fix __clzsi2 logic
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary="00000000000022209405eab0dc32"
Received-SPF: pass client-ip=2a00:1450:4864:20::52c;
 envelope-from=tphan@ventanamicro.com; helo=mail-ed1-x52c.google.com
X-Spam_score_int: -10
X-Spam_score: -1.1
X-Spam_bar: -
X-Spam_report: (-1.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 MISSING_HEADERS=1.021, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 10 Oct 2022 16:43:36 -0000

--00000000000022209405eab0dc32
Content-Type: text/plain; charset="UTF-8"

On Mon, Oct 3, 2022 at 11:30 AM Tuan Phan <tphan@ventanamicro.com> wrote:

> Fix the incorrect return value of __clzsi2 function.
>
> Fixes: e795b90 ("RISC-V: Add libgcc helpers for clz")
> Signed-off-by: Tuan Phan <tphan@ventanamicro.com>
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> ---
> V2: Drop redundant brackets
> Signed-off-by: Tuan Phan <tphan@ventanamicro.com>
> ---
>  grub-core/kern/compiler-rt.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c
> index 2057c2e0c..738bb8420 100644
> --- a/grub-core/kern/compiler-rt.c
> +++ b/grub-core/kern/compiler-rt.c
> @@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)
>
>    for (; j; j >>= 1)
>      {
> -      if ((temp = val) >> j)
> +      if (temp = (val >> j))
>          {
>            if (j == 1)
>              {
> --
> 2.25.1
>
>
Hi Daniel,
Any chances that this patch will be merged soon?

Thanks,

--00000000000022209405eab0dc32
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Mon, Oct 3, 2022 at 11:30 AM Tuan Phan=
 &lt;<a href=3D"mailto:tphan@ventanamicro.com">tphan@ventanamicro.com</a>&g=
t; wrote:<br></div><div class=3D"gmail_quote"><blockquote class=3D"gmail_qu=
ote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,20=
4);padding-left:1ex">Fix the incorrect return value of __clzsi2 function.<b=
r>
<br>
Fixes: e795b90 (&quot;RISC-V: Add libgcc helpers for clz&quot;)<br>
Signed-off-by: Tuan Phan &lt;<a href=3D"mailto:tphan@ventanamicro.com" targ=
et=3D"_blank">tphan@ventanamicro.com</a>&gt;<br>
Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com" ta=
rget=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
---<br>
V2: Drop redundant brackets<br>
Signed-off-by: Tuan Phan &lt;<a href=3D"mailto:tphan@ventanamicro.com" targ=
et=3D"_blank">tphan@ventanamicro.com</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/compiler-rt.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-rt.c<br=
>
index 2057c2e0c..738bb8420 100644<br>
--- a/grub-core/kern/compiler-rt.c<br>
+++ b/grub-core/kern/compiler-rt.c<br>
@@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)<br>
<br>
=C2=A0 =C2=A0for (; j; j &gt;&gt;=3D 1)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 if ((temp =3D val) &gt;&gt; j)<br>
+=C2=A0 =C2=A0 =C2=A0 if (temp =3D (val &gt;&gt; j))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (j =3D=3D 1)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
-- <br>
2.25.1<br>
<br></blockquote><div><br></div><div>Hi Daniel,</div><div>Any chances that =
this patch will be merged soon?=C2=A0</div><div><br></div><div>Thanks,</div=
></div></div>

--00000000000022209405eab0dc32--

