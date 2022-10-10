Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oi0a3-0007FO-Pc
	for mharc-grub-devel@gnu.org; Mon, 10 Oct 2022 17:44:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:52168)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tphan@ventanamicro.com>)
 id 1oi0a2-0007FF-1r
 for grub-devel@gnu.org; Mon, 10 Oct 2022 17:44:58 -0400
Received: from mail-ej1-x62a.google.com ([2a00:1450:4864:20::62a]:33374)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <tphan@ventanamicro.com>)
 id 1oi0a0-0005du-86
 for grub-devel@gnu.org; Mon, 10 Oct 2022 17:44:57 -0400
Received: by mail-ej1-x62a.google.com with SMTP id q9so23018753ejd.0
 for <grub-devel@gnu.org>; Mon, 10 Oct 2022 14:44:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=ventanamicro.com; s=google;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=TYKhg0RQC83M15mzi/qiVsxslCJp9eYqGPGeAPewEAQ=;
 b=HLh4uOuOH8Levkpgb7xn9ZH8j5c4aOmRhRDXCW56VfdzP2rWzN+ECmw2Ex+XVncdad
 NBBZ7+4rHBXGR43uCOUN+c9WoLJoyiU41ElBEqhgwgNMoVNE6Px++7EYLvug8xrtmEZC
 oO+EOa69mSnUrfdxYugxkWYe1VnxKLy+OzoMysnxEOWvrYMzxxNbHW6ud3R2w9Dx0joq
 i4PbVT9r1jsS8oCbUrFKgm/t3uDUPCvc9aQYHMq6fb3C3a2GvpXGbLYYNbtOdHw8+dfX
 zI4ZTR93EUlqBtd4Rx9ff6hr6uZHBmWCv3ZXKZ+zF/rvca8JGjF5gTOXHjoY6zcUQHVQ
 4fbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TYKhg0RQC83M15mzi/qiVsxslCJp9eYqGPGeAPewEAQ=;
 b=DYUP6dicddZAm5N8yM4H5ur1KWwdMNf2SF+Ud2V2bNk9OPCUXJsQZ/GHuo9WLn7+CN
 babyXDb3R9CRGSH/G0+fcF0eRgV6pdddcI0WTbT2fplRUirthmi/UBUWjCNfJIXDTiFe
 uxXZl2W8JEgQmFdMOXHFunLvnFnxHiPBbhGDESpzsJVR1dajxbiRYH0dxsBqKu95vtZB
 O464bhon1uHz/PFIkH01IA3HD8FkKHm8ZCWfD04ViAzpyKkVWXxhYAqv4lk81CthuAiB
 8Lp8eIoB/xeSTYMqRUmH6TD+w1yUhS9irYgSjsPvaMy/SK7kJkcS06/Jxl8y3Z2NVRCG
 EXRw==
X-Gm-Message-State: ACrzQf1ENEpx3VKOm8dTOin5VkY31Kdln25bZx5RsQIs5wgTWU52/KO6
 jbZKmPWggatyOGg6bTlQCqZLA32+dwvyCt/RAhz+x69l5lk=
X-Google-Smtp-Source: AMsMyM6a3lw8xnObxAM62H5mLBO7gpMoPGFw6VAPZDhMdmPpz3oSCAHdf9qlsMkBehdr9LYyuuLHrqUQYRQGlmDckxo=
X-Received: by 2002:a17:907:3e9a:b0:782:72be:7335 with SMTP id
 hs26-20020a1709073e9a00b0078272be7335mr15881378ejc.630.1665438294619; Mon, 10
 Oct 2022 14:44:54 -0700 (PDT)
MIME-Version: 1.0
References: <20221003152600.n5gyqa3yichfapal@tomti.i.net-space.pl>
 <20221003182921.15998-1-tphan@ventanamicro.com>
 <CABYABGR-G=k02Uh48yZXL7VpHL85F9+g1b2zvw8NDDv-uFrfRA@mail.gmail.com>
 <20221010202938.zdtnqosxfffbpsnd@tomti.i.net-space.pl>
In-Reply-To: <20221010202938.zdtnqosxfffbpsnd@tomti.i.net-space.pl>
From: Tuan Phan <tphan@ventanamicro.com>
Date: Mon, 10 Oct 2022 14:44:42 -0700
Message-ID: <CABYABGTvx3kkywnFH0W=uXw=v-_XVbh-DkGYC-rDM=fJq0VJQg@mail.gmail.com>
Subject: Re: [PATCH v2] Fix __clzsi2 logic
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000f2527c05eab511f9"
Received-SPF: pass client-ip=2a00:1450:4864:20::62a;
 envelope-from=tphan@ventanamicro.com; helo=mail-ej1-x62a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Mon, 10 Oct 2022 21:44:58 -0000

