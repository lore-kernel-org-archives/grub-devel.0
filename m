Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1o1PHz-0004ro-8U
	for mharc-grub-devel@gnu.org; Wed, 15 Jun 2022 05:26:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:33698)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1o1PHu-0004oh-AO
 for grub-devel@gnu.org; Wed, 15 Jun 2022 05:26:10 -0400
Received: from mail-ej1-x632.google.com ([2a00:1450:4864:20::632]:43006)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1o1PHs-0004LO-A6
 for grub-devel@gnu.org; Wed, 15 Jun 2022 05:26:10 -0400
Received: by mail-ej1-x632.google.com with SMTP id g25so21971489ejh.9
 for <grub-devel@gnu.org>; Wed, 15 Jun 2022 02:26:07 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=vobUi0W0raxzUyWlbhq44/cwU7Vl84BN8hbAjW5l3sM=;
 b=OO8/ISLYIDdZ8wtJ/P6NJKskmvXi1d2kFCKzIYbhR0LkzcFCg0LyeeMA26IVhGgDP2
 YT0+e9rGPEwffv4CHqVJmC8xPPDOw8R96ik0EbCzk7S65sqSRkey5eD7bk4G6WT0g7Gu
 rc6cRK/jnqoGwSb24rT3nrpBP4f3XTBJ6f+EVl5TY2CfSuSqPzOuB/Hp6u1S2RwIVYbF
 iPLXw517kKAef9sxMxM5UMtbydHcjrX51TQNxSFm2OiTMjKkiMquEI93f6qPjqGLCZ27
 9Iez05uaWuiNcTuMLwivHhaaRTnyMhRAfKsjSKPZyD3ntItVvXeCrOv2mLg9G1Xjlo9e
 20eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=vobUi0W0raxzUyWlbhq44/cwU7Vl84BN8hbAjW5l3sM=;
 b=2iHN3IHj8Bt6oK9t60NtAb3hOWRMGRwaKWW/TB5aaJwrN+RKX1EfhBqzJoDwZSg8Li
 GuO9GcsiaBi5XVK5TJc7S8uxLOFMsvj/Qxt+ckfjiE52ucIMNqMXJkoRDnYQG6zmGd5B
 htKCF9x5AGtl9nZjvaoltd+qKyIgDR1I1in4dVrv0alDuRCkhAZM3e5FT9/vlNAkimm9
 tgHvEG/sFY68KtLG+rDnUJOcjSE8hjPoAOTukFT5kOJlJQl75Dut8adsYHSdLSy4MpxD
 Xy20WxONE2aJchOOo3KrSijYqGuRG6KhlSG1ubteXqr9lQxJraEcbowlQlRbv9RGjGK/
 IIpA==
X-Gm-Message-State: AOAM531c1TIwAvsU43rJHcfm3mzmU9Y6rCxhgYmmMBQ31aTW8xOTzWor
 nsiDxqbXfvhuxmep3izrTHleH/1G0XVVHi7kTVfZuZ8f
X-Google-Smtp-Source: ABdhPJxpnoKZq2CSYsLwrMxEW5HTpSnsLLQT4WCyAhBJPipgBECBb6rli/Q5xzk9lzUd+vDLeKzqJB3GBRJ2Frrt4Vs=
X-Received: by 2002:a17:906:f2d7:b0:710:54d3:f052 with SMTP id
 gz23-20020a170906f2d700b0071054d3f052mr7906066ejb.599.1655285166199; Wed, 15
 Jun 2022 02:26:06 -0700 (PDT)
MIME-Version: 1.0
References: <6ca8ea13-4fd7-9887-1310-644464dda433@bright.gdn>
In-Reply-To: <6ca8ea13-4fd7-9887-1310-644464dda433@bright.gdn>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 15 Jun 2022 11:25:55 +0200
Message-ID: <CAEaD8JO-fTgHPf+hhNQ+24Q5CKYrc8EvVPb=86cSE7ttY68z9g@mail.gmail.com>
Subject: Re: grub-mkimage ignores compression option
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000055594c05e1791c88"
Received-SPF: pass client-ip=2a00:1450:4864:20::632;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x632.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Wed, 15 Jun 2022 09:26:10 -0000

--00000000000055594c05e1791c88
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Documentation states that it works only on some platforms. Currently only
on MIPS. i386-pc always uses lzma

Le mer. 15 juin 2022, 00:39, Eugene Bright via Grub-devel <
grub-devel@gnu.org> a =C3=A9crit :

