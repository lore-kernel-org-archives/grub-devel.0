Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSQm4-0007yo-Ro
	for mharc-grub-devel@gnu.org; Wed, 06 Nov 2019 14:15:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:35623)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iSQm0-0007yQ-OF
 for grub-devel@gnu.org; Wed, 06 Nov 2019 14:15:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iSQly-0001xQ-Hg
 for grub-devel@gnu.org; Wed, 06 Nov 2019 14:15:20 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:42815)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iSQly-0001uf-8k
 for grub-devel@gnu.org; Wed, 06 Nov 2019 14:15:18 -0500
Received: by mail-ed1-x541.google.com with SMTP id m13so13987912edv.9
 for <grub-devel@gnu.org>; Wed, 06 Nov 2019 11:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=1zRU3+nFmnoIGcSMr+zETI52BmItJoQqtMMlD2t0NZU=;
 b=SIkXi05ojjdYg7apoyu8PhmiBWXJ3L8OReoXu2W2F8eRtAg6cmWzuUGqJ7IE3yoNeV
 B8fpbyatrpqSp3hLDfQ7voB/PJDse2qnxDYJ2W5focK+TIj3FU+Iy6lECSVN/Ge+wIJs
 Em2o1m+RzmVhMpBeJOU7dIbTKZWgvS+/vFst+tEHAGtjm0VFTJCDhc1+15SkFuwKBVBp
 QdOHYE++uI6kgcc/ClreLv58b4fdGDVtgEZrM+rFpGKPYyG4IhAvzpkvOuSCZE53/1Pu
 4HJU/tZLkqCzC9QWnm5wJQdsy4Dw0WS55FPlIL9m350mWNAVQIlA5ziCxBhEVf3HVUiE
 Vwlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=1zRU3+nFmnoIGcSMr+zETI52BmItJoQqtMMlD2t0NZU=;
 b=Wp4XwePqVkTS1R9AibmIamCdKcks7SlzWwvWQYrjVr6clfbx6jTw362lDMouWk13DX
 xrc7ALnzJZwBTI6V5uQhe/ddS+4hcrunahN2VxiEeYWpW306vin3bWMqv3an8Y108dfL
 njpPoDcaL3xaI+sX6xTw2B6G29jsDY2OoDhb5ZLZhctrqDk6imH9lw3AxUR1THO0iFJ3
 QvM8oYlaG8AxdqUOhb9+Ro372iFa34o1WzNuOdxWUXFmGpsR4f7NQITbqwVf/r2cDK0n
 Wmt7aJ6sa8aiSV3RFo3HytKNDC8zEoWK733D6Fv9PSg2PxE9IvD54WAOJc/hL8myrShK
 Mm1g==
X-Gm-Message-State: APjAAAVVAW1WSVZO1AD7kJF8M4Q2tPt0K5s7wsn/QjOoS2JefYDrXM/q
 3LU4GJdAegzUKP+ek/9wePLoC65X4WJxDQixkukNGzXz
X-Google-Smtp-Source: APXvYqy517pfmekgepfLGWPzXTUGIWEfsA+ztrW8rMPc+6Qld6ng7ZJJnD1712as6f8bUDt+IrzSoBKfkP+mn4zxM6A=
X-Received: by 2002:a50:d80c:: with SMTP id o12mr4553840edj.251.1573067715961; 
 Wed, 06 Nov 2019 11:15:15 -0800 (PST)
MIME-Version: 1.0
References: <20191105091949.29559-1-mchang@suse.com>
In-Reply-To: <20191105091949.29559-1-mchang@suse.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 6 Nov 2019 11:15:04 -0800
Message-ID: <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000006ae7b80596b25e54"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::541
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 06 Nov 2019 19:15:22 -0000

--0000000000006ae7b80596b25e54
Content-Type: text/plain; charset="UTF-8"

Please don't do it this way. The right solution is to move it to separate
module and include zstd module when needed. Not everybody uses btrfs
embedded area. I recommend not to use it. Using mbr gap or BBP is the
recommended way.

On Tue, 5 Nov 2019, 01:25 Michael Chang, <MChang@suse.com> wrote:

> The zstd support in btrfs has dependenciy to zstd module and core.img
> grows its size significantly to 75KB on my system. The resulted image
> cannot be installed into btrfs bootloader area in the size of 64KB and
> eventually fails with following message.
>
> /usr/sbin/grub-install: warning: your core.img is unusually large.  It
> won't fit in the embedding area.
> /usr/sbin/grub-install: error: filesystem `btrfs' doesn't support
> blocklists.
>
> The patch disabled the zstd support of btrfs in pc-bios platform to
> avoid the regression. The resulting size is 56KB, albeit a bit too close
> to the 64KB but works. This is simple workaround until a proper fix
> landed upstream.
>
> Signed-off-by: Michael Chang <mchang@suse.com>
> ---
>  grub-core/fs/btrfs.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> index 48bd3d04a..8f98892d3 100644
> --- a/grub-core/fs/btrfs.c
> +++ b/grub-core/fs/btrfs.c
> @@ -17,6 +17,7 @@
>   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
>   */
>
> +#ifndef GRUB_MACHINE_PCBIOS
>  /*
>   * Tell zstd to expose functions that aren't part of the stable API, which
>   * aren't safe to use when linking against a dynamic library. We vendor
> in a
> @@ -24,6 +25,7 @@
>   * functions to provide our own allocator, which uses grub_malloc(), to
> zstd.
>   */
>  #define ZSTD_STATIC_LINKING_ONLY
> +#endif
>
>  #include <grub/err.h>
>  #include <grub/file.h>
> @@ -35,7 +37,9 @@
>  #include <grub/lib/crc.h>
>  #include <grub/deflate.h>
>  #include <minilzo.h>
> +#ifndef GRUB_MACHINE_PCBIOS
>  #include <zstd.h>
> +#endif
>  #include <grub/i18n.h>
>  #include <grub/btrfs.h>
>  #include <grub/crypto.h>
> @@ -56,8 +60,10 @@ GRUB_MOD_LICENSE ("GPLv3+");
>  #define GRUB_BTRFS_LZO_BLOCK_MAX_CSIZE (GRUB_BTRFS_LZO_BLOCK_SIZE + \
>                                      (GRUB_BTRFS_LZO_BLOCK_SIZE / 16) + 64
> + 3)
>
> +#ifndef GRUB_MACHINE_PCBIOS
>  #define ZSTD_BTRFS_MAX_WINDOWLOG 17
>  #define ZSTD_BTRFS_MAX_INPUT     (1 << ZSTD_BTRFS_MAX_WINDOWLOG)
> +#endif
>
>  typedef grub_uint8_t grub_btrfs_checksum_t[0x20];
>  typedef grub_uint16_t grub_btrfs_uuid_t[8];
> @@ -229,7 +235,9 @@ struct grub_btrfs_extent_data
>  #define GRUB_BTRFS_COMPRESSION_NONE 0
>  #define GRUB_BTRFS_COMPRESSION_ZLIB 1
>  #define GRUB_BTRFS_COMPRESSION_LZO  2
> +#ifndef GRUB_MACHINE_PCBIOS
>  #define GRUB_BTRFS_COMPRESSION_ZSTD 3
> +#endif
>
>  #define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100
>
> @@ -1229,6 +1237,7 @@ grub_btrfs_read_inode (struct grub_btrfs_data *data,
>    return grub_btrfs_read_logical (data, elemaddr, inode, sizeof (*inode),
> 0);
>  }
>
> +#ifndef GRUB_MACHINE_PCBIOS
>  static void *grub_zstd_malloc (void *state __attribute__((unused)),
> size_t size)
>  {
>    return grub_malloc (size);
> @@ -1318,6 +1327,7 @@ err:
>
>    return ret;
>  }
> +#endif
>
>  static grub_ssize_t
>  grub_btrfs_lzo_decompress(char *ibuf, grub_size_t isize, grub_off_t off,
> @@ -1494,8 +1504,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> *data,
>
>        if (data->extent->compression != GRUB_BTRFS_COMPRESSION_NONE
>           && data->extent->compression != GRUB_BTRFS_COMPRESSION_ZLIB
> +#ifndef GRUB_MACHINE_PCBIOS
>           && data->extent->compression != GRUB_BTRFS_COMPRESSION_LZO
>           && data->extent->compression != GRUB_BTRFS_COMPRESSION_ZSTD)
> +#else
> +         && data->extent->compression != GRUB_BTRFS_COMPRESSION_LZO)
> +#endif
>         {
>           grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
>                       "compression type 0x%x not supported",
> @@ -1535,6 +1549,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data *data,
>                   != (grub_ssize_t) csize)
>                 return -1;
>             }
> +#ifndef GRUB_MACHINE_PCBIOS
>           else if (data->extent->compression ==
> GRUB_BTRFS_COMPRESSION_ZSTD)
>             {
>               if (grub_btrfs_zstd_decompress (data->extent->inl,
> data->extsize -
> @@ -1544,6 +1559,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data *data,
>                   != (grub_ssize_t) csize)
>                 return -1;
>             }
> +#endif
>           else
>             grub_memcpy (buf, data->extent->inl + extoff, csize);
>           break;
> @@ -1581,10 +1597,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> *data,
>                 ret = grub_btrfs_lzo_decompress (tmp, zsize, extoff
>                                     + grub_le_to_cpu64
> (data->extent->offset),
>                                     buf, csize);
> +#ifndef GRUB_MACHINE_PCBIOS
>               else if (data->extent->compression ==
> GRUB_BTRFS_COMPRESSION_ZSTD)
>                 ret = grub_btrfs_zstd_decompress (tmp, zsize, extoff
>                                     + grub_le_to_cpu64
> (data->extent->offset),
>                                     buf, csize);
> +#endif
>               else
>                 ret = -1;
>
> --
> 2.16.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000006ae7b80596b25e54
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Please don&#39;t do it this way. The right solution is to=
 move it to separate module and include zstd module when needed. Not everyb=
ody uses btrfs embedded area. I recommend not to use it. Using mbr gap or B=
BP is the recommended way.</div><br><div class=3D"gmail_quote"><div dir=3D"=
ltr" class=3D"gmail_attr">On Tue, 5 Nov 2019, 01:25 Michael Chang, &lt;<a h=
ref=3D"mailto:MChang@suse.com">MChang@suse.com</a>&gt; wrote:<br></div><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #c=
cc solid;padding-left:1ex">The zstd support in btrfs has dependenciy to zst=
d module and core.img<br>
grows its size significantly to 75KB on my system. The resulted image<br>
cannot be installed into btrfs bootloader area in the size of 64KB and<br>
eventually fails with following message.<br>
<br>
/usr/sbin/grub-install: warning: your core.img is unusually large.=C2=A0 It=
<br>
won&#39;t fit in the embedding area.<br>
/usr/sbin/grub-install: error: filesystem `btrfs&#39; doesn&#39;t support<b=
r>
blocklists.<br>
<br>
The patch disabled the zstd support of btrfs in pc-bios platform to<br>
avoid the regression. The resulting size is 56KB, albeit a bit too close<br=
>
to the 64KB but works. This is simple workaround until a proper fix<br>
landed upstream.<br>
<br>
Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.com" target=
=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
---<br>
=C2=A0grub-core/fs/btrfs.c | 18 ++++++++++++++++++<br>
=C2=A01 file changed, 18 insertions(+)<br>
<br>
diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
index 48bd3d04a..8f98892d3 100644<br>
--- a/grub-core/fs/btrfs.c<br>
+++ b/grub-core/fs/btrfs.c<br>
@@ -17,6 +17,7 @@<br>
=C2=A0 *=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a href=3D"http://www=
.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"_blank">http://=
www.gnu.org/licenses/</a>&gt;.<br>
=C2=A0 */<br>
<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0/*<br>
=C2=A0 * Tell zstd to expose functions that aren&#39;t part of the stable A=
PI, which<br>
=C2=A0 * aren&#39;t safe to use when linking against a dynamic library. We =
vendor in a<br>
@@ -24,6 +25,7 @@<br>
=C2=A0 * functions to provide our own allocator, which uses grub_malloc(), =
to zstd.<br>
=C2=A0 */<br>
=C2=A0#define ZSTD_STATIC_LINKING_ONLY<br>
+#endif<br>
<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
=C2=A0#include &lt;grub/file.h&gt;<br>
@@ -35,7 +37,9 @@<br>
=C2=A0#include &lt;grub/lib/crc.h&gt;<br>
=C2=A0#include &lt;grub/deflate.h&gt;<br>
=C2=A0#include &lt;minilzo.h&gt;<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0#include &lt;zstd.h&gt;<br>
+#endif<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
=C2=A0#include &lt;grub/btrfs.h&gt;<br>
=C2=A0#include &lt;grub/crypto.h&gt;<br>
@@ -56,8 +60,10 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
=C2=A0#define GRUB_BTRFS_LZO_BLOCK_MAX_CSIZE (GRUB_BTRFS_LZO_BLOCK_SIZE + \=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0(GRUB_BTRFS_LZO_=
BLOCK_SIZE / 16) + 64 + 3)<br>
<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0#define ZSTD_BTRFS_MAX_WINDOWLOG 17<br>
=C2=A0#define ZSTD_BTRFS_MAX_INPUT=C2=A0 =C2=A0 =C2=A0(1 &lt;&lt; ZSTD_BTRF=
S_MAX_WINDOWLOG)<br>
+#endif<br>
<br>
=C2=A0typedef grub_uint8_t grub_btrfs_checksum_t[0x20];<br>
=C2=A0typedef grub_uint16_t grub_btrfs_uuid_t[8];<br>
@@ -229,7 +235,9 @@ struct grub_btrfs_extent_data<br>
=C2=A0#define GRUB_BTRFS_COMPRESSION_NONE 0<br>
=C2=A0#define GRUB_BTRFS_COMPRESSION_ZLIB 1<br>
=C2=A0#define GRUB_BTRFS_COMPRESSION_LZO=C2=A0 2<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0#define GRUB_BTRFS_COMPRESSION_ZSTD 3<br>
+#endif<br>
<br>
=C2=A0#define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100<br>
<br>
@@ -1229,6 +1237,7 @@ grub_btrfs_read_inode (struct grub_btrfs_data *data,<=
br>
=C2=A0 =C2=A0return grub_btrfs_read_logical (data, elemaddr, inode, sizeof =
(*inode), 0);<br>
=C2=A0}<br>
<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0static void *grub_zstd_malloc (void *state __attribute__((unused)), s=
ize_t size)<br>
=C2=A0{<br>
=C2=A0 =C2=A0return grub_malloc (size);<br>
@@ -1318,6 +1327,7 @@ err:<br>
<br>
=C2=A0 =C2=A0return ret;<br>
=C2=A0}<br>
+#endif<br>
<br>
=C2=A0static grub_ssize_t<br>
=C2=A0grub_btrfs_lzo_decompress(char *ibuf, grub_size_t isize, grub_off_t o=
ff,<br>
@@ -1494,8 +1504,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data *data=
,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (data-&gt;extent-&gt;compression !=3D GRUB_BT=
RFS_COMPRESSION_NONE<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; data-&gt;extent-&gt;compressi=
on !=3D GRUB_BTRFS_COMPRESSION_ZLIB<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; data-&gt;extent-&gt;compressi=
on !=3D GRUB_BTRFS_COMPRESSION_LZO<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; data-&gt;extent-&gt;compressi=
on !=3D GRUB_BTRFS_COMPRESSION_ZSTD)<br>
+#else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; data-&gt;extent-&gt;compressi=
on !=3D GRUB_BTRFS_COMPRESSION_LZO)<br>
+#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET=
,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;compression type 0x%x not supported&quot;,<br>
@@ -1535,6 +1549,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data *data,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 !=3D (grub_s=
size_t) csize)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (data-&gt;extent-&gt;compression=
 =3D=3D GRUB_BTRFS_COMPRESSION_ZSTD)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_btrfs_zstd_decomp=
ress (data-&gt;extent-&gt;inl, data-&gt;extsize -<br>
@@ -1544,6 +1559,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data *data,=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 !=3D (grub_s=
size_t) csize)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -1;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy (buf, data-&gt;extent=
-&gt;inl + extoff, csize);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
@@ -1581,10 +1597,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data *dat=
a,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D grub_btrfs_=
lzo_decompress (tmp, zsize, extoff<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + grub_le_to_cpu64 (da=
ta-&gt;extent-&gt;offset),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf, csize);<br>
+#ifndef GRUB_MACHINE_PCBIOS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else if (data-&gt;extent-&=
gt;compression =3D=3D GRUB_BTRFS_COMPRESSION_ZSTD)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D grub_btrfs_=
zstd_decompress (tmp, zsize, extoff<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + grub_le_to_cpu64 (da=
ta-&gt;extent-&gt;offset),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf, csize);<br>
+#endif<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ret =3D -1;<br>
<br>
-- <br>
2.16.4<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000006ae7b80596b25e54--

