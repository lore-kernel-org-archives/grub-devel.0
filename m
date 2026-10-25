Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DA3F606A31A
	for <grub-devel@archiver.kernel.org>; Sun, 25 Oct 2026 23:02:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20251104 header.b=JM6jOIBL
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xL7EV-0004pV-Dw; Sun, 25 Oct 2026 19:02:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1xL7EN-0004op-I7
 for grub-devel@gnu.org; Sun, 25 Oct 2026 19:02:25 -0400
Received: from mail-ej1-x629.google.com ([2a00:1450:4864:20::629])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1xL7EL-0000rm-25
 for grub-devel@gnu.org; Sun, 25 Oct 2026 19:02:22 -0400
Received: by mail-ej1-x629.google.com with SMTP id
 a640c23a62f3a-c4677aad67bso257581466b.0
 for <grub-devel@gnu.org>; Sun, 25 Oct 2026 16:02:20 -0700 (PDT)
ARC-Seal: i=1; a=rsa-sha256; t=1792969338; cv=none;
 d=google.com; s=arc-20260327;
 b=cIk5JIzDTp7RMCQkrA7Jw1J0DkOptEz9TVrlknEUcQpIeTTIjRXBhKa9j8JlNI6/5p
 +pg397mJC+wsHJchHxYMTWJ0SHk/YHG/5ObEisuk+ECkVBi6RYovjRIhiAQGZq0znkf3
 +sPU4dIcfqRIeasUoz04SiNJNPdIiRvVKzP+KXmMi1ZH5lLWRyvhnCjhv3Li0RXCBGsa
 M9myIVlFTrAVj7rzehNEYCZVFsY84vj0JD3TrG6Ct6hcXAe6foFmG/OHNNPD5Wi/xVdd
 yMGTnoQ5c11xeQyV5siMM6qKlZZ1Bm8E+n/cJZ2Ftc2oQ2TVmvvYbAR4uqnn6WCRDE2X
 2ipw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=gIlKe4YrfsB2Tb+UDOTE53t/vg2U0inpf+WZeUrIdIE=;
 fh=H2+J4vsQr8sh9zB60cfZBJFrsRSWHGBeFvXtazuKsSs=;
 b=ANhr2icod/lLyh+gPuwnY0LCem0LdGFx4v8OdEM3Hf4tzHqsy5y44Xq/HeQ6JGfi0p
 afpumokBZL86GcScFGK0oGMyFrZYOkpGSxoXqVF5DJGICVIyiXMx8iM7dxn0aJrmmSH0
 643J9k6sAQeufrPxxOk1FPfnjIIXZyk7H200ScrVlc8drsA7gC+l2+fKgnDAU4bcneds
 qA/M/I3W2tIF6GPNV+wbdfMA3K9tqGpszIY3qPtOuh+i5ddSG1OMkFPuUjW1rQ+/EB68
 vq4LDYtdenUyWbhu8wttCIIfU7F9c7HvZPglnKIBjUXcW0CobtMpFYL18tJkExD4+yis
 O09g==; darn=gnu.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20251104; t=1792969338; x=1793574138; darn=gnu.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gIlKe4YrfsB2Tb+UDOTE53t/vg2U0inpf+WZeUrIdIE=;
 b=JM6jOIBLfHIgFf4xdNboRU47DQ05F4DaGTGt/g9V5pltjwsPEVoPLTThE+3eSGde7g
 jf5tAKsV2Lm56tUcSohp3H3rwtmnFoQoTckp5dRuwubPDUl29aYGFRRkB0Ox1VMEImEF
 kxPcSUrEKj4w440I9UEpOZnIjtkKoNFTwoTTtWuoPWOy4L3F+O6R1VeYRfr9iB11DV7s
 tgWP7hTy+PWcK7tp8tjvjQMQxYWdLHn2Ai7rimW4X+salgiHLTDvW5+jOAfpCwNtmhyQ
 +eBgfsTFSIV1RUIMQMcp7sVUkOBonJ/axHmUX8dnIgBDF76WV6bFmyrP6S/t2jnRxVYe
 /FXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1792969338; x=1793574138;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gIlKe4YrfsB2Tb+UDOTE53t/vg2U0inpf+WZeUrIdIE=;
 b=iOK3sG61Rj4W9NjzgYYyH4PnbIeYr4mcAeX/F59abCH4AuhSIJLzujJGsP5csjLkcj
 HVAO7kafdQOU3mwobCEQRG2XahFcC+2AQF4DK0h0Op40gjdc7/zukJtomiaBDK2B9KKD
 QCXNXOgNk9m2bobJ6bjyLFe2IfwZVmpR25ARc2qv2y5YwRcQf77f10DCpWDTeWedYFVG
 GAEKEaPGtbssFtRWVivn2arbwSoMONMmLFmCfN3nEV6wjUMN1E+JSGB1Ing1poQ/TGx8
 4210BTW2Cr8UI5wunG0fV2a3tl8luJmxRjgSpSaQ43QlnrPa9219vHNEs/rQdTjcvxOn
 OBgg==
