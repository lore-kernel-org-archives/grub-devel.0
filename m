Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iSa2Z-0006y0-AL
	for mharc-grub-devel@gnu.org; Thu, 07 Nov 2019 00:09:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:56560)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iSa2U-0006xq-9o
 for grub-devel@gnu.org; Thu, 07 Nov 2019 00:09:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iSa2S-0003PG-0E
 for grub-devel@gnu.org; Thu, 07 Nov 2019 00:08:58 -0500
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:37188)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iSa2R-0003Nk-KO
 for grub-devel@gnu.org; Thu, 07 Nov 2019 00:08:55 -0500
Received: by mail-ed1-x543.google.com with SMTP id k14so813571eds.4
 for <grub-devel@gnu.org>; Wed, 06 Nov 2019 21:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=zTWfb1XD0I7oG34DfgUnstz02ZlB3c0LCayF3Sxc5D8=;
 b=gDH+nW0g3rKAxw9JShyjfa63MLaS9bE5T0vbva5nxRLv8X4bIDRoA14YS3KeFcwEqR
 MdwMQKIlt6hxgy7c/ExHe+vrSxkv1Y7t4zmzqYbQAzPaffYcOSI0Qz9yQQIi2AnylGV0
 F8RzmiaPudP2qpeK6z+tt3BRuAW5uW71CPJpAWAkmhpTLEEVefrkflNNg36Oz+M2ATsE
 bsIgS69WsNpsnO6/55fNHvVJJMvk7OsrQnIwjK2FZ5lm6W3kX6EsyrB9UCSIYk0mdYed
 FiKkcYfVl+1ZTeW3EdTzC2XGRLI9e8bMGaktwt6BrdgpfmyPrKzXnwMliwV06ruIai7N
 NR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=zTWfb1XD0I7oG34DfgUnstz02ZlB3c0LCayF3Sxc5D8=;
 b=nMhtOszKmm5wP6cnAb5DuO/IprE1bsZ7yYSJw8VtdNSUCB597FnseCmY1iiEPgaU9Y
 Kro1dJgoJv9jW6yqik98gk6IwDT/nznbfgti375ZyUmpT6nyubs6J+AE6RHDtwcI/8tS
 pmH5wd//+BtJzMgWhhce2u7Y+exaZ/ygAwUags9i/FUv+911seEDfQBKRiZosOSuV/Ab
 Ljoo9GXMq03VImiNfTI7Iy66B+U9daSUZE/mJjrGBri1Ur50NmLD5FrsjnPboTcDJ9XC
 +EZAjV0iHHYBP43SFbA2RV+w5qWG5qbaFclRcjpAbdBTs3OrkjLQQkd0cFT6QXzdFrdA
 /jJA==
X-Gm-Message-State: APjAAAV8vpVieKqn2tfimGtoTBpW/FvGhIXuybXBztZbQoxdnf9dQkz0
 AD8HR7EwNsf54t6lAxUcDuVcKRWoY0GENmftyPGjWfHC
X-Google-Smtp-Source: APXvYqw3iMbOabw3XkjjaxFPQZNynUfkOU1ZPpAHJiJub8Ln6wT0V5MpKkgGunj5365BSi0D+x5C5XWC7QgLWYm7300=
X-Received: by 2002:a17:906:a40e:: with SMTP id
 l14mr1245564ejz.168.1573103333400; 
 Wed, 06 Nov 2019 21:08:53 -0800 (PST)
MIME-Version: 1.0
References: <20191105091949.29559-1-mchang@suse.com>
 <CAEaD8JOP8haYS3_ZatzNNGwfvKbHRq08kM1MmX2h4oSAMO_Wtg@mail.gmail.com>
 <20191107045504.GA4084@mazu>
