Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dek91-0005e0-0s
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 11:40:39 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50986)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dek8u-0005Ts-32
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:40:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dek8o-0007P1-VS
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:40:32 -0400
Received: from mail-yw0-x22e.google.com ([2607:f8b0:4002:c05::22e]:34762)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dek8o-0007Nx-Pu
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:40:26 -0400
Received: by mail-yw0-x22e.google.com with SMTP id s143so5055932ywg.1
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 08:40:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=+Pvy0Am1/L6xD9estnzngzEMnivXbYYA39GEz0O2oY4=;
	b=vWKrMtujTQrIiKdsKFAcqgsmEPYBogL9zIHYv/DbCkMlzaDCQpuX0t4LXPSHQ0QUEl
	59kYbuUVL/Z+PXdcBHvxhBgVAxYff6h25VOdJdY21b1i2Pk4Wy+HwEHka4CvdJZlrftk
	YUq7E7iTAvYifv164g62hgzCKhfuMZ8u0K2zUzdLnu0aaRBOfiQfw7FwBuIlkU8MnKE3
	GvGeQTQ9XtiIV1SSuYWIzQFhOzj/zJRiJwARqY8v9cvWvxOwVzXZHhBU6CVPnwkmGfWu
	i0wM3J/nz7egbUe5FM379ZqaHyJHVOg8vlFPX+80p8zzBosDlKkOYp2hkK7tT86SkaSk
	YKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=+Pvy0Am1/L6xD9estnzngzEMnivXbYYA39GEz0O2oY4=;
	b=aqauTXmo37I+JbV+njf98UHre7mknWb2fv6zDXFFmgT8ztIAKfNBvXTQHMTYzlLEV+
	hTn4WOUiSwXZRGy/rkHFUTB8c5IfJ4O+vqdL1IX/IxnuH2SG0y12SPRf0zkq9LZ8eZyq
	vEfJ4Zmkb8PTBhJxYjOtHlkUtKSPvVY1ixq+iR+OoEbNtN13HFMzqA6UwOLHJulLdG8/
	SczQhyztf8FKf19X5YqLQxtrPj5X3sPleRszBmZxveCl1b4d+BRi1/bkcozyCJcVPmhu
	2Df38hLyKK54WZ9SHPQfmCDPzKge3IJfx3tznwGzlLSz80g+5KybfN9R4/+qKzwE67N3
	f91w==
X-Gm-Message-State: AHYfb5jeh6v3QwPJtWqjW9KVnRfFEuuMuMQkOnUxxQTFB9GHNKaCDZK+
	taD51r0JvTVfmkOU8Q904E3PCSZB1rkj
X-Received: by 10.37.221.135 with SMTP id u129mr761504ybg.185.1502120425746;
	Mon, 07 Aug 2017 08:40:25 -0700 (PDT)
MIME-Version: 1.0
References: <1498134797-11903-1-git-send-email-pali.rohar@gmail.com>
In-Reply-To: <1498134797-11903-1-git-send-email-pali.rohar@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 15:40:15 +0000
Message-ID: <CAEaD8JOGOjrH01Ci7Ls9sgpY7o-0+2YVzW1VQT0LkCiA4Yg=QA@mail.gmail.com>
Subject: Re: [PATCH] * grub-core/fs/udf.c: Fix reading label,
	lvd.ident is dstring
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali.rohar@gmail.com>
Content-Type: multipart/alternative; boundary="001a114bc9d6630e8705562baac3"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22e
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
X-List-Received-Date: Mon, 07 Aug 2017 15:40:37 -0000

--001a114bc9d6630e8705562baac3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Committed with fixes and simplifications. The biggest problem was lack of
check whether grub_malloc succeeded

Le Thu, Jun 22, 2017 =C3=A0 2:34 PM, Pali Roh=C3=A1r <pali.rohar@gmail.com>=
 a =C3=A9crit :

