Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YjrHs-00027T-4S
	for mharc-grub-devel@gnu.org; Sun, 19 Apr 2015 11:37:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52228)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YjrHm-0001y7-Od
	for grub-devel@gnu.org; Sun, 19 Apr 2015 11:37:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YjrHj-0005JJ-Gh
	for grub-devel@gnu.org; Sun, 19 Apr 2015 11:37:30 -0400
Received: from mail-lb0-x234.google.com ([2a00:1450:4010:c04::234]:33746)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YjrHi-0005JF-Rf
	for grub-devel@gnu.org; Sun, 19 Apr 2015 11:37:27 -0400
Received: by lbbzk7 with SMTP id zk7so114053193lbb.0
	for <grub-devel@gnu.org>; Sun, 19 Apr 2015 08:37:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:cc:subject:message-id:in-reply-to:references
	:mime-version:content-type;
	bh=V9Rlc6CdcvBeNLSCYVZSTOo7bNqk6cF+KktOPQcv21E=;
	b=xavIEdPjAutXWIi50kfM0hC3ujnTpjLBFx34wA6un796a7pXXIMZ29dDlHiC0pqMzU
	kf/HyOsNMOWVF5YTovPP1833zAGEsvuxBgyNLvP41gEumS+XA89dcQuBGBevSDNNmIFw
	M6LzPlUs0bNrPlASG/WtsI8LRg6Q12cMq9QCsc8RdNEbQgHgPKlPTuGqiQFg8YN3+2sr
	vYgQ8eQZTvzGB70qKcaGyYTLUWRvWfeeFlJ5CxDpcBglVaEWz1yhaofKNB1+qyZ486XI
	IWLYXsptSo59b2LlnqbQstXXQf62uUPHbPNSy0F0KwjUuSPPk8J/NfO7utWGQ2qXMLv1
	cs2A==
X-Received: by 10.152.203.201 with SMTP id ks9mr11803979lac.49.1429457846055; 
	Sun, 19 Apr 2015 08:37:26 -0700 (PDT)
Received: from opensuse.site (ppp91-76-14-38.pppoe.mtu-net.ru. [91.76.14.38])
	by mx.google.com with ESMTPSA id
	m8sm3735036lbs.17.2015.04.19.08.37.24
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 19 Apr 2015 08:37:24 -0700 (PDT)
Date: Sun, 19 Apr 2015 18:37:23 +0300
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Toomas Soome <tsoome@me.com>
Subject: Re: [PATCH 4/5] zfs com.delphix:embedded_data feature support
Message-ID: <20150419183723.0c0c4b3b@opensuse.site>
In-Reply-To: <D7817E9C-6B51-46E5-892A-8CF42E29F81D@me.com>
References: <D7817E9C-6B51-46E5-892A-8CF42E29F81D@me.com>
X-Mailer: Claws Mail 3.11.0 (GTK+ 2.24.27; x86_64-suse-linux-gnu)
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="MP_/6I0tQCp1zsE5L1dHr30RVGO"
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::234
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 19 Apr 2015 15:37:32 -0000

--MP_/6I0tQCp1zsE5L1dHr30RVGO
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

=D0=92 Thu, 16 Apr 2015 08:23:22 +0300
Toomas Soome <tsoome@me.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:

