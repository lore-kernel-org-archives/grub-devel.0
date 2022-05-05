Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nmddE-0008HB-G2
	for mharc-grub-devel@gnu.org; Thu, 05 May 2022 11:43:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53782)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nmdd8-0008EK-QX
 for grub-devel@gnu.org; Thu, 05 May 2022 11:43:04 -0400
Received: from mail-ed1-x52a.google.com ([2a00:1450:4864:20::52a]:47034)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1nmdd6-0004gq-LS
 for grub-devel@gnu.org; Thu, 05 May 2022 11:43:02 -0400
Received: by mail-ed1-x52a.google.com with SMTP id g23so5668902edy.13
 for <grub-devel@gnu.org>; Thu, 05 May 2022 08:42:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=N8rED9XzQYkEQIbESB0onEW/7pXOYyhVcMTEyu5DF6I=;
 b=iE1M0zxZ01a2Mtg/DIFBBZw2orgUGTCyMfmrT1XGHIhO0eMCGZ5OikBMP3WmSk2+Q7
 cpZN3ysp04qowoz2QACKht2UFaxx22stf++qnhu5JEdbQwftH8Ycz45fqEuA2zreoeXx
 lHD3nwVuG7NClt5DIsmWDGHX5c1loofJ9fui3WDTo99HfIfLH83Jma+g9CO1WtWd7TFG
 dCpnaU+UPTd16JrK7qbJSrkIFnfCv+OL+LVN2u2HeFGU8yrBBIaMWT5s9Mx3iRqT88yF
 U8LAm9gEoGWvT6pafsg1BNJIkHSojOdwoT1vFgGyXYVYgoW8QjWw/X/4V6zpQXMHA26Z
 CtnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=N8rED9XzQYkEQIbESB0onEW/7pXOYyhVcMTEyu5DF6I=;
 b=lbX8KUOx3yQLUR5IaKas9S6K8Rf1pTKUixoxo5zTwxAAHQEorbMVSLgqtJnRTcjniP
 rf4VmAaRMpoVKUjPq2VCw2+o+lt7Bn1a4xH9CF7xbVxgpi+LuziIvB9PoLzf2x2N7mMy
 7ygZSDBbCIaZeCyHO4aOLT0kCFZC5Tj06TnIO61SWVD0SfmO8d0l/TWVvlswgdFLlOuA
 Qwx5G+yPbIrxQwc3dmkndaYVs3FszBIOI4PTHYXcxBzQMvIHR9r8StW4vC1GuGOrnADT
 jBIaBXULTrq0ErUIq6VMnndhdd0O6cPdZSppWacmq5i31oLP8WIVxcFWOfwuD/Rdodp2
 ohLw==
X-Gm-Message-State: AOAM532BuOEca/BHBiXVPlp/EpnLWnvF2/jScgOEiu3KiaAaxh45gCxN
 zfqVZIuurBqjVJL3svnTbXZj6AxAveu9QKTWaV1teI9N
X-Google-Smtp-Source: ABdhPJyYtk7dZyXRnzJSJseh7GltvgaFTR+vRvtZ4F+RqVYzlYTuC5scJsVD8yPixFnsETS5SLvZWGQ519onJIzw4sQ=
X-Received: by 2002:a50:954b:0:b0:41a:c9cb:8778 with SMTP id
 v11-20020a50954b000000b0041ac9cb8778mr30938692eda.165.1651765377752; Thu, 05
 May 2022 08:42:57 -0700 (PDT)
MIME-Version: 1.0
References: <a1f9fe773450de25258e1e3aa3d2625d85a929b9.1651758823.git.stefan@agner.ch>
In-Reply-To: <a1f9fe773450de25258e1e3aa3d2625d85a929b9.1651758823.git.stefan@agner.ch>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 5 May 2022 17:42:47 +0200
Message-ID: <CAEaD8JPXb8EZpioePXMJJvY36BaxxB5_rZc-TVmspxuNEUR9HQ@mail.gmail.com>
Subject: Re: [PATCH] efidisk: pass buffers with higher alignment
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000097e0b505de459814"
Received-SPF: pass client-ip=2a00:1450:4864:20::52a;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x52a.google.com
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
X-List-Received-Date: Thu, 05 May 2022 15:43:05 -0000

--00000000000097e0b505de459814
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le jeu. 5 mai 2022, 15:55, Stefan Agner <stefan@agner.ch> a =C3=A9crit :

