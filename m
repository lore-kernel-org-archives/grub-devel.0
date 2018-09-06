Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fxyDO-0003UR-1f
	for mharc-grub-devel@gnu.org; Thu, 06 Sep 2018 13:37:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40844)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fxyDL-0003S7-FJ
	for grub-devel@gnu.org; Thu, 06 Sep 2018 13:37:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fxyDK-0002Ba-Cg
	for grub-devel@gnu.org; Thu, 06 Sep 2018 13:37:07 -0400
Received: from mail-ed1-x536.google.com ([2a00:1450:4864:20::536]:43553)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1fxyDJ-00028Z-RI
	for grub-devel@gnu.org; Thu, 06 Sep 2018 13:37:06 -0400
Received: by mail-ed1-x536.google.com with SMTP id z27-v6so9536725edb.10
	for <grub-devel@gnu.org>; Thu, 06 Sep 2018 10:37:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=uBsiSetNtxbep2FvqUJzZ23Zau/AFI9GHYPlDUYZAYM=;
	b=AB35HLEJzKG0fIORWdetSjFJOwoUT6B3/cI9D08ih6T2D1A14NIOwuVdWIgZYyXqI2
	wvOe/Z7HNY99HtGJzb1CSkWdIE3DTA7+ad1G0vPVr/OMgypEzwxba/JyHLnMAh3D+Q95
	DZ+LYougvYZyrd0OIVsMPMbIDUSmrWukdH76h09q3E/oj3fT387mCdcZyhiHPW4Bzsqm
	K0nFGc5imSCkNlpWVNy4r6xdmZ+jMM28vhcpOAEBbRAlGnWIzFmexWvzFuH8GB42ClZh
	tqlnVgn9YHPT0z3rV8zIosZHL7g6J2VW7aNrInVz/bNP+2rlEINnYEbH5sCURsHdQZoM
	WOLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=uBsiSetNtxbep2FvqUJzZ23Zau/AFI9GHYPlDUYZAYM=;
	b=dC5syeOtlznJpqdZQu0aboEvhUuri7ihAoFngfdSc8gAMvZ5GXUB77ZV6s1nGP+4Qx
	EKwJzjRmAES6TOLq2RIkogZbPFS3zpklmP6+oLg+fajU1GN++M8nYNlVcs4lE2oREzkg
	cayLqzMU1vaqElGJtgenU0YdICfCgRPCbM9BaDVgs2Zj4sT8XgMwWwgnVYvlSudoNB0g
	6OS1+wEjDHmLnrE413nJUi4LymVk8HY4k39xVrsSlkiUjxfffZ+gAJ7GGb2IyF1J4poM
	bOEc+CBWzzgAzLAkEtAjt1N5kavYLABWhJiPb4p6WB+BjUiFeRfKZVgaKMp8RUrg7ETY
	uy0A==
X-Gm-Message-State: APzg51A5usd0TICYh3H813CLkFtFry5/f3+G+m3sJPUPUc7G3cQNJE/S
	zjbUH7q7LAJK08sOV4Vl+QAuCRzpWE1EinviuXHUPDkz
X-Google-Smtp-Source: ANB0VdaDDqL+FJ2+gO4RnvJFCGsKflJcniNRpVtwv1H2uThBsMeFJIzJkt/rQESAh5E7bQJTBmIXOlHLVqI+4j6l/es=
X-Received: by 2002:a50:ad0f:: with SMTP id
	y15-v6mr4794020edc.78.1536255424059; 
	Thu, 06 Sep 2018 10:37:04 -0700 (PDT)
MIME-Version: 1.0
References: <20180723065250.8879-1-ionic@ionic.de>
In-Reply-To: <20180723065250.8879-1-ionic@ionic.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 6 Sep 2018 20:36:51 +0300
Message-ID: <CAEaD8JO7HtZWDdhe+0G-k1pPjY9e8eS4OgvJoyAKddPdeAgk0Q@mail.gmail.com>
Subject: Re: [PATCH] osdep/linux: convert partition start to disk sector
	length.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Mihai Moldovan <ionic@ionic.de>
Content-Type: multipart/alternative; boundary="000000000000d5e19205753756d0"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::536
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
X-List-Received-Date: Thu, 06 Sep 2018 17:37:08 -0000

