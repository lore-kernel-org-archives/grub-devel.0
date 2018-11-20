Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gPBBi-0000Wa-OA
	for mharc-grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38443)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1gPBBf-0000UK-UC
	for grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:52 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1gPBBc-0002ad-Jl
	for grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:50 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:36491)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1gPBBc-0002ZQ-8M
	for grub-devel@gnu.org; Tue, 20 Nov 2018 13:55:48 -0500
Received: by mail-ed1-x541.google.com with SMTP id f23so2862075edb.3
	for <grub-devel@gnu.org>; Tue, 20 Nov 2018 10:55:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=Hf4ACADb85c8LdV3v+Dj6AnQwYkP+FDcTzNBZUrDASQ=;
	b=TVeJcLrqByt5dgkPPePX6LxInIMpT4XTdwnfbggbRR/2+QPIgiLo0LtD3/gssfjRWl
	fdc+fT9znapTGeA3fFcaXdCk14oQVd/RcvXJCn7gP+g4jScgstsoDjJrHWfDoemBviaa
	Y5BRttUyq3QULH/zcWv3QYu98IkMVdCirjaJiMf1k5swJG4rKG8VWW9V0Duk3nf7TEOV
	iNxXldKtUHT7jsZezQfqDIlgO7lfohRusX2Wxt8QwSx2spCS2CbJYu8bzGr/Ix2hEr3e
	e0f+ZkwnaNgBZvXlVa0KaXZbI4e8xQqlP3EPGjxD/Y9Qgpu1Xm/V63jwT/kkA/1uqYmT
	wgJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=Hf4ACADb85c8LdV3v+Dj6AnQwYkP+FDcTzNBZUrDASQ=;
	b=Dqb1HcFlFM0a8Jj1217wUVBkIv0BKBi8zjTiPyj6jEoafuN+rGEFXTiSpGM3/F5ZIE
	q8vbPV80Ton+HC1/IW1z4MUuJivCbcR5dxP0HK6JHknVtN1+/TebaIACGK0h3lYkVUFP
	An1b/F+1I2+jJjTGNsZ+AAuSH3rXGR19khjcdLGzPJlQm2zWWCkHNGpmPbzduN8boPGc
	3DfGj/EKzLKE1tZbIDLzfwxQtwHkJ3LstiQ7G/YAo1i2RVBCcrQMEy7PJPbkgoOTKwsP
	sE1ngU4T/RMUGjvk54ri4gsHQQmCD/8PxbmdiMgccCFqSuaoXJMGftJ/wlDDMQ0B++nu
	mKcg==
X-Gm-Message-State: AGRZ1gKikJs9pnu5xHvF5XieEDCntHXT220L8Hz9w7j+Ih0MX7jTG7xj
	iuWjySKQUltYCq/cs1nOto8q348Ea2QMx9QxVJK/BAmB
X-Google-Smtp-Source: AJdET5de3p8qN4qr1X/5IkWd5KeRB2wXNVwL64H83ZcHn9rXZyvtWkvuWBhnp5l1ItwU9j159dM1rS8+z+mV0zTP5/M=
X-Received: by 2002:a17:906:406:: with SMTP id
	d6-v6mr2815666eja.197.1542740146537; 
	Tue, 20 Nov 2018 10:55:46 -0800 (PST)
MIME-Version: 1.0
References: <20181114192919.24655-1-leif.lindholm@linaro.org>
	<CADyBb7uFY5dmc8buKtR9P530FxcNkAREB6RsouPRD5TYxz8TCg@mail.gmail.com>
	<20181116140737.wuox7v63y6lt2ymt@tomti.i.net-space.pl>
	<20181120104656.GN3513@dell>
	<20181120113819.GS3513@dell> <20181120123701.GW3513@dell>
In-Reply-To: <20181120123701.GW3513@dell>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 20 Nov 2018 19:55:35 +0100
Message-ID: <CAEaD8JOx+Oed-AfJaAE4j-u=5PDGR1+QycS7GEQu50=5a_L8mQ@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_v3_=28part_2=29=5D_generic=2Fblocklist=3A_Fix_impli?=
	=?UTF-8?Q?cit_declaration_of_function_=E2=80=98grub=5Ffile=5Ffilter=5Fdisable=5Fcomp?=
	=?UTF-8?Q?ression=27?=
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Daniel Kiper <dkiper@net-space.pl>, Fu Wei Fu <fu.wei@linaro.org>, 
	Julien Grall <julien.grall@arm.com>,
	Leif Lindholm <leif.lindholm@linaro.org>