> UDF dstring has stored length in the last byte of buffer. Therefore last
> byte is not part of recorded characters. And empty string in dstring is
> encoded as empty buffer, including first byte (compression id).
> ---
> I'm not sure how Grub2 should handle empty label. Current patch set
> empty buffer for empty label. But it is possible to ignore and do not
> set label in this case at all.
> ---
>  grub-core/fs/udf.c |   21 ++++++++++++++++++++-
>  1 file changed, 20 insertions(+), 1 deletion(-)
>
> diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c
> index 839bff8..e7a4d4e 100644
> --- a/grub-core/fs/udf.c
> +++ b/grub-core/fs/udf.c
> @@ -860,6 +860,25 @@ read_string (const grub_uint8_t *raw, grub_size_t sz=
,
> char *outbuf)
>    return outbuf;
>  }
>
> +static char *
> +read_dstring (const grub_uint8_t *raw, grub_size_t sz, char *outbuf)
> +{
> +  grub_size_t len;
> +
> +  if (raw[0] =3D=3D 0)
> +    {
> +      if (!outbuf)
> +        outbuf =3D grub_malloc (1);
> +      outbuf[0] =3D 0;
> +      return outbuf;
> +    }
> +
> +  len =3D raw[sz - 1];
> +  if (len > sz - 1)
> +    len =3D sz - 1;
> +  return read_string (raw, len, outbuf);
> +}
> +
>  static int
>  grub_udf_iterate_dir (grub_fshelp_node_t dir,
>                       grub_fshelp_iterate_dir_hook_t hook, void *hook_dat=
a)
> @@ -1197,7 +1216,7 @@ grub_udf_label (grub_device_t device, char **label)
>
>    if (data)
>      {
> -      *label =3D read_string (data->lvd.ident, sizeof (data->lvd.ident),=
 0);
> +      *label =3D read_dstring (data->lvd.ident, sizeof (data->lvd.ident)=
,
> 0);
>        grub_free (data);
>      }
>    else
> --
> 1.7.9.5
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114bc9d6630e8705562baac3
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Committed with fixes and simplifications. The biggest prob=
lem was lack of check whether grub_malloc succeeded<br><br><div class=3D"gm=
ail_quote"><div dir=3D"ltr">Le=C2=A0Thu, Jun 22, 2017 =C3=A0=C2=A02:34 PM, =
Pali Roh=C3=A1r &lt;<a href=3D"mailto:pali.rohar@gmail.com">pali.rohar@gmai=
l.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">U=
DF dstring has stored length in the last byte of buffer. Therefore last<br>
byte is not part of recorded characters. And empty string in dstring is<br>
encoded as empty buffer, including first byte (compression id).<br>
---<br>
I&#39;m not sure how Grub2 should handle empty label. Current patch set<br>
empty buffer for empty label. But it is possible to ignore and do not<br>
set label in this case at all.<br>
---<br>
=C2=A0grub-core/fs/udf.c |=C2=A0 =C2=A021 ++++++++++++++++++++-<br>
=C2=A01 file changed, 20 insertions(+), 1 deletion(-)<br>
<br>
diff --git a/grub-core/fs/udf.c b/grub-core/fs/udf.c<br>
index 839bff8..e7a4d4e 100644<br>
--- a/grub-core/fs/udf.c<br>
+++ b/grub-core/fs/udf.c<br>
@@ -860,6 +860,25 @@ read_string (const grub_uint8_t *raw, grub_size_t sz, =
char *outbuf)<br>
=C2=A0 =C2=A0return outbuf;<br>
=C2=A0}<br>
<br>
+static char *<br>
+read_dstring (const grub_uint8_t *raw, grub_size_t sz, char *outbuf)<br>
+{<br>
+=C2=A0 grub_size_t len;<br>
+<br>
+=C2=A0 if (raw[0] =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (!outbuf)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 outbuf =3D grub_malloc (1);<br>
+=C2=A0 =C2=A0 =C2=A0 outbuf[0] =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 return outbuf;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 len =3D raw[sz - 1];<br>
+=C2=A0 if (len &gt; sz - 1)<br>
+=C2=A0 =C2=A0 len =3D sz - 1;<br>
+=C2=A0 return read_string (raw, len, outbuf);<br>
+}<br>
+<br>
=C2=A0static int<br>
=C2=A0grub_udf_iterate_dir (grub_fshelp_node_t dir,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_fshelp_iterate_dir_hook_t hook, void *hook_data)<br>
@@ -1197,7 +1216,7 @@ grub_udf_label (grub_device_t device, char **label)<b=
r>
<br>
=C2=A0 =C2=A0if (data)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 =C2=A0 *label =3D read_string (data-&gt;lvd.ident, sizeof (d=
ata-&gt;lvd.ident), 0);<br>
+=C2=A0 =C2=A0 =C2=A0 *label =3D read_dstring (data-&gt;lvd.ident, sizeof (=
data-&gt;lvd.ident), 0);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (data);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0else<br>
--<br>
1.7.9.5<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a114bc9d6630e8705562baac3--