--000000000000d5e19205753756d0
Content-Type: text/plain; charset="UTF-8"

Grub partition get start returns in 512B blocks. Can I have more details
like which partmap you use?

On Mon, 23 Jul 2018, 09:54 Mihai Moldovan, <ionic@ionic.de> wrote:

> When reading data off a disk, sector values are based on the disk sector
> length.
>
> Within grub_util_fd_open_device(), the start of the partition was taken
> directly from grub's partition information structure, which uses the
> internal sector length (currently 512b), but never transformed to the
> disk's sector length.
>
> Subsequent calculations were all wrong for devices that have a diverging
> sector length and the functions eventually skipped to the wrong stream
> location, reading invalid data.
> ---
>  grub-core/osdep/linux/hostdisk.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/osdep/linux/hostdisk.c
> b/grub-core/osdep/linux/hostdisk.c
> index 06179fca7..8b92f8528 100644
> --- a/grub-core/osdep/linux/hostdisk.c
> +++ b/grub-core/osdep/linux/hostdisk.c
> @@ -374,7 +374,8 @@ grub_util_fd_open_device (const grub_disk_t disk,
> grub_disk_addr_t sector, int f
>      char dev[PATH_MAX];
>      grub_disk_addr_t part_start = 0;
>
> -    part_start = grub_partition_get_start (disk->partition);
> +    part_start = grub_partition_get_start (disk->partition)
> +                 >> (disk->log_sector_size - GRUB_DISK_SECTOR_BITS);
>
>      strncpy (dev, grub_util_biosdisk_get_osdev (disk), sizeof (dev) - 1);
>      dev[sizeof(dev) - 1] = '\0';
> --
> 2.15.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d5e19205753756d0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Grub partition get start returns in 512B blocks. Can I have more details li=
ke which partmap you use?<br><br><div class=3D"gmail_quote"><div dir=3D"ltr=
">On Mon, 23 Jul 2018, 09:54 Mihai Moldovan, &lt;<a href=3D"mailto:ionic@io=
nic.de">ionic@ionic.de</a>&gt; wrote:<br></div><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x">When reading data off a disk, sector values are based on the disk sector=
<br>
length.<br>
<br>
Within grub_util_fd_open_device(), the start of the partition was taken<br>
directly from grub&#39;s partition information structure, which uses the<br=
>
internal sector length (currently 512b), but never transformed to the<br>
disk&#39;s sector length.<br>
<br>
Subsequent calculations were all wrong for devices that have a diverging<br=
>
sector length and the functions eventually skipped to the wrong stream<br>
location, reading invalid data.<br>
---<br>
=C2=A0grub-core/osdep/linux/hostdisk.c | 3 ++-<br>
=C2=A01 file changed, 2 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/osdep/linux/hostdisk.c b/grub-core/osdep/linux/hostd=
isk.c<br>
index 06179fca7..8b92f8528 100644<br>
--- a/grub-core/osdep/linux/hostdisk.c<br>
+++ b/grub-core/osdep/linux/hostdisk.c<br>
@@ -374,7 +374,8 @@ grub_util_fd_open_device (const grub_disk_t disk, grub_=
disk_addr_t sector, int f<br>
=C2=A0 =C2=A0 =C2=A0char dev[PATH_MAX];<br>
=C2=A0 =C2=A0 =C2=A0grub_disk_addr_t part_start =3D 0;<br>
<br>
-=C2=A0 =C2=A0 part_start =3D grub_partition_get_start (disk-&gt;partition)=
;<br>
+=C2=A0 =C2=A0 part_start =3D grub_partition_get_start (disk-&gt;partition)=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&gt;&gt; (di=
sk-&gt;log_sector_size - GRUB_DISK_SECTOR_BITS);<br>
<br>
=C2=A0 =C2=A0 =C2=A0strncpy (dev, grub_util_biosdisk_get_osdev (disk), size=
of (dev) - 1);<br>
=C2=A0 =C2=A0 =C2=A0dev[sizeof(dev) - 1] =3D &#39;\0&#39;;<br>
-- <br>
2.15.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--000000000000d5e19205753756d0--