In-Reply-To: <20191107045504.GA4084@mazu>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 6 Nov 2019 21:08:41 -0800
Message-ID: <CAEaD8JMMXS34MejD0QotKqUB98fzgODmn+Gs7xP5pc7NP+5EeA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: disable zstd support for i386-pc
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="00000000000061e6830596baa9f5"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Thu, 07 Nov 2019 05:09:01 -0000

--00000000000061e6830596baa9f5
Content-Type: text/plain; charset="UTF-8"

On Wed, 6 Nov 2019, 20:55 Michael Chang, <MChang@suse.com> wrote:

> On Wed, Nov 06, 2019 at 11:15:04AM -0800, Vladimir 'phcoder' Serbinenko
> wrote:
> > Please don't do it this way. The right solution is to move it to separate
> > module and include zstd module when needed.
>
> I fully agree to work out a proper solution, but before that I think it
> is necessary to stop it from spread out going forward, as the running
> system upgrading to new version could be affected and the consequence is
> fatal - an unbootable system, qualified to be show stopper imho.
>
We don't do a release right now, so I don't think it's justified. Also
increase in size can easily come from a compiler. If an increase in size
can make system unbootable on upgrade, I'd rather be fixing this than just
pepper over it.

>
> > Not everybody uses btrfs
> > embedded area. I recommend not to use it. Using mbr gap or BBP is the
> > recommended way.
>
> The problem here is existing installation would fail to update to new
> grub version if it is using btrfs bootloader area. For new installation
> certainly we could recommend them to do so. or btrfs zstd support will
> be disabled if using a btrfs bootloader area.
>


