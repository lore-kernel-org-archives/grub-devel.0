Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dn3fZ-0005tf-VX
	for mharc-grub-devel@gnu.org; Wed, 30 Aug 2017 10:08:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39024)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dn3fW-0005rc-5k
	for grub-devel@gnu.org; Wed, 30 Aug 2017 10:08:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dn3fP-0001wO-4D
	for grub-devel@gnu.org; Wed, 30 Aug 2017 10:08:34 -0400
Received: from mail-oi0-x22e.google.com ([2607:f8b0:4003:c06::22e]:35985)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dn3fO-0001wD-SE
	for grub-devel@gnu.org; Wed, 30 Aug 2017 10:08:27 -0400
Received: by mail-oi0-x22e.google.com with SMTP id t75so52041665oie.3
	for <grub-devel@gnu.org>; Wed, 30 Aug 2017 07:08:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=7dHmrkexveJpTd6AadUIn0oh4kwHDEjsvqZtBjBUFBc=;
	b=vb5xQKO/Vhs1udR8daUP0fTET69oGg02ViY9jTH162rzOKxINGyxfrp6Eg6l64rNmT
	WZjph3vr5l1hlFwaa9Ro1u+Cs+BRL1ZT5Js/v5kfacIEvR5O9IFSpp9T3RSbU4DZjBEC
	+srf9rbY/L9ikHpqxumCXqc0/eQ6byNBfmCc1xC9UJjQ0FvXUDTxFNDMw+0wDF4NwrcL
	gjqWNeINBFYuaGLzQQ+Ls4cPZeZPg5ocIN/G2GMW+OtAWw3sSykPdmNr5Md9rh4eSw4Z
	kf1lzgz+CLsbwH2s83+rfMjnDHnnbgHUAe7DaB55eKzGCbSinZzX8q6EbeGVPNoi98yl
	uvrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=7dHmrkexveJpTd6AadUIn0oh4kwHDEjsvqZtBjBUFBc=;
	b=eY7O0Q5nG2PJnXVYcuI3waF6xFIe4RbEszXqqNKZoFEcdpS/K5xD/pD5rgPw0cKmea
	k4+dP6cSAWZSx9u6AEXPC6YhhFfTu/+RB/X+dIOjHWDGIgsdIDrObY/JXJ8oQXCJWhDH
	D5l2xMJx4YqXURskKHJKpfojpyMUHN0wccDNLuiobDFu38qFc0UOkK2GucTkrl9Iy9Y1
	KBuNWgOMS5XPgTwNjNyp9M9MGBfqoBaO7ttw7i2XBQqIS3yffyu3InuCfgTfXkWQtaib
	MKPwDR7DxwAoiTPrG144AER1ADH/JkCsyUCKxRz54TKuK4QFMWh9ZAflVsHO882HCfnV
	NB2g==
X-Gm-Message-State: AHYfb5gT85Ozx+SYocqeoa87UaHZdmPgHp3n6yjyipMDXHoe5sxQ0sSu
	miyNiRB0Jgp3u7WzCT3lvxZMyHXCAm33
X-Received: by 10.202.104.160 with SMTP id o32mr1637425oik.66.1504102105644;
	Wed, 30 Aug 2017 07:08:25 -0700 (PDT)
MIME-Version: 1.0
References: <alpine.DEB.2.11.1605011429120.4698@eru.sfritsch.de>
In-Reply-To: <alpine.DEB.2.11.1605011429120.4698@eru.sfritsch.de>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 30 Aug 2017 14:08:15 +0000
Message-ID: <CAEaD8JN9jAFHxewc1xdRQGyjT9B39ZAj-5BNHU1sKz_MyCdftQ@mail.gmail.com>
Subject: Re: [PATCH] Implement checksum verification for gunzip
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a1140a97eb686c80557f90fb4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::22e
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
X-List-Received-Date: Wed, 30 Aug 2017 14:08:36 -0000

--001a1140a97eb686c80557f90fb4
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Committed, thanks

Le Sun, May 1, 2016 =C3=A0 2:33 PM, Stefan Fritsch <sf@sfritsch.de> a =C3=
=A9crit :