> Option --compression doesn't affect the core image size.
> Does it work at all?
>
> Running it without compression `none`
>  > # grub-mkimage -v -O i386-pc -p /boot btrfs -C none | wc -c
>  > grub-mkimage: info: the total module size is 0x1a380.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
>  > grub-mkimage: info: locating the section .text at 0x0.
>  > grub-mkimage: info: locating the section .rodata at 0x5d14.
>  > grub-mkimage: info: locating the section .data at 0x6f40.
>  > grub-mkimage: info: locating the section .module_license at 0x77c0.
>  > grub-mkimage: info: locating the section .bss at 0x77e0.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
>  > grub-mkimage: info: kernel_img=3D0x7f5fb6bc1010, kernel_size=3D0x77cf.
>  > grub-mkimage: info: the core size is 0x10092.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
>  > grub-mkimage: info: writing 0x200 bytes.
>  > grub-mkimage: info: writing 0x10ba2 bytes.
>  > grub-mkimage: error: cannot sync `stdout': Invalid argument.
>  > 69026
>
> Running it without compression `xz`
>  > # grub-mkimage -v -O i386-pc -p /boot btrfs -C xz | wc -c
>  > grub-mkimage: info: the total module size is 0x1a380.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.
>  > grub-mkimage: info: locating the section .text at 0x0.
>  > grub-mkimage: info: locating the section .rodata at 0x5d14.
>  > grub-mkimage: info: locating the section .data at 0x6f40.
>  > grub-mkimage: info: locating the section .module_license at 0x77c0.
>  > grub-mkimage: info: locating the section .bss at 0x77e0.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.
>  > grub-mkimage: info: kernel_img=3D0x7f42a5b1d010, kernel_size=3D0x77cf.
>  > grub-mkimage: info: the core size is 0x10092.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompress.img.
>  > grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.
>  > grub-mkimage: info: writing 0x200 bytes.
>  > grub-mkimage: info: writing 0x10ba2 bytes.
>  > grub-mkimage: error: cannot sync `stdout': Invalid argument.
>  > 69026
>
> Is it a problem or am I missing something?
>
> Compression could alleviate `core.img is unusually large.  It
> won't fit in the embedding area.` issue.
>
> https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00057.html
>
> --
> Eugene Bright
> Tel.: +380635426132
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000055594c05e1791c88
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Documentation states that it works only on some plat=
forms. Currently only on MIPS. i386-pc always uses lzma<br><br><div class=
=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le mer. 15 juin 2022=
, 00:39, Eugene Bright via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.=
org">grub-devel@gnu.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;p=
adding-left:1ex">Option --compression doesn&#39;t affect the core image siz=
e.<br>
Does it work at all?<br>
<br>
Running it without compression `none`<br>
=C2=A0&gt; # grub-mkimage -v -O i386-pc -p /boot btrfs -C none | wc -c<br>
=C2=A0&gt; grub-mkimage: info: the total module size is 0x1a380.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.<br=
>
=C2=A0&gt; grub-mkimage: info: locating the section .text at 0x0.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .rodata at 0x5d14.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .data at 0x6f40.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .module_license at 0x77=
c0.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .bss at 0x77e0.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.<br=
>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.<=
br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod=
.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.<=
br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.<br=
>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.<br>
=C2=A0&gt; grub-mkimage: info: kernel_img=3D0x7f5fb6bc1010, kernel_size=3D0=
x77cf.<br>
=C2=A0&gt; grub-mkimage: info: the core size is 0x10092.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompres=
s.img.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.<=
br>
=C2=A0&gt; grub-mkimage: info: writing 0x200 bytes.<br>
=C2=A0&gt; grub-mkimage: info: writing 0x10ba2 bytes.<br>
=C2=A0&gt; grub-mkimage: error: cannot sync `stdout&#39;: Invalid argument.=
<br>
=C2=A0&gt; 69026<br>
<br>
Running it without compression `xz`<br>
=C2=A0&gt; # grub-mkimage -v -O i386-pc -p /boot btrfs -C xz | wc -c<br>
=C2=A0&gt; grub-mkimage: info: the total module size is 0x1a380.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/kernel.img.<br=
>
=C2=A0&gt; grub-mkimage: info: locating the section .text at 0x0.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .rodata at 0x5d14.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .data at 0x6f40.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .module_license at 0x77=
c0.<br>
=C2=A0&gt; grub-mkimage: info: locating the section .bss at 0x77e0.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/crypto.mod.<br=
>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gcry_crc.mod.<=
br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/gzio.mod.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskfilter.mod=
.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/raid6rec.mod.<=
br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzopio.mod.<br=
>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/zstd.mod.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/btrfs.mod.<br>
=C2=A0&gt; grub-mkimage: info: kernel_img=3D0x7f42a5b1d010, kernel_size=3D0=
x77cf.<br>
=C2=A0&gt; grub-mkimage: info: the core size is 0x10092.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/lzma_decompres=
s.img.<br>
=C2=A0&gt; grub-mkimage: info: reading /usr/lib/grub/i386-pc/diskboot.img.<=
br>
=C2=A0&gt; grub-mkimage: info: writing 0x200 bytes.<br>
=C2=A0&gt; grub-mkimage: info: writing 0x10ba2 bytes.<br>
=C2=A0&gt; grub-mkimage: error: cannot sync `stdout&#39;: Invalid argument.=
<br>
=C2=A0&gt; 69026<br>
<br>
Is it a problem or am I missing something?<br>
<br>
Compression could alleviate `core.img is unusually large.=C2=A0 It<br>
won&#39;t fit in the embedding area.` issue.<br>
<br>
<a href=3D"https://lists.gnu.org/archive/html/grub-devel/2019-11/msg00057.h=
tml" rel=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/=
archive/html/grub-devel/2019-11/msg00057.html</a><br>
<br>
-- <br>
Eugene Bright<br>
Tel.: +380635426132<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--00000000000055594c05e1791c88--