>=20
> ---
>  grub-core/fs/zfs/zfs.c |   84 ++++++++++++++++++++++++++++++++++++++++--=
------
>  include/grub/zfs/spa.h |   27 +++++++++++++---
>  2 files changed, 93 insertions(+), 18 deletions(-)
>=20
> diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
> index a731c3d..da44131 100644
> --- a/grub-core/fs/zfs/zfs.c
> +++ b/grub-core/fs/zfs/zfs.c
> @@ -282,6 +282,7 @@ grub_crypto_cipher_handle_t (*grub_zfs_load_key) (con=
st struct grub_zfs_key *key
>  static const char *spa_feature_names[] =3D {
>    "org.illumos:lz4_compress",
>    "com.delphix:hole_birth",
> +  "com.delphix:embedded_data",
>    NULL
>  };
> =20
> @@ -1803,6 +1804,39 @@ zio_read_data (blkptr_t * bp, grub_zfs_endian_t en=
dian, void *buf,
>  }
> =20
>  /*
> + * buf must be at least BPE_GET_PSIZE(bp) bytes long (which will never be
> + * more than BPE_PAYLOAD_SIZE bytes).
> + */
> +static grub_err_t
> +decode_embedded_bp_compressed(const blkptr_t *bp, void *buf)
> +{
> +  grub_size_t psize, i;
> +  grub_uint8_t *buf8 =3D buf;
> +  grub_uint64_t w =3D 0;
> +  const grub_uint64_t *bp64 =3D (const grub_uint64_t *)bp;
> +
> +  psize =3D BPE_GET_PSIZE(bp);
> +

This needs check that it is not more than BPE_PAYLOAD_SIZE bytes.

> +  /*
> +   * Decode the words of the block pointer into the byte array.
> +   * Low bits of first word are the first byte (little endian).
> +   */
> +  for (i =3D 0; i < psize; i++)
> +    {
> +      if (i % sizeof (w) =3D=3D 0)
> +       {
> +         /* beginning of a word */
> +         w =3D *bp64;
> +         bp64++;
> +         if (!BPE_IS_PAYLOADWORD(bp, bp64))
> +         bp64++;
> +       }
> +      buf8[i] =3D BF64_GET(w, (i % sizeof (w)) * 8, 8);
> +    }
> +  return GRUB_ERR_NONE;
> +}
> +
> +/*
>   * Read in a block of data, verify its checksum, decompress if needed,
>   * and put the uncompressed data in buf.
>   */
> @@ -1820,12 +1854,26 @@ zio_read (blkptr_t *bp, grub_zfs_endian_t endian,=
 void **buf,
>    *buf =3D NULL;
> =20
>    checksum =3D (grub_zfs_to_cpu64((bp)->blk_prop, endian) >> 40) & 0xff;
> -  comp =3D (grub_zfs_to_cpu64((bp)->blk_prop, endian)>>32) & 0xff;
> +  comp =3D (grub_zfs_to_cpu64((bp)->blk_prop, endian)>>32) & 0x7f;
>    encrypted =3D ((grub_zfs_to_cpu64((bp)->blk_prop, endian) >> 60) & 3);
> -  lsize =3D (BP_IS_HOLE(bp) ? 0 :
> -	   (((grub_zfs_to_cpu64 ((bp)->blk_prop, endian) & 0xffff) + 1)
> -	    << SPA_MINBLOCKSHIFT));
> -  psize =3D get_psize (bp, endian);
> +  if (BP_IS_EMBEDDED(bp))
> +    {
> +      if (BPE_GET_ETYPE(bp) !=3D BP_EMBEDDED_TYPE_DATA)
> +	return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> +			   "unsupported embedded BP (type=3D%u)\n",
> +			   BPE_GET_ETYPE(bp));
> +      lsize =3D BPE_GET_LSIZE(bp);
> +      psize =3D BF64_GET_SB(grub_zfs_to_cpu64 ((bp)->blk_prop, endian), =
25, 7, 0, 1);
> +    }
> +  else
> +    {
> +      lsize =3D (BP_IS_HOLE(bp) ? 0 :
> +	       (((grub_zfs_to_cpu64 ((bp)->blk_prop, endian) & 0xffff) + 1)
> +	        << SPA_MINBLOCKSHIFT));
> +      psize =3D get_psize (bp, endian);
> +    }
> +  grub_dprintf("zfs", "zio_read: E %d: size %" PRIdGRUB_SSIZE "/%"
> +	       PRIdGRUB_SSIZE "\n", (int)BP_IS_EMBEDDED(bp), lsize, psize);
> =20
>    if (size)
>      *size =3D lsize;
> @@ -1849,23 +1897,31 @@ zio_read (blkptr_t *bp, grub_zfs_endian_t endian,=
 void **buf,
>      compbuf =3D *buf =3D grub_malloc (lsize);
> =20

I'll commit NULL check

>    grub_dprintf ("zfs", "endian =3D %d\n", endian);
> -  err =3D zio_read_data (bp, endian, compbuf, data);
> +  if (BP_IS_EMBEDDED(bp))
> +    err =3D decode_embedded_bp_compressed(bp, compbuf);
> +  else
> +    {
> +      err =3D zio_read_data (bp, endian, compbuf, data);
> +      grub_memset (compbuf, 0, ALIGN_UP (psize, 16) - psize);
> +    }

Something is fishy around this place (it is not about your patch but
existing code as well). It allocates combuf but never checks for error,
it allocates lsize but reads psize and never really verifies that
lsize is < than psize .

What do you say about attached patch? Is there any reason it should be
complicated by allocating different sizes?

It also sounds like grub_memset should really be

grub_memset (compbuf + psize, 0, ALIGN_UP (psize, 16) - psize);

but I'm not sure here.

>    if (err)
>      {
>        grub_free (compbuf);
>        *buf =3D NULL;
>        return err;
>      }
> -  grub_memset (compbuf, 0, ALIGN_UP (psize, 16) - psize);
> =20
> -  err =3D zio_checksum_verify (zc, checksum, endian,
> -			     compbuf, psize);
> -  if (err)
> +  if (!BP_IS_EMBEDDED(bp))
>      {
> -      grub_dprintf ("zfs", "incorrect checksum\n");
> -      grub_free (compbuf);
> -      *buf =3D NULL;
> -      return err;
> +      err =3D zio_checksum_verify (zc, checksum, endian,
> +			         compbuf, psize);
> +      if (err)
> +        {
> +          grub_dprintf ("zfs", "incorrect checksum\n");
> +          grub_free (compbuf);
> +          *buf =3D NULL;
> +          return err;
> +        }
>      }
> =20
>    if (encrypted)
> diff --git a/include/grub/zfs/spa.h b/include/grub/zfs/spa.h
> index df43b6b..5d89250 100644
> --- a/include/grub/zfs/spa.h
> +++ b/include/grub/zfs/spa.h
> @@ -126,7 +126,7 @@ typedef struct zio_cksum {
>   *	+-------+-------+-------+-------+-------+-------+-------+-------+
>   * 5	|G|			 offset3				|
>   *	+-------+-------+-------+-------+-------+-------+-------+-------+
> - * 6	|BDX|lvl| type	| cksum | comp	|     PSIZE	|     LSIZE	|
> + * 6	|BDX|lvl| type	| cksum |E| comp|    PSIZE	|     LSIZE	|
>   *	+-------+-------+-------+-------+-------+-------+-------+-------+
>   * 7	|			padding					|
>   *	+-------+-------+-------+-------+-------+-------+-------+-------+
> @@ -160,7 +160,8 @@ typedef struct zio_cksum {
>   * G		gang block indicator
>   * B		byteorder (endianness)
>   * D		dedup
> - * X		unused
> + * X		encryption
> + * E		blkptr_t contains embedded data
>   * lvl		level of indirection
>   * type		DMU object type
>   * phys birth	txg of block allocation; zero if same as logical birth txg
> @@ -203,8 +204,8 @@ typedef struct blkptr {
>  #define	BP_SET_LSIZE(bp, x)	\
>  	BF64_SET_SB((bp)->blk_prop, 0, 16, SPA_MINBLOCKSHIFT, 1, x)
> =20
> -#define	BP_GET_COMPRESS(bp)		BF64_GET((bp)->blk_prop, 32, 8)
> -#define	BP_SET_COMPRESS(bp, x)		BF64_SET((bp)->blk_prop, 32, 8, x)
> +#define	BP_GET_COMPRESS(bp)		BF64_GET((bp)->blk_prop, 32, 7)
> +#define	BP_SET_COMPRESS(bp, x)		BF64_SET((bp)->blk_prop, 32, 7, x)
> =20
>  #define	BP_GET_CHECKSUM(bp)		BF64_GET((bp)->blk_prop, 40, 8)
>  #define	BP_SET_CHECKSUM(bp, x)		BF64_SET((bp)->blk_prop, 40, 8, x)
> @@ -215,6 +216,8 @@ typedef struct blkptr {
>  #define	BP_GET_LEVEL(bp)		BF64_GET((bp)->blk_prop, 56, 5)
>  #define	BP_SET_LEVEL(bp, x)		BF64_SET((bp)->blk_prop, 56, 5, x)
> =20
> +#define	BP_IS_EMBEDDED(bp)		BF64_GET((bp)->blk_prop, 39, 1)
> +
>  #define	BP_GET_PROP_BIT_61(bp)		BF64_GET((bp)->blk_prop, 61, 1)
>  #define	BP_SET_PROP_BIT_61(bp, x)	BF64_SET((bp)->blk_prop, 61, 1, x)
> =20
> @@ -277,6 +280,22 @@ typedef struct blkptr {
>  	(zcp)->zc_word[3] =3D w3;			\
>  }
> =20
> +#define	BPE_GET_ETYPE(bp)	BP_GET_CHECKSUM(bp)
> +#define	BPE_GET_LSIZE(bp)	\
> +	BF64_GET_SB((bp)->blk_prop, 0, 25, 0, 1)
> +#define	BPE_GET_PSIZE(bp)	\
> +	BF64_GET_SB((bp)->blk_prop, 25, 7, 0, 1)
> +
> +typedef enum bp_embedded_type {
> +  BP_EMBEDDED_TYPE_DATA,
> +  NUM_BP_EMBEDDED_TYPES
> +} bp_embedded_type_t;
> +
> +#define	BPE_NUM_WORDS	14
> +#define	BPE_PAYLOAD_SIZE	(BPE_NUM_WORDS * sizeof(grub_uint64_t))
> +#define	BPE_IS_PAYLOADWORD(bp, wp)	\
> +	((wp) !=3D &(bp)->blk_prop && (wp) !=3D &(bp)->blk_birth)
> +
>  #define	BP_IDENTITY(bp)		(&(bp)->blk_dva[0])
>  #define	BP_IS_GANG(bp)		DVA_GET_GANG(BP_IDENTITY(bp))
>  #define	DVA_IS_EMPTY(dva)	((dva)->dva_word[0] =3D=3D 0ULL && \


--MP_/6I0tQCp1zsE5L1dHr30RVGO
Content-Type: text/x-patch
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename=zio_read_lsize_vs_psize.patch

From: Andrei Borzenkov <arvidjaar@gmail.com>
Subject: [PATCH] zfs: add NULL check and simplify code

---
 grub-core/fs/zfs/zfs.c | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/grub-core/fs/zfs/zfs.c b/grub-core/fs/zfs/zfs.c
index 0cbb84b..29e356d 100644
--- a/grub-core/fs/zfs/zfs.c
+++ b/grub-core/fs/zfs/zfs.c
@@ -1836,15 +1836,10 @@ zio_read (blkptr_t *bp, grub_zfs_endian_t endian, void **buf,
     return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
 		       "compression algorithm %s not supported\n", decomp_table[comp].name);
 
-  if (comp != ZIO_COMPRESS_OFF)
-    {
-      /* It's not really necessary to align to 16, just for safety.  */
-      compbuf = grub_malloc (ALIGN_UP (psize, 16));
-      if (! compbuf)
-	return grub_errno;
-    }
-  else
-    compbuf = *buf = grub_malloc (lsize);
+  /* It's not really necessary to align to 16, just for safety.  */
+  compbuf = grub_malloc (ALIGN_UP (psize, 16));
+  if (! compbuf)
+    return grub_errno;
 
   grub_dprintf ("zfs", "endian = %d\n", endian);
   err = zio_read_data (bp, endian, compbuf, data);
-- 
tg: (677dcaa..) u/zfs/zio_read_psize (depends on: master)

--MP_/6I0tQCp1zsE5L1dHr30RVGO--