X-Gm-Message-State: AFq9FYJXb1qIrdx6SWKejsZkMUOA7CZXehVR6TCQjRX/vNGdN9/o4W9z
 gQe90m74qXnewmnulwf0wmN7m3m9nqr7IldLfF3IPcRTffcNsH7U5o+xJi2zAmz7RevQ3Pgvrb1
 LcS1EC9Zkf12mlm/i/KEEjb0/Q4xBnyNaHYUp
X-Gm-Gg: AYBFou1xLxXcFDGqhmMLUuPi1FTI50BJ028MQxr2YZed05Sw87W80CP6ovjUh74pszy
 k3ohp7sfn90aHO58EPv/8qZoue/VqcQBalHARG0RuLQ0b8jxkSI4fXT6e7HCoSr50hoT8vzqVAf
 k6fU4KguC3/KdH/Al0nrTJntYqV+r2DL4PMsbEqjrQWvN8eI0DU+BGNQmc0Ovqh8n41r6cNimB6
 UZlEPGy/aq39RNtOVWH9y1WRbCVo83ifvpXof94f4kNryWP/bSKk4aJifahx+p8PywMvGEan2Nh
 SsN/K6lGOaziBl8qsJY7KyjSHpu5IdPsYPrIDKHdB+wbg86gv87Ealsn/3M3Yvb1CArsbbdMIKB
 rnBZiyQ9NqtBpLieyShrKSyoYEqmehtAodCJkixwX7FIra1wPUzIeWK1A52j36Wz+U0qmOq0=
X-Received: by 2002:a17:907:3ccc:b0:c29:f5d8:9c75 with SMTP id
 a640c23a62f3a-c46bde7eabemr634495366b.36.1792969338100; Sun, 25 Oct 2026
 16:02:18 -0700 (PDT)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <EDEA409A2CDF82B4+20261025054135.293313-1-git@yuzi.dev>
In-Reply-To: <EDEA409A2CDF82B4+20261025054135.293313-1-git@yuzi.dev>
From: Andrew Hamilton <adhamilt@gmail.com>
Date: Sun, 25 Oct 2026 18:02:06 -0500
X-Gm-Features: AclHuK_vhkbYkreVuMtDO1upFJI9VqfroR8ZkAGzB9UMUoQr0udLJqbglfmV9M4
Message-ID: <CA+04=DZiEhaZtA-anh0hRo1GTgzw3aPgiS1OmKypdyKegK89qw@mail.gmail.com>
Subject: Re: [PATCH] fs/ntfs: Bound run list offset by attribute length in
 read_data()
To: YuziO2 <git@yuzi.dev>
Cc: grub-devel@gnu.org, Daniel Kiper <daniel.kiper@oracle.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::629;
 envelope-from=adhamilt@gmail.com; helo=mail-ej1-x629.google.com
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
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============4098193598313547766=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_ADSP_CUSTOM_MED,
	DKIM_INVALID,DKIM_SIGNED,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,HTML_MESSAGE,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4098193598313547766==
Content-Type: multipart/alternative; boundary="0000000000007da04c065eb23411"

--0000000000007da04c065eb23411
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

GRUB development has moved to freedesktop.org. Please submit patches there.

https://gitlab.freedesktop.org/gnu-grub/grub/

Thanks,
Andrew

On Sun, Oct 25, 2026 at 12:42=E2=80=AFAM YuziO2 <git@yuzi.dev> wrote:

> Commit 8c95307a0 (fs/ntfs: Correct possible access violations) added a
> check that the run list offset of a non-resident attribute stays inside
> the attribute. However, end_ptr is computed as pa + len, where len is
> the number of bytes the caller asked to read, not the length of the
> attribute. Any read shorter than the run list offset (0x40 for an
> unnamed $DATA attribute) therefore fails with "run offset out of range",
> even on a valid file system.
>
> Most readers go through bufio and request larger blocks, so they are not
> affected. Unbuffered small reads are: "file --is-hibernated-hiberfil"
> reads 4 bytes and so always returns false for hiberfil.sys on a real
> Windows installation, where the file is non-resident.
>
> Use the attribute length from the attribute header instead. The existing
> check against at->end still keeps the run list inside the MFT record
> buffer.
>
> Fixes: 8c95307a0 (fs/ntfs: Correct possible access violations)
> Signed-off-by: YuziO2 <git@yuzi.dev>
> ---
> Tested on x86_64-efi in QEMU/OVMF with a full build of master (this patch
> on top of b07cc37ca, default -Werror), against a small NTFS volume holdin=
g
> non-resident files:
>
>                                          before    after
>   file --is-hibernated-hiberfil (HIBR)   false*    true
>   source of a 2 KiB config file          ok        ok
>   loadfont of a pf2 font                 ok        ok
>   background_image of a PNG              ok        ok
>
>   * error: ../../grub-core/fs/ntfs.c:read_data:722:run offset out of rang=
e.
>
> The same before/after results were obtained with GRUB 2.14.
>
> On real hardware, a 4 KiB read of the non-resident, 13 GB hiberfil.sys of
> a hibernated Windows installation returns the HIBR signature.
>
>  grub-core/fs/ntfs.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c
> index bb3cec4e6..986adc44d 100644
> --- a/grub-core/fs/ntfs.c
> +++ b/grub-core/fs/ntfs.c
> @@ -683,7 +683,7 @@ read_data (struct grub_ntfs_attr *at, grub_uint8_t
> *pa, grub_uint8_t *dest,
>            grub_disk_read_hook_t read_hook, void *read_hook_data)
>  {
>    struct grub_ntfs_rlst cc, *ctx;
> -  grub_uint8_t *end_ptr =3D (pa + len);
> +  grub_uint8_t *end_ptr =3D pa + u32at (pa, 4);
>    grub_uint16_t run_offset;
>
>    if (len =3D=3D 0)
>
> base-commit: b07cc37ca64fe99260884e7325abc333374e098b
> --
> 2.55.0
>
>

--0000000000007da04c065eb23411
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Hello,<br></div><div dir=3D"auto"><br></div><div dir=3D"a=
uto"><div style=3D"font-size:inherit"><span style=3D"color:rgb(0,0,0);font-=
family:-apple-system,&quot;sans-serif&quot;;font-size:inherit;font-style:no=
rmal;font-weight:400;letter-spacing:normal;text-indent:0px;text-transform:n=
one;white-space:normal;word-spacing:1px;text-decoration:none;float:none;dis=
play:inline!important">GRUB development has moved to=C2=A0</span><a href=3D=
"http://freedesktop.org/" style=3D"color:rgb(66,133,244);font-family:-apple=
-system,&quot;sans-serif&quot;;font-size:inherit;font-style:normal;font-wei=
ght:400;letter-spacing:normal;text-indent:0px;text-transform:none;white-spa=
ce:normal;word-spacing:1px">freedesktop.org</a><span style=3D"color:rgb(0,0=
,0);font-family:-apple-system,&quot;sans-serif&quot;;font-size:inherit;font=
-style:normal;font-weight:400;letter-spacing:normal;text-indent:0px;text-tr=
ansform:none;white-space:normal;word-spacing:1px;text-decoration:none;float=
:none;display:inline!important">. Please submit patches there.</span><br st=
yle=3D"color:rgb(0,0,0);font-family:-apple-system,&quot;sans-serif&quot;;fo=
nt-size:inherit;font-style:normal;font-weight:400;letter-spacing:normal;tex=
t-indent:0px;text-transform:none;white-space:normal;word-spacing:1px;text-d=
ecoration:none"><br style=3D"color:rgb(0,0,0);font-family:-apple-system,&qu=
ot;sans-serif&quot;;font-size:inherit;font-style:normal;font-weight:400;let=
ter-spacing:normal;text-indent:0px;text-transform:none;white-space:normal;w=
ord-spacing:1px;text-decoration:none"><a href=3D"https://gitlab.freedesktop=
.org/gnu-grub/grub/" style=3D"color:rgb(66,133,244);font-family:-apple-syst=
em,&quot;sans-serif&quot;;font-size:inherit;font-style:normal;font-weight:4=
00;letter-spacing:normal;text-indent:0px;text-transform:none;white-space:no=
rmal;word-spacing:1px">https://gitlab.freedesktop.org/gnu-grub/grub/</a></d=
iv><br></div><div dir=3D"auto">Thanks,</div><div dir=3D"auto">Andrew</div><=
div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" c=
lass=3D"gmail_attr">On Sun, Oct 25, 2026 at 12:42=E2=80=AFAM YuziO2 &lt;<a =
href=3D"mailto:git@yuzi.dev">git@yuzi.dev</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc so=
lid;padding-left:1ex">Commit 8c95307a0 (fs/ntfs: Correct possible access vi=
olations) added a<br>
check that the run list offset of a non-resident attribute stays inside<br>
the attribute. However, end_ptr is computed as pa + len, where len is<br>
the number of bytes the caller asked to read, not the length of the<br>
attribute. Any read shorter than the run list offset (0x40 for an<br>
unnamed $DATA attribute) therefore fails with &quot;run offset out of range=
&quot;,<br>
even on a valid file system.<br>
<br>
Most readers go through bufio and request larger blocks, so they are not<br=
>
affected. Unbuffered small reads are: &quot;file --is-hibernated-hiberfil&q=
uot;<br>
reads 4 bytes and so always returns false for hiberfil.sys on a real<br>
Windows installation, where the file is non-resident.<br>
<br>
Use the attribute length from the attribute header instead. The existing<br=
>
check against at-&gt;end still keeps the run list inside the MFT record<br>
buffer.<br>
<br>
Fixes: 8c95307a0 (fs/ntfs: Correct possible access violations)<br>
Signed-off-by: YuziO2 &lt;<a href=3D"mailto:git@yuzi.dev" target=3D"_blank"=
>git@yuzi.dev</a>&gt;<br>
---<br>
Tested on x86_64-efi in QEMU/OVMF with a full build of master (this patch<b=
r>
on top of b07cc37ca, default -Werror), against a small NTFS volume holding<=
br>
non-resident files:<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0be=
fore=C2=A0 =C2=A0 after<br>
=C2=A0 file --is-hibernated-hiberfil (HIBR)=C2=A0 =C2=A0false*=C2=A0 =C2=A0=
 true<br>