> Thanks,
> Michael
>
> >
> > On Tue, 5 Nov 2019, 01:25 Michael Chang, <MChang@suse.com> wrote:
> >
> > > The zstd support in btrfs has dependenciy to zstd module and core.img
> > > grows its size significantly to 75KB on my system. The resulted image
> > > cannot be installed into btrfs bootloader area in the size of 64KB and
> > > eventually fails with following message.
> > >
> > > /usr/sbin/grub-install: warning: your core.img is unusually large.  It
> > > won't fit in the embedding area.
> > > /usr/sbin/grub-install: error: filesystem `btrfs' doesn't support
> > > blocklists.
> > >
> > > The patch disabled the zstd support of btrfs in pc-bios platform to
> > > avoid the regression. The resulting size is 56KB, albeit a bit too
> close
> > > to the 64KB but works. This is simple workaround until a proper fix
> > > landed upstream.
> > >
> > > Signed-off-by: Michael Chang <mchang@suse.com>
> > > ---
> > >  grub-core/fs/btrfs.c | 18 ++++++++++++++++++
> > >  1 file changed, 18 insertions(+)
> > >
> > > diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c
> > > index 48bd3d04a..8f98892d3 100644
> > > --- a/grub-core/fs/btrfs.c
> > > +++ b/grub-core/fs/btrfs.c
> > > @@ -17,6 +17,7 @@
> > >   *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > >   */
> > >
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >  /*
> > >   * Tell zstd to expose functions that aren't part of the stable API,
> which
> > >   * aren't safe to use when linking against a dynamic library. We
> vendor
> > > in a
> > > @@ -24,6 +25,7 @@
> > >   * functions to provide our own allocator, which uses grub_malloc(),
> to
> > > zstd.
> > >   */
> > >  #define ZSTD_STATIC_LINKING_ONLY
> > > +#endif
> > >
> > >  #include <grub/err.h>
> > >  #include <grub/file.h>
> > > @@ -35,7 +37,9 @@
> > >  #include <grub/lib/crc.h>
> > >  #include <grub/deflate.h>
> > >  #include <minilzo.h>
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >  #include <zstd.h>
> > > +#endif
> > >  #include <grub/i18n.h>
> > >  #include <grub/btrfs.h>
> > >  #include <grub/crypto.h>
> > > @@ -56,8 +60,10 @@ GRUB_MOD_LICENSE ("GPLv3+");
> > >  #define GRUB_BTRFS_LZO_BLOCK_MAX_CSIZE (GRUB_BTRFS_LZO_BLOCK_SIZE + \
> > >                                      (GRUB_BTRFS_LZO_BLOCK_SIZE / 16)
> + 64
> > > + 3)
> > >
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >  #define ZSTD_BTRFS_MAX_WINDOWLOG 17
> > >  #define ZSTD_BTRFS_MAX_INPUT     (1 << ZSTD_BTRFS_MAX_WINDOWLOG)
> > > +#endif
> > >
> > >  typedef grub_uint8_t grub_btrfs_checksum_t[0x20];
> > >  typedef grub_uint16_t grub_btrfs_uuid_t[8];
> > > @@ -229,7 +235,9 @@ struct grub_btrfs_extent_data
> > >  #define GRUB_BTRFS_COMPRESSION_NONE 0
> > >  #define GRUB_BTRFS_COMPRESSION_ZLIB 1
> > >  #define GRUB_BTRFS_COMPRESSION_LZO  2
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >  #define GRUB_BTRFS_COMPRESSION_ZSTD 3
> > > +#endif
> > >
> > >  #define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100
> > >
> > > @@ -1229,6 +1237,7 @@ grub_btrfs_read_inode (struct grub_btrfs_data
> *data,
> > >    return grub_btrfs_read_logical (data, elemaddr, inode, sizeof
> (*inode),
> > > 0);
> > >  }
> > >
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >  static void *grub_zstd_malloc (void *state __attribute__((unused)),
> > > size_t size)
> > >  {
> > >    return grub_malloc (size);
> > > @@ -1318,6 +1327,7 @@ err:
> > >
> > >    return ret;
> > >  }
> > > +#endif
> > >
> > >  static grub_ssize_t
> > >  grub_btrfs_lzo_decompress(char *ibuf, grub_size_t isize, grub_off_t
> off,
> > > @@ -1494,8 +1504,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> > > *data,
> > >
> > >        if (data->extent->compression != GRUB_BTRFS_COMPRESSION_NONE
> > >           && data->extent->compression != GRUB_BTRFS_COMPRESSION_ZLIB
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >           && data->extent->compression != GRUB_BTRFS_COMPRESSION_LZO
> > >           && data->extent->compression != GRUB_BTRFS_COMPRESSION_ZSTD)
> > > +#else
> > > +         && data->extent->compression != GRUB_BTRFS_COMPRESSION_LZO)
> > > +#endif
> > >         {
> > >           grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> > >                       "compression type 0x%x not supported",
> > > @@ -1535,6 +1549,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> *data,
> > >                   != (grub_ssize_t) csize)
> > >                 return -1;
> > >             }
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >           else if (data->extent->compression ==
> > > GRUB_BTRFS_COMPRESSION_ZSTD)
> > >             {
> > >               if (grub_btrfs_zstd_decompress (data->extent->inl,
> > > data->extsize -
> > > @@ -1544,6 +1559,7 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> *data,
> > >                   != (grub_ssize_t) csize)
> > >                 return -1;
> > >             }
> > > +#endif
> > >           else
> > >             grub_memcpy (buf, data->extent->inl + extoff, csize);
> > >           break;
> > > @@ -1581,10 +1597,12 @@ grub_btrfs_extent_read (struct grub_btrfs_data
> > > *data,
> > >                 ret = grub_btrfs_lzo_decompress (tmp, zsize, extoff
> > >                                     + grub_le_to_cpu64
> > > (data->extent->offset),
> > >                                     buf, csize);
> > > +#ifndef GRUB_MACHINE_PCBIOS
> > >               else if (data->extent->compression ==
> > > GRUB_BTRFS_COMPRESSION_ZSTD)
> > >                 ret = grub_btrfs_zstd_decompress (tmp, zsize, extoff
> > >                                     + grub_le_to_cpu64
> > > (data->extent->offset),
> > >                                     buf, csize);
> > > +#endif
> > >               else
> > >                 ret = -1;
> > >
> > > --
> > > 2.16.4
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> > >
>
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--00000000000061e6830596baa9f5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Wed, 6 Nov 2019, 20:55 Michael Chang, &lt;<a href=
=3D"mailto:MChang@suse.com">MChang@suse.com</a>&gt; wrote:<br></div><blockq=
uote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc =
solid;padding-left:1ex">On Wed, Nov 06, 2019 at 11:15:04AM -0800, Vladimir =
&#39;phcoder&#39; Serbinenko wrote:<br>
&gt; Please don&#39;t do it this way. The right solution is to move it to s=
eparate<br>
&gt; module and include zstd module when needed.<br>
<br>
I fully agree to work out a proper solution, but before that I think it<br>
is necessary to stop it from spread out going forward, as the running<br>
system upgrading to new version could be affected and the consequence is<br=
>
fatal - an unbootable system, qualified to be show stopper imho.<br></block=
quote></div></div><div dir=3D"auto">We don&#39;t do a release right now, so=
 I don&#39;t think it&#39;s justified. Also increase in size can easily com=
e from a compiler. If an increase in size can make system unbootable on upg=
rade, I&#39;d rather be fixing this than just pepper over it.</div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
&gt; Not everybody uses btrfs<br>
&gt; embedded area. I recommend not to use it. Using mbr gap or BBP is the<=
br>
&gt; recommended way.<br>
<br>
The problem here is existing installation would fail to update to new<br>
grub version if it is using btrfs bootloader area. For new installation<br>
certainly we could recommend them to do so. or btrfs zstd support will<br>
be disabled if using a btrfs bootloader area.<br></blockquote></div></div><=
div dir=3D"auto"><br></div><div dir=3D"auto"><div class=3D"gmail_quote"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #=
ccc solid;padding-left:1ex">
<br>
Thanks,<br>
Michael<br>
<br>
&gt; <br>
&gt; On Tue, 5 Nov 2019, 01:25 Michael Chang, &lt;<a href=3D"mailto:MChang@=
suse.com" target=3D"_blank" rel=3D"noreferrer">MChang@suse.com</a>&gt; wrot=
e:<br>
&gt; <br>
&gt; &gt; The zstd support in btrfs has dependenciy to zstd module and core=
.img<br>
&gt; &gt; grows its size significantly to 75KB on my system. The resulted i=
mage<br>
&gt; &gt; cannot be installed into btrfs bootloader area in the size of 64K=
B and<br>
&gt; &gt; eventually fails with following message.<br>
&gt; &gt;<br>
&gt; &gt; /usr/sbin/grub-install: warning: your core.img is unusually large=
.=C2=A0 It<br>
&gt; &gt; won&#39;t fit in the embedding area.<br>
&gt; &gt; /usr/sbin/grub-install: error: filesystem `btrfs&#39; doesn&#39;t=
 support<br>
