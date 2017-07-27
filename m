Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dajSJ-0001G4-Bt
	for mharc-grub-devel@gnu.org; Thu, 27 Jul 2017 10:07:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40026)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dajSG-0001EC-Ph
	for grub-devel@gnu.org; Thu, 27 Jul 2017 10:07:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dajSF-0006CM-Ht
	for grub-devel@gnu.org; Thu, 27 Jul 2017 10:07:56 -0400
Received: from mail-yw0-x229.google.com ([2607:f8b0:4002:c05::229]:36451)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dajSF-0006Aq-Cv
	for grub-devel@gnu.org; Thu, 27 Jul 2017 10:07:55 -0400
Received: by mail-yw0-x229.google.com with SMTP id u207so45422928ywc.3
	for <grub-devel@gnu.org>; Thu, 27 Jul 2017 07:07:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=VQzMPpT+wddVZsPdPIZ2hBRPHVl9PmPklWoCgF2P0yw=;
	b=IPew+AmE4+cbaJrNsIjlha4duwtbphdF2l4TqN1KyymiotAgRI5xjhtNjpcXpuI0xT
	bjkxS90VA9XTNR1rvh6uhTyAaKc1FHrD5ZLD+eUFVuDoAUb4wt6AeTPJ4qtXj8C7ddWp
	NekA6bl/FAp19LRbv0cwfLDDaTjGJ7dEGGrvfvuTffFeF/M8uS8iaADR/Ryr+MdW51mm
	vqCYIAMupq7Ac7DvQYXFH8PywcTHm9YFr7hqdckr2/wSpDCiQ3D/Jh6pyCIVsqUWGly+
	2oahDvnZ11NSyn2/yRBPHqOa8Bwmg2I4WV5bHRE+X1qMghtDhU1dGGu8qNnGCqFyzZug
	c+pQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=VQzMPpT+wddVZsPdPIZ2hBRPHVl9PmPklWoCgF2P0yw=;
	b=eNKqD+Tpa4XWICXG8cALqtQD539D+fMWwfejCLpLhmEnjMe8Pz5LUkzBExqIgyU8lf
	f1EnWoJlwpe4BHMSjeVuVwQKOt2zSCqfLlRx2Pfn1ZViwwAvQvX9DK8FexgR6tjJCt1C
	Ra9XteoSIe2cwDNQDq3g7FHLIeE2XN6tecR6YgHUQl/tWl+DHLUZ/frRUT10TemkANcp
	TQxVi3hyj584vhzoNPR2DGPQh1eJL4sZYHP23B4YavPe0niWc4NjCVGr3jo6yRvEnR01
	7chjUDstITSxP1Cm3DSN5CnYfP0G0tTIQrn0v2voGd+sVfPILT+BaaatNAS3lvLFcI6D
	F0Pw==
X-Gm-Message-State: AIVw113esDygcFZ3Qx9nuQvhvafsZxCHYhXS2k9YzHFJlxCDmlE/tdHX
	c7F7YmNVixooYgqMztITZDhB9c0vJnle
X-Received: by 10.37.175.139 with SMTP id g11mr4144846ybh.93.1501164472422;
	Thu, 27 Jul 2017 07:07:52 -0700 (PDT)
MIME-Version: 1.0
References: <CAOfGOYyxP-DFP=R7siCqc69fE0c4+UuSD2x5P0pwA-iP3+_LUA@mail.gmail.com>
In-Reply-To: <CAOfGOYyxP-DFP=R7siCqc69fE0c4+UuSD2x5P0pwA-iP3+_LUA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 27 Jul 2017 14:07:41 +0000
Message-ID: <CAEaD8JPhk0QnDd7oiwZhXvmF0j1=55bk9zrj6khC0n5EbHx0-w@mail.gmail.com>
Subject: Re: [PATCH] workaround for multi-device probing in grub-mkconfig
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="089e082401e020f95105554d1707"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::229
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
X-List-Received-Date: Thu, 27 Jul 2017 14:07:58 -0000

--089e082401e020f95105554d1707
Content-Type: text/plain; charset="UTF-8"

As was discussed previously this approach is not correct one.

On Sun, Jul 9, 2017, 20:08 Hannes Schweizer <hschweizer@gmx.net> wrote:

>
> upstream bug: https://savannah.gnu.org/bugs/?48228
> Gentoo bug: https://bugs.gentoo.org/show_bug.cgi?id=581904
> ---
>  util/grub-mkconfig.in | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index f8496d28b..c4544460c 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -132,16 +132,16 @@ else
>  fi
>
>  # Device containing our userland.  Typically used for root= parameter.
> -GRUB_DEVICE="`${grub_probe} --target=device /`"
> -GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid
> 2> /dev/null`" || true
> +GRUB_DEVICE="`${grub_probe} --target=device / | sort | head -n1`"
> +GRUB_DEVICE_UUID="`${grub_probe} --device ${GRUB_DEVICE} --target=fs_uuid
> 2> /dev/null` | sort | head -n1" || true
>
>  # Device containing our /boot partition.  Usually the same as GRUB_DEVICE.
> -GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot`"
> -GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT}
> --target=fs_uuid 2> /dev/null`" || true
> +GRUB_DEVICE_BOOT="`${grub_probe} --target=device /boot | sort | head -n1`"
> +GRUB_DEVICE_BOOT_UUID="`${grub_probe} --device ${GRUB_DEVICE_BOOT}
> --target=fs_uuid 2> /dev/null` | sort | head -n1" || true
>
>  # Filesystem for the device containing our userland.  Used for stuff like
>  # choosing Hurd filesystem module.
> -GRUB_FS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2> /dev/null
> || echo unknown`"
> +GRUB_FS="`${grub_probe} --device ${GRUB_DEVICE} --target=fs 2> /dev/null
> || echo unknown | sort | head -n1`"
>
>  if [ x"$GRUB_FS" = xunknown ]; then
>      GRUB_FS="$(stat -f --printf=%T / || echo unknown)"
> --
> 2.13.0
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e082401e020f95105554d1707
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

As was discussed previously this approach is not correct one.<br><br><div c=
lass=3D"gmail_quote"><div dir=3D"ltr">On Sun, Jul 9, 2017, 20:08 Hannes Sch=
weizer &lt;<a href=3D"mailto:hschweizer@gmx.net">hschweizer@gmx.net</a>&gt;=
 wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><br>upstre=
am bug: <a href=3D"https://savannah.gnu.org/bugs/?48228" target=3D"_blank">=
https://savannah.gnu.org/bugs/?48228</a><br>Gentoo bug: <a href=3D"https://=
bugs.gentoo.org/show_bug.cgi?id=3D581904" target=3D"_blank">https://bugs.ge=
ntoo.org/show_bug.cgi?id=3D581904</a><br>---<br>=C2=A0util/<a href=3D"http:=
//grub-mkconfig.in" target=3D"_blank">grub-mkconfig.in</a> | 10 +++++-----<=
br>=C2=A01 file changed, 5 insertions(+), 5 deletions(-)<br><br>diff --git =
a/util/<a href=3D"http://grub-mkconfig.in" target=3D"_blank">grub-mkconfig.=
in</a> b/util/<a href=3D"http://grub-mkconfig.in" target=3D"_blank">grub-mk=
config.in</a><br>index f8496d28b..c4544460c 100644<br>--- a/util/<a href=3D=
"http://grub-mkconfig.in" target=3D"_blank">grub-mkconfig.in</a><br>+++ b/u=
til/<a href=3D"http://grub-mkconfig.in" target=3D"_blank">grub-mkconfig.in<=
/a><br>@@ -132,16 +132,16 @@ else<br>=C2=A0fi<br><br>=C2=A0# Device contain=
ing our userland.=C2=A0 Typically used for root=3D parameter.<br>-GRUB_DEVI=
CE=3D&quot;`${grub_probe} --target=3Ddevice /`&quot;<br>-GRUB_DEVICE_UUID=
=3D&quot;`${grub_probe} --device ${GRUB_DEVICE} --target=3Dfs_uuid 2&gt; /d=
ev/null`&quot; || true<br>+GRUB_DEVICE=3D&quot;`${grub_probe} --target=3Dde=
vice / | sort | head -n1`&quot;<br>+GRUB_DEVICE_UUID=3D&quot;`${grub_probe}=
 --device ${GRUB_DEVICE} --target=3Dfs_uuid 2&gt; /dev/null` | sort | head =
-n1&quot; || true<br><br>=C2=A0# Device containing our /boot partition.=C2=
=A0 Usually the same as GRUB_DEVICE.<br>-GRUB_DEVICE_BOOT=3D&quot;`${grub_p=
robe} --target=3Ddevice /boot`&quot;<br>-GRUB_DEVICE_BOOT_UUID=3D&quot;`${g=
rub_probe} --device ${GRUB_DEVICE_BOOT} --target=3Dfs_uuid 2&gt; /dev/null`=
&quot; || true<br>+GRUB_DEVICE_BOOT=3D&quot;`${grub_probe} --target=3Ddevic=
e /boot | sort | head -n1`&quot;<br>+GRUB_DEVICE_BOOT_UUID=3D&quot;`${grub_=
probe} --device ${GRUB_DEVICE_BOOT} --target=3Dfs_uuid 2&gt; /dev/null` | s=
ort | head -n1&quot; || true<br><br>=C2=A0# Filesystem for the device conta=
ining our userland.=C2=A0 Used for stuff like<br>=C2=A0# choosing Hurd file=
system module.<br>-GRUB_FS=3D&quot;`${grub_probe} --device ${GRUB_DEVICE} -=
-target=3Dfs 2&gt; /dev/null || echo unknown`&quot;<br>+GRUB_FS=3D&quot;`${=
grub_probe} --device ${GRUB_DEVICE} --target=3Dfs 2&gt; /dev/null || echo u=
nknown | sort | head -n1`&quot;<br><br>=C2=A0if [ x&quot;$GRUB_FS&quot; =3D=
 xunknown ]; then<br>=C2=A0=C2=A0=C2=A0=C2=A0 GRUB_FS=3D&quot;$(stat -f --p=
rintf=3D%T / || echo unknown)&quot;<br>--<br>2.13.0<br><br></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e082401e020f95105554d1707--