=C2=A0 source of a 2 KiB config file=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ok=
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ok<br>
=C2=A0 loadfont of a pf2 font=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0ok=C2=A0 =C2=A0 =C2=A0 =C2=A0 ok<br>
=C2=A0 background_image of a PNG=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 ok=C2=A0 =C2=A0 =C2=A0 =C2=A0 ok<br>
<br>
=C2=A0 * error: ../../grub-core/fs/ntfs.c:read_data:722:run offset out of r=
ange.<br>
<br>
The same before/after results were obtained with GRUB 2.14.<br>
<br>
On real hardware, a 4 KiB read of the non-resident, 13 GB hiberfil.sys of<b=
r>
a hibernated Windows installation returns the HIBR signature.<br>
<br>
=C2=A0grub-core/fs/ntfs.c | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/ntfs.c b/grub-core/fs/ntfs.c<br>
index bb3cec4e6..986adc44d 100644<br>
--- a/grub-core/fs/ntfs.c<br>
+++ b/grub-core/fs/ntfs.c<br>
@@ -683,7 +683,7 @@ read_data (struct grub_ntfs_attr *at, grub_uint8_t *pa,=
 grub_uint8_t *dest,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_read_hook_t read_hook, v=
oid *read_hook_data)<br>
=C2=A0{<br>
=C2=A0 =C2=A0struct grub_ntfs_rlst cc, *ctx;<br>
-=C2=A0 grub_uint8_t *end_ptr =3D (pa + len);<br>
+=C2=A0 grub_uint8_t *end_ptr =3D pa + u32at (pa, 4);<br>
=C2=A0 =C2=A0grub_uint16_t run_offset;<br>
<br>
=C2=A0 =C2=A0if (len =3D=3D 0)<br>
<br>
base-commit: b07cc37ca64fe99260884e7325abc333374e098b<br>
-- <br>
2.55.0<br>
<br>
</blockquote></div></div>

--0000000000007da04c065eb23411--


--===============4098193598313547766==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============4098193598313547766==--