&gt; &gt; blocklists.<br>
&gt; &gt;<br>
&gt; &gt; The patch disabled the zstd support of btrfs in pc-bios platform =
to<br>
&gt; &gt; avoid the regression. The resulting size is 56KB, albeit a bit to=
o close<br>
&gt; &gt; to the 64KB but works. This is simple workaround until a proper f=
ix<br>
&gt; &gt; landed upstream.<br>
&gt; &gt;<br>
&gt; &gt; Signed-off-by: Michael Chang &lt;<a href=3D"mailto:mchang@suse.co=
m" target=3D"_blank" rel=3D"noreferrer">mchang@suse.com</a>&gt;<br>
&gt; &gt; ---<br>
&gt; &gt;=C2=A0 grub-core/fs/btrfs.c | 18 ++++++++++++++++++<br>
&gt; &gt;=C2=A0 1 file changed, 18 insertions(+)<br>
&gt; &gt;<br>
&gt; &gt; diff --git a/grub-core/fs/btrfs.c b/grub-core/fs/btrfs.c<br>
&gt; &gt; index 48bd3d04a..8f98892d3 100644<br>
&gt; &gt; --- a/grub-core/fs/btrfs.c<br>
&gt; &gt; +++ b/grub-core/fs/btrfs.c<br>
&gt; &gt; @@ -17,6 +17,7 @@<br>
&gt; &gt;=C2=A0 =C2=A0*=C2=A0 along with GRUB.=C2=A0 If not, see &lt;<a hre=
f=3D"http://www.gnu.org/licenses/" rel=3D"noreferrer noreferrer" target=3D"=
_blank">http://www.gnu.org/licenses/</a>&gt;.<br>
&gt; &gt;=C2=A0 =C2=A0*/<br>
&gt; &gt;<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 /*<br>
&gt; &gt;=C2=A0 =C2=A0* Tell zstd to expose functions that aren&#39;t part =
of the stable API, which<br>
&gt; &gt;=C2=A0 =C2=A0* aren&#39;t safe to use when linking against a dynam=
ic library. We vendor<br>
&gt; &gt; in a<br>
&gt; &gt; @@ -24,6 +25,7 @@<br>
&gt; &gt;=C2=A0 =C2=A0* functions to provide our own allocator, which uses =
grub_malloc(), to<br>
&gt; &gt; zstd.<br>
&gt; &gt;=C2=A0 =C2=A0*/<br>
&gt; &gt;=C2=A0 #define ZSTD_STATIC_LINKING_ONLY<br>
&gt; &gt; +#endif<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/err.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/file.h&gt;<br>
&gt; &gt; @@ -35,7 +37,9 @@<br>
&gt; &gt;=C2=A0 #include &lt;grub/lib/crc.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/deflate.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;minilzo.h&gt;<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 #include &lt;zstd.h&gt;<br>
&gt; &gt; +#endif<br>
&gt; &gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/btrfs.h&gt;<br>
&gt; &gt;=C2=A0 #include &lt;grub/crypto.h&gt;<br>
&gt; &gt; @@ -56,8 +60,10 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt; &gt;=C2=A0 #define GRUB_BTRFS_LZO_BLOCK_MAX_CSIZE (GRUB_BTRFS_LZO_BLOC=
K_SIZE + \<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (GRUB_BT=
RFS_LZO_BLOCK_SIZE / 16) + 64<br>
&gt; &gt; + 3)<br>
&gt; &gt;<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 #define ZSTD_BTRFS_MAX_WINDOWLOG 17<br>
&gt; &gt;=C2=A0 #define ZSTD_BTRFS_MAX_INPUT=C2=A0 =C2=A0 =C2=A0(1 &lt;&lt;=
 ZSTD_BTRFS_MAX_WINDOWLOG)<br>