--000000000000f2527c05eab511f9
Content-Type: text/plain; charset="UTF-8"

On Mon, Oct 10, 2022 at 1:46 PM Daniel Kiper <dkiper@net-space.pl> wrote:

> On Mon, Oct 10, 2022 at 09:43:20AM -0700, Tuan Phan wrote:
> > On Mon, Oct 3, 2022 at 11:30 AM Tuan Phan <tphan@ventanamicro.com>
> wrote:
> >      Fix the incorrect return value of __clzsi2 function.
> >
> >      Fixes: e795b90 ("RISC-V: Add libgcc helpers for clz")
> >      Signed-off-by: Tuan Phan <tphan@ventanamicro.com>
> >      Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >      ---
> >      V2: Drop redundant brackets
> >      Signed-off-by: Tuan Phan <tphan@ventanamicro.com>
> >      ---
> >       grub-core/kern/compiler-rt.c | 2 +-
> >       1 file changed, 1 insertion(+), 1 deletion(-)
> >
> >      diff --git a/grub-core/kern/compiler-rt.c b/grub-core/kern/compiler-
> >      rt.c
> >      index 2057c2e0c..738bb8420 100644
> >      --- a/grub-core/kern/compiler-rt.c
> >      +++ b/grub-core/kern/compiler-rt.c
> >      @@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)
> >
> >         for (; j; j >>= 1)
> >           {
> >      -      if ((temp = val) >> j)
> >      +      if (temp = (val >> j))
> >               {
> >                 if (j == 1)
> >                   {
> >      --
> >      2.25.1
> >
> > Hi Daniel,
> > Any chances that this patch will be merged soon?
>
> It has been merged together with other patches last week.
>
> Daniel
>
Awesome, thanks!

--000000000000f2527c05eab511f9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Mon, Oct 10, 2022 at 1:46 PM Daniel Ki=
per &lt;<a href=3D"mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; =
wrote:<br></div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote=
" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);=
padding-left:1ex">On Mon, Oct 10, 2022 at 09:43:20AM -0700, Tuan Phan wrote=
:<br>
&gt; On Mon, Oct 3, 2022 at 11:30 AM Tuan Phan &lt;<a href=3D"mailto:tphan@=
ventanamicro.com" target=3D"_blank">tphan@ventanamicro.com</a>&gt; wrote:<b=
r>
&gt;=C2=A0 =C2=A0 =C2=A0 Fix the incorrect return value of __clzsi2 functio=
n.<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 Fixes: e795b90 (&quot;RISC-V: Add libgcc helpers f=
or clz&quot;)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 Signed-off-by: Tuan Phan &lt;<a href=3D"mailto:tph=
an@ventanamicro.com" target=3D"_blank">tphan@ventanamicro.com</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:da=
niel.kiper@oracle.com" target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 ---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 V2: Drop redundant brackets<br>
&gt;=C2=A0 =C2=A0 =C2=A0 Signed-off-by: Tuan Phan &lt;<a href=3D"mailto:tph=
an@ventanamicro.com" target=3D"_blank">tphan@ventanamicro.com</a>&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 ---<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0grub-core/kern/compiler-rt.c | 2 +-<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A01 file changed, 1 insertion(+), 1 deletion(-=
)<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 diff --git a/grub-core/kern/compiler-rt.c b/grub-c=
ore/kern/compiler-<br>
&gt;=C2=A0 =C2=A0 =C2=A0 rt.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0 index 2057c2e0c..738bb8420 100644<br>
&gt;=C2=A0 =C2=A0 =C2=A0 --- a/grub-core/kern/compiler-rt.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0 +++ b/grub-core/kern/compiler-rt.c<br>
&gt;=C2=A0 =C2=A0 =C2=A0 @@ -431,7 +431,7 @@ __clzsi2 (grub_uint32_t val)<b=
r>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (; j; j &gt;&gt;=3D 1)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 -=C2=A0 =C2=A0 =C2=A0 if ((temp =3D val) &gt;&gt; =
j)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 +=C2=A0 =C2=A0 =C2=A0 if (temp =3D (val &gt;&gt; j=
))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (j =3D=
=3D 1)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 --<br>
&gt;=C2=A0 =C2=A0 =C2=A0 2.25.1<br>
&gt;<br>
&gt; Hi Daniel,<br>
&gt; Any chances that this patch will be merged soon?=C2=A0<br>
<br>
It has been merged together with other patches last week.<br>
<br>
Daniel<br></blockquote><div>Awesome, thanks!=C2=A0</div></div></div>

--000000000000f2527c05eab511f9--