> This implements the crc32 check for the gzip format. Support for zlib's
> adler checksum is not included, yet.
>
> diff --git a/contrib/grub2/grub-core/io/gzio.c
> b/contrib/grub2/grub-core/io/gzio.c
> index 0f2ea6b..432f0aa 100644
> --- a/contrib/grub2/grub-core/io/gzio.c
> +++ b/contrib/grub2/grub-core/io/gzio.c
> @@ -43,6 +43,7 @@
>  #include <grub/dl.h>
>  #include <grub/deflate.h>
>  #include <grub/i18n.h>
> +#include <grub/crypto.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -94,6 +95,14 @@ struct grub_gzio
>    struct huft *tl;
>    /* The distance code table.  */
>    struct huft *td;
> +  /* The checksum algorithm */
> +  const gcry_md_spec_t *hdesc;
> +  /* The wanted checksum */
> +  grub_uint32_t orig_checksum;
> +  /* The uncompressed length */
> +  grub_size_t orig_len;
> +  /* Context for checksum calculation */
> +  grub_uint8_t *hcontext;
>    /* The lookup bits for the literal/length code table. */
>    int bl;
>    /* The lookup bits for the distance code table.  */
> @@ -180,7 +189,7 @@ test_gzip_header (grub_file_t file)
>      grub_uint8_t os_type;
>    } hdr;
>    grub_uint16_t extra_len;
> -  grub_uint32_t orig_len;
> +  grub_uint32_t crc32;
>    grub_gzio_t gzio =3D file->data;
>
>    if (grub_file_tell (gzio->file) !=3D 0)
> @@ -215,12 +224,15 @@ test_gzip_header (grub_file_t file)
>
>    /* FIXME: don't do this on not easily seekable files.  */
>    {
> -    grub_file_seek (gzio->file, grub_file_size (gzio->file) - 4);
> -    if (grub_file_read (gzio->file, &orig_len, 4) !=3D 4)
> +    grub_file_seek (gzio->file, grub_file_size (gzio->file) - 8);
> +    if (grub_file_read (gzio->file, &crc32, 4) !=3D 4)
> +      return 0;
> +    gzio->orig_checksum =3D grub_le_to_cpu32 (crc32);
> +    if (grub_file_read (gzio->file, &gzio->orig_len, 4) !=3D 4)
>        return 0;
>      /* FIXME: this does not handle files whose original size is over 4GB=
.
>         But how can we know the real original size?  */
> -    file->size =3D grub_le_to_cpu32 (orig_len);
> +    file->size =3D grub_le_to_cpu32 (gzio->orig_len);
>    }
>
>    initialize_tables (gzio);
> @@ -1095,7 +1107,23 @@ inflate_window (grub_gzio_t gzio)
>
>    gzio->saved_offset +=3D gzio->wp;
>
> -  /* XXX do CRC calculation here! */
> +  if (gzio->hcontext)
> +    {
> +      gzio->hdesc->write (gzio->hcontext, gzio->slide, gzio->wp);
> +
> +      if (gzio->saved_offset =3D=3D gzio->orig_len)
> +       {
> +         grub_uint32_t csum;
> +
> +         gzio->hdesc->final (gzio->hcontext);
> +         csum =3D *(grub_uint32_t *)gzio->hdesc->read (gzio->hcontext);
> +         csum =3D grub_be_to_cpu32 (csum);
> +         if (csum !=3D gzio->orig_checksum)
> +           grub_error (GRUB_ERR_BAD_COMPRESSED_DATA,
> +                       "checksum mismatch %08x/%08x",
> +                       gzio->orig_checksum, csum);
> +       }
> +    }
>  }
>
>
> @@ -1118,6 +1146,9 @@ initialize_tables (grub_gzio_t gzio)
>    huft_free (gzio->td);
>    gzio->tl =3D NULL;
>    gzio->td =3D NULL;
> +
> +  if (gzio->hcontext)
> +    gzio->hdesc->init(gzio->hcontext);
>  }
>
>
> @@ -1143,6 +1174,9 @@ grub_gzio_open (grub_file_t io, const char *name
> __attribute__ ((unused)))
>
>    gzio->file =3D io;
>
> +  gzio->hdesc =3D GRUB_MD_CRC32;
> +  gzio->hcontext =3D grub_malloc(gzio->hdesc->contextsize);
> +
>    file->device =3D io->device;
>    file->data =3D gzio;
>    file->fs =3D &grub_gzio_fs;
> @@ -1151,6 +1185,7 @@ grub_gzio_open (grub_file_t io, const char *name
> __attribute__ ((unused)))
>    if (! test_gzip_header (file))
>      {
>        grub_errno =3D GRUB_ERR_NONE;
> +      grub_free (gzio->hcontext);
>        grub_free (gzio);
>        grub_free (file);
>        grub_file_seek (io, 0);
> @@ -1287,6 +1322,7 @@ grub_gzio_close (grub_file_t file)
>    grub_file_close (gzio->file);
>    huft_free (gzio->tl);
>    huft_free (gzio->td);
> +  grub_free (gzio->hcontext);
>    grub_free (gzio);
>
>    /* No need to close the same device twice.  */
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1140a97eb686c80557f90fb4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Committed, thanks<br><br><div class=3D"gmail_quote"><div d=
ir=3D"ltr">Le=C2=A0Sun, May 1, 2016 =C3=A0=C2=A02:33 PM, Stefan Fritsch &lt=
;<a href=3D"mailto:sf@sfritsch.de">sf@sfritsch.de</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">This implements the crc32 chec=
k for the gzip format. Support for zlib&#39;s<br>
adler checksum is not included, yet.<br>
<br>
diff --git a/contrib/grub2/grub-core/io/gzio.c b/contrib/grub2/grub-core/io=
/gzio.c<br>
index 0f2ea6b..432f0aa 100644<br>
--- a/contrib/grub2/grub-core/io/gzio.c<br>
+++ b/contrib/grub2/grub-core/io/gzio.c<br>
@@ -43,6 +43,7 @@<br>
=C2=A0#include &lt;grub/dl.h&gt;<br>
=C2=A0#include &lt;grub/deflate.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/crypto.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -94,6 +95,14 @@ struct grub_gzio<br>
=C2=A0 =C2=A0struct huft *tl;<br>
=C2=A0 =C2=A0/* The distance code table.=C2=A0 */<br>
=C2=A0 =C2=A0struct huft *td;<br>
+=C2=A0 /* The checksum algorithm */<br>
+=C2=A0 const gcry_md_spec_t *hdesc;<br>
+=C2=A0 /* The wanted checksum */<br>
+=C2=A0 grub_uint32_t orig_checksum;<br>
+=C2=A0 /* The uncompressed length */<br>
+=C2=A0 grub_size_t orig_len;<br>
+=C2=A0 /* Context for checksum calculation */<br>
+=C2=A0 grub_uint8_t *hcontext;<br>
=C2=A0 =C2=A0/* The lookup bits for the literal/length code table. */<br>
=C2=A0 =C2=A0int bl;<br>
=C2=A0 =C2=A0/* The lookup bits for the distance code table.=C2=A0 */<br>
@@ -180,7 +189,7 @@ test_gzip_header (grub_file_t file)<br>
=C2=A0 =C2=A0 =C2=A0grub_uint8_t os_type;<br>
=C2=A0 =C2=A0} hdr;<br>
=C2=A0 =C2=A0grub_uint16_t extra_len;<br>
-=C2=A0 grub_uint32_t orig_len;<br>
+=C2=A0 grub_uint32_t crc32;<br>
=C2=A0 =C2=A0grub_gzio_t gzio =3D file-&gt;data;<br>
<br>
=C2=A0 =C2=A0if (grub_file_tell (gzio-&gt;file) !=3D 0)<br>
@@ -215,12 +224,15 @@ test_gzip_header (grub_file_t file)<br>
<br>
=C2=A0 =C2=A0/* FIXME: don&#39;t do this on not easily seekable files.=C2=
=A0 */<br>
=C2=A0 =C2=A0{<br>
-=C2=A0 =C2=A0 grub_file_seek (gzio-&gt;file, grub_file_size (gzio-&gt;file=
) - 4);<br>
-=C2=A0 =C2=A0 if (grub_file_read (gzio-&gt;file, &amp;orig_len, 4) !=3D 4)=
<br>
+=C2=A0 =C2=A0 grub_file_seek (gzio-&gt;file, grub_file_size (gzio-&gt;file=
) - 8);<br>
+=C2=A0 =C2=A0 if (grub_file_read (gzio-&gt;file, &amp;crc32, 4) !=3D 4)<br=
>
+=C2=A0 =C2=A0 =C2=A0 return 0;<br>
+=C2=A0 =C2=A0 gzio-&gt;orig_checksum =3D grub_le_to_cpu32 (crc32);<br>
+=C2=A0 =C2=A0 if (grub_file_read (gzio-&gt;file, &amp;gzio-&gt;orig_len, 4=
) !=3D 4)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;<br>
=C2=A0 =C2=A0 =C2=A0/* FIXME: this does not handle files whose original siz=
e is over 4GB.<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 But how can we know the real original size?=C2=
=A0 */<br>
-=C2=A0 =C2=A0 file-&gt;size =3D grub_le_to_cpu32 (orig_len);<br>
+=C2=A0 =C2=A0 file-&gt;size =3D grub_le_to_cpu32 (gzio-&gt;orig_len);<br>
=C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0initialize_tables (gzio);<br>
@@ -1095,7 +1107,23 @@ inflate_window (grub_gzio_t gzio)<br>
<br>
=C2=A0 =C2=A0gzio-&gt;saved_offset +=3D gzio-&gt;wp;<br>
<br>
-=C2=A0 /* XXX do CRC calculation here! */<br>
+=C2=A0 if (gzio-&gt;hcontext)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 gzio-&gt;hdesc-&gt;write (gzio-&gt;hcontext, gzio-&gt=
;slide, gzio-&gt;wp);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (gzio-&gt;saved_offset =3D=3D gzio-&gt;orig_len)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_uint32_t csum;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0gzio-&gt;hdesc-&gt;final (gzio-&gt;hcont=
ext);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0csum =3D *(grub_uint32_t *)gzio-&gt;hdes=
c-&gt;read (gzio-&gt;hcontext);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0csum =3D grub_be_to_cpu32 (csum);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (csum !=3D gzio-&gt;orig_checksum)<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_BAD_COMPRESS=
ED_DATA,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&quot;checksum mismatch %08x/%08x&quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0gzio-&gt;orig_checksum, csum);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0}<br>
<br>
<br>
@@ -1118,6 +1146,9 @@ initialize_tables (grub_gzio_t gzio)<br>
=C2=A0 =C2=A0huft_free (gzio-&gt;td);<br>
=C2=A0 =C2=A0gzio-&gt;tl =3D NULL;<br>
=C2=A0 =C2=A0gzio-&gt;td =3D NULL;<br>
+<br>
+=C2=A0 if (gzio-&gt;hcontext)<br>
+=C2=A0 =C2=A0 gzio-&gt;hdesc-&gt;init(gzio-&gt;hcontext);<br>
=C2=A0}<br>
<br>
<br>
@@ -1143,6 +1174,9 @@ grub_gzio_open (grub_file_t io, const char *name __at=
tribute__ ((unused)))<br>
<br>
=C2=A0 =C2=A0gzio-&gt;file =3D io;<br>
<br>
+=C2=A0 gzio-&gt;hdesc =3D GRUB_MD_CRC32;<br>
+=C2=A0 gzio-&gt;hcontext =3D grub_malloc(gzio-&gt;hdesc-&gt;contextsize);<=
br>
+<br>
=C2=A0 =C2=A0file-&gt;device =3D io-&gt;device;<br>
=C2=A0 =C2=A0file-&gt;data =3D gzio;<br>
=C2=A0 =C2=A0file-&gt;fs =3D &amp;grub_gzio_fs;<br>
@@ -1151,6 +1185,7 @@ grub_gzio_open (grub_file_t io, const char *name __at=
tribute__ ((unused)))<br>
=C2=A0 =C2=A0if (! test_gzip_header (file))<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (gzio-&gt;hcontext);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (gzio);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (file);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_file_seek (io, 0);<br>
@@ -1287,6 +1322,7 @@ grub_gzio_close (grub_file_t file)<br>
=C2=A0 =C2=A0grub_file_close (gzio-&gt;file);<br>
=C2=A0 =C2=A0huft_free (gzio-&gt;tl);<br>
=C2=A0 =C2=A0huft_free (gzio-&gt;td);<br>
+=C2=A0 grub_free (gzio-&gt;hcontext);<br>
=C2=A0 =C2=A0grub_free (gzio);<br>
<br>
=C2=A0 =C2=A0/* No need to close the same device twice.=C2=A0 */<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--001a1140a97eb686c80557f90fb4--