&gt; &gt; +#endif<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 typedef grub_uint8_t grub_btrfs_checksum_t[0x20];<br>
&gt; &gt;=C2=A0 typedef grub_uint16_t grub_btrfs_uuid_t[8];<br>
&gt; &gt; @@ -229,7 +235,9 @@ struct grub_btrfs_extent_data<br>
&gt; &gt;=C2=A0 #define GRUB_BTRFS_COMPRESSION_NONE 0<br>
&gt; &gt;=C2=A0 #define GRUB_BTRFS_COMPRESSION_ZLIB 1<br>
&gt; &gt;=C2=A0 #define GRUB_BTRFS_COMPRESSION_LZO=C2=A0 2<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 #define GRUB_BTRFS_COMPRESSION_ZSTD 3<br>
&gt; &gt; +#endif<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 #define GRUB_BTRFS_OBJECT_ID_CHUNK 0x100<br>
&gt; &gt;<br>
&gt; &gt; @@ -1229,6 +1237,7 @@ grub_btrfs_read_inode (struct grub_btrfs_da=
ta *data,<br>
&gt; &gt;=C2=A0 =C2=A0 return grub_btrfs_read_logical (data, elemaddr, inod=
e, sizeof (*inode),<br>
&gt; &gt; 0);<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt;<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 static void *grub_zstd_malloc (void *state __attribute__((u=
nused)),<br>
&gt; &gt; size_t size)<br>
&gt; &gt;=C2=A0 {<br>
&gt; &gt;=C2=A0 =C2=A0 return grub_malloc (size);<br>
&gt; &gt; @@ -1318,6 +1327,7 @@ err:<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 return ret;<br>
&gt; &gt;=C2=A0 }<br>
&gt; &gt; +#endif<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 static grub_ssize_t<br>
&gt; &gt;=C2=A0 grub_btrfs_lzo_decompress(char *ibuf, grub_size_t isize, gr=
ub_off_t off,<br>
&gt; &gt; @@ -1494,8 +1504,12 @@ grub_btrfs_extent_read (struct grub_btrfs_=
data<br>
&gt; &gt; *data,<br>
&gt; &gt;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (data-&gt;extent-&gt;compression !=
=3D GRUB_BTRFS_COMPRESSION_NONE<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; data-&gt;exten=
t-&gt;compression !=3D GRUB_BTRFS_COMPRESSION_ZLIB<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; data-&gt;exten=
t-&gt;compression !=3D GRUB_BTRFS_COMPRESSION_LZO<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; data-&gt;exten=
t-&gt;compression !=3D GRUB_BTRFS_COMPRESSION_ZSTD)<br>
&gt; &gt; +#else<br>
&gt; &gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; data-&gt;extent-&gt=
;compression !=3D GRUB_BTRFS_COMPRESSION_LZO)<br>
&gt; &gt; +#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_error (GRUB_ERR_NOT_=
IMPLEMENTED_YET,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0&quot;compression type 0x%x not supported&quot;,<br>
&gt; &gt; @@ -1535,6 +1549,7 @@ grub_btrfs_extent_read (struct grub_btrfs_d=
ata *data,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0!=3D (grub_ssize_t) csize)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0retu=
rn -1;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (data-&gt;extent-=
&gt;compression =3D=3D<br>
&gt; &gt; GRUB_BTRFS_COMPRESSION_ZSTD)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_bt=
rfs_zstd_decompress (data-&gt;extent-&gt;inl,<br>
&gt; &gt; data-&gt;extsize -<br>
&gt; &gt; @@ -1544,6 +1559,7 @@ grub_btrfs_extent_read (struct grub_btrfs_d=
ata *data,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0!=3D (grub_ssize_t) csize)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0retu=
rn -1;<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; &gt; +#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy (buf, =
data-&gt;extent-&gt;inl + extoff, csize);<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; &gt; @@ -1581,10 +1597,12 @@ grub_btrfs_extent_read (struct grub_btrfs=
_data<br>
&gt; &gt; *data,<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =
=3D grub_btrfs_lzo_decompress (tmp, zsize, extoff<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ grub_le=
_to_cpu64<br>
&gt; &gt; (data-&gt;extent-&gt;offset),<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0buf, csiz=
e);<br>
&gt; &gt; +#ifndef GRUB_MACHINE_PCBIOS<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (da=
ta-&gt;extent-&gt;compression =3D=3D<br>
&gt; &gt; GRUB_BTRFS_COMPRESSION_ZSTD)<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =
=3D grub_btrfs_zstd_decompress (tmp, zsize, extoff<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ grub_le=
_to_cpu64<br>
&gt; &gt; (data-&gt;extent-&gt;offset),<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0buf, csiz=
e);<br>
&gt; &gt; +#endif<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br>
&gt; &gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ret =
=3D -1;<br>
&gt; &gt;<br>
&gt; &gt; --<br>
&gt; &gt; 2.16.4<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"no=
referrer">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/=
listinfo/grub-devel</a><br>
&gt; &gt;<br>
<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"norefer=
rer">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listi=
nfo/grub-devel</a><br>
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

--00000000000061e6830596baa9f5--