Content-Type: multipart/alternative; boundary="0000000000006a4c97057b1d2e97"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 20 Nov 2018 18:55:53 -0000

--0000000000006a4c97057b1d2e97
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM

On Tue, 20 Nov 2018, 14:40 Lee Jones, <lee.jones@linaro.org> wrote:

> From: Lee Jones <lee.jones@linaro.org>
>
> generic/blocklist: Fix implicit declaration of function
> =E2=80=98grub_file_filter_disable_compression'
>
> grub_file_filter_disable_compression() no longer exists.
>
> Signed-off-by: Lee Jones <lee.jones@linaro.org>
>
> diff --git a/grub-core/osdep/generic/blocklist.c
> b/grub-core/osdep/generic/blocklist.c
> index 74024fd06..43186949d 100644
> --- a/grub-core/osdep/generic/blocklist.c
> +++ b/grub-core/osdep/generic/blocklist.c
> @@ -59,8 +59,7 @@ grub_install_get_blocklist (grub_device_t root_dev,
>
>        grub_disk_cache_invalidate_all ();
>
> -      grub_file_filter_disable_compression ();
> -      file =3D grub_file_open (core_path_dev);
> +      file =3D grub_file_open (core_path_dev, FILE_TYPE_NO_DECOMPRESS);
>        if (file)
>         {
>           if (grub_file_size (file) !=3D core_size)
> @@ -117,8 +116,7 @@ grub_install_get_blocklist (grub_device_t root_dev,
>
>    grub_file_t file;
>    /* Now read the core image to determine where the sectors are.  */
> -  grub_file_filter_disable_compression ();
> -  file =3D grub_file_open (core_path_dev);
> +  file =3D grub_file_open (core_path_dev, FILE_TYPE_NO_DECOMPRESS);
>    if (! file)
>      grub_util_error ("%s", grub_errmsg);
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006a4c97057b1d2e97
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, 20 Nov 2018=
, 14:40 Lee Jones, &lt;<a href=3D"mailto:lee.jones@linaro.org">lee.jones@li=
naro.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Lee J=
ones &lt;<a href=3D"mailto:lee.jones@linaro.org" target=3D"_blank">lee.jone=
s@linaro.org</a>&gt;<br>
<br>
generic/blocklist: Fix implicit declaration of function =E2=80=98grub_file_=
filter_disable_compression&#39;<br>
<br>
grub_file_filter_disable_compression() no longer exists.<br>
<br>
Signed-off-by: Lee Jones &lt;<a href=3D"mailto:lee.jones@linaro.org" target=
=3D"_blank">lee.jones@linaro.org</a>&gt;<br>
<br>
diff --git a/grub-core/osdep/generic/blocklist.c b/grub-core/osdep/generic/=
blocklist.c<br>
index 74024fd06..43186949d 100644<br>
--- a/grub-core/osdep/generic/blocklist.c<br>
+++ b/grub-core/osdep/generic/blocklist.c<br>
@@ -59,8 +59,7 @@ grub_install_get_blocklist (grub_device_t root_dev,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_cache_invalidate_all ();<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 grub_file_filter_disable_compression ();<br>
-=C2=A0 =C2=A0 =C2=A0 file =3D grub_file_open (core_path_dev);<br>
+=C2=A0 =C2=A0 =C2=A0 file =3D grub_file_open (core_path_dev, FILE_TYPE_NO_=
DECOMPRESS);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (file)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_file_size (file) !=3D core_size=
)<br>
@@ -117,8 +116,7 @@ grub_install_get_blocklist (grub_device_t root_dev,<br>
<br>
=C2=A0 =C2=A0grub_file_t file;<br>
=C2=A0 =C2=A0/* Now read the core image to determine where the sectors are.=
=C2=A0 */<br>
-=C2=A0 grub_file_filter_disable_compression ();<br>
-=C2=A0 file =3D grub_file_open (core_path_dev);<br>
+=C2=A0 file =3D grub_file_open (core_path_dev, FILE_TYPE_NO_DECOMPRESS);<b=
r>
=C2=A0 =C2=A0if (! file)<br>
=C2=A0 =C2=A0 =C2=A0grub_util_error (&quot;%s&quot;, grub_errmsg);<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--0000000000006a4c97057b1d2e97--