> Despite the UEFI specification saying "the requirement is that the
> start address of a buffer must be evenly divisible by IoAlign with
> no remainder.", it seems that a higher alignment requirement is
> neecssary on some system (e.g. a Intel NUC system with NVMe SSD).
> That particular system has IoAlign set to 2, and sometimes returns
> status 7 when buffers with alignment of 2 are passed. Things seem
> to work fine with buffers aligned to 4 bytes.
>
> It seems that IoAlign > 1 means 2 ^ IoAlign. There is also such a hint
> in an example printed in the Driver Writer's Guide:
> ScsiPassThruMode.IoAlign =3D 2; // Data must be alligned on 4-byte bounda=
ry
>
> Pass 2 ^ IoAlign aligned buffers to make sure GRUB2 works properly on
> all systems.
>
> Note: The problem has only noticed with compressed squashfs. It seems
> that ext4 (and presumably other file system drivers) pass buffers with
> a higher alignment already.
>
> Signed-off-by: Stefan Agner <stefan@agner.ch>
> ---
>  grub-core/disk/efi/efidisk.c | 12 ++++++++++--
>  1 file changed, 10 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c
> index f077b5f55..0fc2f0826 100644
> --- a/grub-core/disk/efi/efidisk.c
> +++ b/grub-core/disk/efi/efidisk.c
> @@ -553,8 +553,16 @@ grub_efidisk_readwrite (struct grub_disk *disk,
> grub_disk_addr_t sector,
>    d =3D disk->data;
>    bio =3D d->block_io;
>
> -  /* Set alignment to 1 if 0 specified */
> -  io_align =3D bio->media->io_align ? bio->media->io_align : 1;
> +  /*
> +   * If IoAlign is > 1, it means alignment by 2^IoAlign
> +   * Note: UEFI spec claims alignment by IoAlign. But there are systems
> +   * with IoAlign=3D2 which return status 7 if 2 bytes aligned buffers a=
re
> +   * passed.
> +   */
> +  if (bio->media->io_align > 1)
> +    io_align =3D 1 << bio->media->io_align;
> +  else
> +    io_align =3D 1;
>
May be it should be >=3D1 rather than > 1?

>    num_bytes =3D size << disk->log_sector_size;
>
>    if ((grub_addr_t) buf & (io_align - 1))
> --
> 2.36.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000097e0b505de459814
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le jeu. 5 mai 2022, 15:55, Stefan Agner &lt;<a href=3D=
"mailto:stefan@agner.ch">stefan@agner.ch</a>&gt; a =C3=A9crit=C2=A0:<br></d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">Despite the UEFI specification saying &qu=
ot;the requirement is that the<br>
start address of a buffer must be evenly divisible by IoAlign with<br>
no remainder.&quot;, it seems that a higher alignment requirement is<br>
neecssary on some system (e.g. a Intel NUC system with NVMe SSD).<br>
That particular system has IoAlign set to 2, and sometimes returns<br>
status 7 when buffers with alignment of 2 are passed. Things seem<br>
to work fine with buffers aligned to 4 bytes.<br>
<br>
It seems that IoAlign &gt; 1 means 2 ^ IoAlign. There is also such a hint<b=
r>
in an example printed in the Driver Writer&#39;s Guide:<br>
ScsiPassThruMode.IoAlign =3D 2; // Data must be alligned on 4-byte boundary=
<br>
<br>
Pass 2 ^ IoAlign aligned buffers to make sure GRUB2 works properly on<br>
all systems.<br>
<br>
Note: The problem has only noticed with compressed squashfs. It seems<br>
that ext4 (and presumably other file system drivers) pass buffers with<br>
a higher alignment already.<br>
<br>
Signed-off-by: Stefan Agner &lt;<a href=3D"mailto:stefan@agner.ch" target=
=3D"_blank" rel=3D"noreferrer">stefan@agner.ch</a>&gt;<br>
---<br>
=C2=A0grub-core/disk/efi/efidisk.c | 12 ++++++++++--<br>
=C2=A01 file changed, 10 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk.c<br=
>
index f077b5f55..0fc2f0826 100644<br>
--- a/grub-core/disk/efi/efidisk.c<br>
+++ b/grub-core/disk/efi/efidisk.c<br>
@@ -553,8 +553,16 @@ grub_efidisk_readwrite (struct grub_disk *disk, grub_d=
isk_addr_t sector,<br>
=C2=A0 =C2=A0d =3D disk-&gt;data;<br>
=C2=A0 =C2=A0bio =3D d-&gt;block_io;<br>
<br>
-=C2=A0 /* Set alignment to 1 if 0 specified */<br>
-=C2=A0 io_align =3D bio-&gt;media-&gt;io_align ? bio-&gt;media-&gt;io_alig=
n : 1;<br>
+=C2=A0 /*<br>
+=C2=A0 =C2=A0* If IoAlign is &gt; 1, it means alignment by 2^IoAlign<br>
+=C2=A0 =C2=A0* Note: UEFI spec claims alignment by IoAlign. But there are =
systems<br>
+=C2=A0 =C2=A0* with IoAlign=3D2 which return status 7 if 2 bytes aligned b=
uffers are<br>
+=C2=A0 =C2=A0* passed.<br>
+=C2=A0 =C2=A0*/<br>
+=C2=A0 if (bio-&gt;media-&gt;io_align &gt; 1)<br>
+=C2=A0 =C2=A0 io_align =3D 1 &lt;&lt; bio-&gt;media-&gt;io_align;<br>
+=C2=A0 else<br>
+=C2=A0 =C2=A0 io_align =3D 1;<br></blockquote></div></div><div dir=3D"auto=
">May be it should be &gt;=3D1 rather than &gt; 1?</div><div dir=3D"auto"><=
div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0num_bytes =3D size &lt;&lt; disk-&gt;log_sector_size;<br>
<br>
=C2=A0 =C2=A0if ((grub_addr_t) buf &amp; (io_align - 1))<br>
-- <br>
2.36.0<br>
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

--00000000000097e0b505de459814--

