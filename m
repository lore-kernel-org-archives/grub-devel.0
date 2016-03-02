Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aauYy-0007sc-6Y
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 19:22:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56703)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aauYt-0007mA-2m
	for grub-devel@gnu.org; Tue, 01 Mar 2016 19:22:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aauYq-0005hB-Nv
	for grub-devel@gnu.org; Tue, 01 Mar 2016 19:22:43 -0500
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:36503)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aauYq-0005gb-Aa
	for grub-devel@gnu.org; Tue, 01 Mar 2016 19:22:40 -0500
Received: by mail-wm0-x22b.google.com with SMTP id n186so62136843wmn.1
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 16:22:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=t/E7AGx0nS5Q1YlhofYnDDjARPnNK63HH49+8Iria8I=;
	b=VJnlnV8pydOUKqW57ZF8eFUnhi8Jzse8tdH0x8XSWWc1BVaHHz+BppDQp2ud3YTV0i
	I00uTtX4v9AaaO3L709oV4FJV2QqEE/a3nDqeUIhIrxUKum7LbiEi13MAw9sbRVQxLXs
	8ExJ0+o7M3GWfU4SII+qprKXlGuKqH1GE+kBIayGy148RT++96OQJa1HYC4fYgqYA+ho
	uEph7iNvIg4FCSenmqASEECCB0F2WqdIe6F6TPr2ikDYhoVeHHGuc9O3sq97CAYIXXmG
	3pOh9COWIN8yfZu9mZ9hcUSclO4DUm97WZoIqKOJGTfcw54akTz/zMTVpgjbtxU2GetN
	9GOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=t/E7AGx0nS5Q1YlhofYnDDjARPnNK63HH49+8Iria8I=;
	b=UpLaAnJeGo5hwx7X89eUJ+wArMQ+Pu5ut1IjcaTzmtsNdvsm1OaVbgJSsPZppnk4zh
	hnkxa/KhHU3VP5ulWfGoYGD95EUSGuDceY6IuStsonNFrTNZQQr0/mOMem5RknpvM55g
	KJW8SS7ORLQiU+ZDs/zQh5TEklhL7PtM9yHGPDkAhlcoLqpC6OmtkAueB3LBPQCWea2X
	4Ytlr9W/zAhat8SLFO9USSof9fSMqZt0n6yKJNdhnYjJS2BloL3xxWoZa+nMxLsENgKs
	JVsfwpIAoPUmSCt6DLZjdY4+r9ceVx8qN7o0GoqoG3jNJo9mqflRx1uH1u2Q/WhVVcLz
	0Jmg==
X-Gm-Message-State: AD7BkJKTToyWHGXB57sm6v4QmFVNN5XUGCJqdkvCA07XommGPZTmz1qQrnoD/JoBLz6jm1aNA3RuH0j+yQ0MKg==
X-Received: by 10.28.46.82 with SMTP id u79mr1653544wmu.67.1456878159340; Tue,
	01 Mar 2016 16:22:39 -0800 (PST)
MIME-Version: 1.0
References: <1456877652-19389-1-git-send-email-leif.lindholm@linaro.org>
	<1456877652-19389-4-git-send-email-leif.lindholm@linaro.org>
In-Reply-To: <1456877652-19389-4-git-send-email-leif.lindholm@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 02 Mar 2016 00:22:29 +0000
Message-ID: <CAEaD8JN3CU8cmQhVMOpPiGhr9caeoGAJ6PRzAf20yt-r5f_N=Q@mail.gmail.com>
Subject: Re: [PATCH v2 3/3] disk: read into cache directly
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114240602b2a61052d05e111
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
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
X-List-Received-Date: Wed, 02 Mar 2016 00:22:45 -0000

--001a114240602b2a61052d05e111
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Is there any way this patch reclaims unused memory in case of partial cache
eviction? If not it could potentially water lots of memory. One thing you
need to consider is that initrd for Solaris can easily be 60% of total RAM
(300 MiB on 512MiB machine) What if requested read is bigger than risk
cache size?

Le mer. 2 mars 2016 01:15, Leif Lindholm <leif.lindholm@linaro.org> a
=C3=A9crit :

> From: Andrei Borzenkov <arvidjaar@gmail.com>
>
> <patch description>
> ---
>  grub-core/kern/disk.c | 96
> +++++++++++++++++++++++++++++++--------------------
>  grub-core/lib/disk.c  |  6 ++--
>  include/grub/disk.h   | 11 +++++-
>  3 files changed, 71 insertions(+), 42 deletions(-)
>
> diff --git a/grub-core/kern/disk.c b/grub-core/kern/disk.c
> index 60a920b..0acf660 100644
> --- a/grub-core/kern/disk.c
> +++ b/grub-core/kern/disk.c
> @@ -56,6 +56,20 @@ grub_err_t (*grub_disk_write_weak) (grub_disk_t disk,
>  #include "disk_common.c"
>
>  void
> +grub_disk_cache_free (struct grub_cache_buffer *buf)
> +{
> +  if (!buf->count)
> +    /* FIXME This means corruption; what can we do? */
> +    return;
> +
> +  if (!--buf->count)
> +    {
> +      grub_free (buf->data);
> +      grub_free (buf);
> +    }
> +}
> +
> +void
>  grub_disk_cache_invalidate_all (void)
>  {
>    unsigned i;
> @@ -64,10 +78,10 @@ grub_disk_cache_invalidate_all (void)
>      {
>        struct grub_disk_cache *cache =3D grub_disk_cache_table + i;
>
> -      if (cache->data && ! cache->lock)
> +      if (cache->buffer && ! cache->lock)
>         {
> -         grub_free (cache->data);
> -         cache->data =3D 0;
> +         grub_disk_cache_free (cache->buffer);
> +         cache->buffer =3D 0;
>         }
>      }
>  }
> @@ -82,14 +96,14 @@ grub_disk_cache_fetch (unsigned long dev_id, unsigned
> long disk_id,
>    cache_index =3D grub_disk_cache_get_index (dev_id, disk_id, sector);
>    cache =3D grub_disk_cache_table + cache_index;
>
> -  if (cache->dev_id =3D=3D dev_id && cache->disk_id =3D=3D disk_id
> +  if (cache->buffer && cache->dev_id =3D=3D dev_id && cache->disk_id =3D=
=3D
> disk_id
>        && cache->sector =3D=3D sector)
>      {
>        cache->lock =3D 1;
>  #if DISK_CACHE_STATS
>        grub_disk_cache_hits++;
>  #endif
> -      return cache->data;
> +      return cache->buffer->data + cache->offset;
>      }
>
>  #if DISK_CACHE_STATS
> @@ -116,28 +130,36 @@ grub_disk_cache_unlock (unsigned long dev_id,
> unsigned long disk_id,
>
>  static grub_err_t
>  grub_disk_cache_store (unsigned long dev_id, unsigned long disk_id,
> -                      grub_disk_addr_t sector, const char *data)
> +                      grub_disk_addr_t sector, grub_disk_addr_t n, char
> *data)
>  {
> -  unsigned cache_index;
> -  struct grub_disk_cache *cache;
> +  struct grub_cache_buffer *buf;
> +  grub_addr_t offset;
>
> -  cache_index =3D grub_disk_cache_get_index (dev_id, disk_id, sector);
> -  cache =3D grub_disk_cache_table + cache_index;
> +  buf =3D grub_malloc (sizeof (*buf));
> +  if (! buf)
> +    return grub_errno;
> +  buf->data =3D data;
> +  buf->count =3D 0;
>
> -  cache->lock =3D 1;
> -  grub_free (cache->data);
> -  cache->data =3D 0;
> -  cache->lock =3D 0;
> +  for (offset =3D 0 ; n > 0; sector +=3D GRUB_DISK_CACHE_SIZE, offset +=
=3D
> (GRUB_DISK_CACHE_SIZE * GRUB_DISK_SECTOR_SIZE), n--)
> +    {
> +      unsigned cache_index;
> +      struct grub_disk_cache *cache;
>
> -  cache->data =3D grub_malloc (GRUB_DISK_SECTOR_SIZE <<
> GRUB_DISK_CACHE_BITS);
> -  if (! cache->data)
> -    return grub_errno;
> +      cache_index =3D grub_disk_cache_get_index (dev_id, disk_id, sector=
);
> +      cache =3D grub_disk_cache_table + cache_index;
>
> -  grub_memcpy (cache->data, data,
> -              GRUB_DISK_SECTOR_SIZE << GRUB_DISK_CACHE_BITS);
> -  cache->dev_id =3D dev_id;
> -  cache->disk_id =3D disk_id;
> -  cache->sector =3D sector;
> +      cache->lock =3D 1;
> +      if (cache->buffer)
> +       grub_disk_cache_free (cache->buffer);
> +      cache->buffer =3D buf;
> +      cache->offset =3D offset;
> +      buf->count++;
> +      cache->lock =3D 0;
> +      cache->dev_id =3D dev_id;
> +      cache->disk_id =3D disk_id;
> +      cache->sector =3D sector;
> +    }
>
>    return GRUB_ERR_NONE;
>  }
> @@ -357,13 +379,11 @@ grub_disk_read_small_real (grub_disk_t disk,
> grub_disk_addr_t sector,
>           /* Copy it and store it in the disk cache.  */
>           grub_memcpy (buf, tmp_buf + offset, size);
>           grub_disk_cache_store (disk->dev->id, disk->id,
> -                                sector, tmp_buf);
> -         grub_free (tmp_buf);
> +                                sector, 1, tmp_buf);
>           return GRUB_ERR_NONE;
>         }
>      }
>
> -  grub_free (tmp_buf);
>    grub_errno =3D GRUB_ERR_NONE;
>
>    {
> @@ -380,10 +400,6 @@ grub_disk_read_small_real (grub_disk_t disk,
> grub_disk_addr_t sector,
>      num =3D ((size + offset + (1ULL << (disk->log_sector_size))
>             - 1) >> (disk->log_sector_size));
>
> -    tmp_buf =3D disk->malloc (disk, num << disk->log_sector_size);
> -    if (!tmp_buf)
> -      return grub_errno;
> -
>      if ((disk->dev->read) (disk, transform_sector (disk, aligned_sector)=
,
>                            num, tmp_buf))
>        {
> @@ -488,22 +504,26 @@ grub_disk_read (grub_disk_t disk, grub_disk_addr_t
> sector,
>
>        if (agglomerate)
>         {
> -         grub_disk_addr_t i;
> +         void *cache =3D disk->malloc (disk, agglomerate <<
> (GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS));
> +
> +         if (!cache)
> +           return grub_errno;
>
>           err =3D (disk->dev->read) (disk, transform_sector (disk, sector=
),
>                                    agglomerate << (GRUB_DISK_CACHE_BITS
>                                                    + GRUB_DISK_SECTOR_BIT=
S
>                                                    -
> disk->log_sector_size),
> -                                  buf);
> +                                  cache);
>           if (err)
> -           return err;
> +           {
> +             grub_free (cache);
> +             return err;
> +           }
>
> -         for (i =3D 0; i < agglomerate; i ++)
> -           grub_disk_cache_store (disk->dev->id, disk->id,
> -                                  sector + (i << GRUB_DISK_CACHE_BITS),
> -                                  (char *) buf
> -                                  + (i << (GRUB_DISK_CACHE_BITS
> -                                           + GRUB_DISK_SECTOR_BITS)));
> +         grub_memcpy (buf, cache,
> +                      agglomerate << (GRUB_DISK_CACHE_BITS +
> GRUB_DISK_SECTOR_BITS));
> +         grub_disk_cache_store (disk->dev->id, disk->id,
> +                                sector, agglomerate, cache);
>
>
>           if (disk->read_hook)
> diff --git a/grub-core/lib/disk.c b/grub-core/lib/disk.c
> index 0f18688..07fb117 100644
> --- a/grub-core/lib/disk.c
> +++ b/grub-core/lib/disk.c
> @@ -42,11 +42,11 @@ grub_disk_cache_invalidate (unsigned long dev_id,
> unsigned long disk_id,
>    cache =3D grub_disk_cache_table + cache_index;
>
>    if (cache->dev_id =3D=3D dev_id && cache->disk_id =3D=3D disk_id
> -      && cache->sector =3D=3D sector && cache->data)
> +      && cache->sector =3D=3D sector && cache->buffer)
>      {
>        cache->lock =3D 1;
> -      grub_free (cache->data);
> -      cache->data =3D 0;
> +      grub_disk_cache_free (cache->buffer);
> +      cache->buffer =3D 0;
>        cache->lock =3D 0;
>      }
>  }
> diff --git a/include/grub/disk.h b/include/grub/disk.h
> index 0fdd779..bbb7830 100644
> --- a/include/grub/disk.h
> +++ b/include/grub/disk.h
> @@ -238,16 +238,25 @@ grub_stop_disk_firmware (void)
>      }
>  }
>
> +struct grub_cache_buffer
> +  {
> +    char *data;
> +    unsigned count;
> +  };
> +
>  /* Disk cache.  */
>  struct grub_disk_cache
>  {
>    enum grub_disk_dev_id dev_id;
>    unsigned long disk_id;
>    grub_disk_addr_t sector;
> -  char *data;
> +  struct grub_cache_buffer *buffer;
> +  grub_addr_t offset;
>    int lock;
>  };
>
> +void EXPORT_FUNC(grub_disk_cache_free) (struct grub_cache_buffer *buf);
> +
>  extern struct grub_disk_cache
> EXPORT_VAR(grub_disk_cache_table)[GRUB_DISK_CACHE_NUM];
>
>  #if defined (GRUB_UTIL)
> --
> 2.1.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114240602b2a61052d05e111
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Is there any way this patch reclaims unused memory in case of partial cache=
 eviction? If not it could potentially water lots of memory. One thing you =
need to consider is that initrd for Solaris can easily be 60% of total RAM =
(300 MiB on 512MiB machine) What if requested read is bigger than risk cach=
e size?<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le mer. 2 mars 2=
016 01:15, Leif Lindholm &lt;<a href=3D"mailto:leif.lindholm@linaro.org">le=
if.lindholm@linaro.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pa=
dding-left:1ex">From: Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmai=
l.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;<br>
<br>
&lt;patch description&gt;<br>
---<br>
=C2=A0grub-core/kern/disk.c | 96 +++++++++++++++++++++++++++++++-----------=
---------<br>
=C2=A0grub-core/lib/disk.c=C2=A0 |=C2=A0 6 ++--<br>
=C2=A0include/grub/disk.h=C2=A0 =C2=A0| 11 +++++-<br>
=C2=A03 files changed, 71 insertions(+), 42 deletions(-)<br>
<br>
diff --git a/grub-core/kern/disk.c b/grub-core/kern/disk.c<br>
index 60a920b..0acf660 100644<br>
--- a/grub-core/kern/disk.c<br>
+++ b/grub-core/kern/disk.c<br>
@@ -56,6 +56,20 @@ grub_err_t (*grub_disk_write_weak) (grub_disk_t disk,<br=
>
=C2=A0#include &quot;disk_common.c&quot;<br>
<br>
=C2=A0void<br>
+grub_disk_cache_free (struct grub_cache_buffer *buf)<br>
+{<br>
+=C2=A0 if (!buf-&gt;count)<br>
+=C2=A0 =C2=A0 /* FIXME This means corruption; what can we do? */<br>
+=C2=A0 =C2=A0 return;<br>
+<br>
+=C2=A0 if (!--buf-&gt;count)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (buf-&gt;data);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_free (buf);<br>
+=C2=A0 =C2=A0 }<br>
+}<br>
+<br>
+void<br>
=C2=A0grub_disk_cache_invalidate_all (void)<br>
=C2=A0{<br>
=C2=A0 =C2=A0unsigned i;<br>
@@ -64,10 +78,10 @@ grub_disk_cache_invalidate_all (void)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_disk_cache *cache =3D grub_disk_cach=
e_table + i;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 if (cache-&gt;data &amp;&amp; ! cache-&gt;lock)<br>
+=C2=A0 =C2=A0 =C2=A0 if (cache-&gt;buffer &amp;&amp; ! cache-&gt;lock)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (cache-&gt;data);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cache-&gt;data =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_cache_free (cache-&gt;buffer);=
<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cache-&gt;buffer =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
@@ -82,14 +96,14 @@ grub_disk_cache_fetch (unsigned long dev_id, unsigned l=
ong disk_id,<br>
=C2=A0 =C2=A0cache_index =3D grub_disk_cache_get_index (dev_id, disk_id, se=
ctor);<br>
=C2=A0 =C2=A0cache =3D grub_disk_cache_table + cache_index;<br>
<br>
-=C2=A0 if (cache-&gt;dev_id =3D=3D dev_id &amp;&amp; cache-&gt;disk_id =3D=
=3D disk_id<br>
+=C2=A0 if (cache-&gt;buffer &amp;&amp; cache-&gt;dev_id =3D=3D dev_id &amp=
;&amp; cache-&gt;disk_id =3D=3D disk_id<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0&amp;&amp; cache-&gt;sector =3D=3D sector)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0cache-&gt;lock =3D 1;<br>
=C2=A0#if DISK_CACHE_STATS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_cache_hits++;<br>
=C2=A0#endif<br>
-=C2=A0 =C2=A0 =C2=A0 return cache-&gt;data;<br>
+=C2=A0 =C2=A0 =C2=A0 return cache-&gt;buffer-&gt;data + cache-&gt;offset;<=
br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0#if DISK_CACHE_STATS<br>
@@ -116,28 +130,36 @@ grub_disk_cache_unlock (unsigned long dev_id, unsigne=
d long disk_id,<br>
<br>
=C2=A0static grub_err_t<br>
=C2=A0grub_disk_cache_store (unsigned long dev_id, unsigned long disk_id,<b=
r>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_disk_addr_t sector, const char *data)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 grub_disk_addr_t sector, grub_disk_addr_t n, char *data)<br>
=C2=A0{<br>
-=C2=A0 unsigned cache_index;<br>
-=C2=A0 struct grub_disk_cache *cache;<br>
+=C2=A0 struct grub_cache_buffer *buf;<br>
+=C2=A0 grub_addr_t offset;<br>
<br>
-=C2=A0 cache_index =3D grub_disk_cache_get_index (dev_id, disk_id, sector)=
;<br>
-=C2=A0 cache =3D grub_disk_cache_table + cache_index;<br>
+=C2=A0 buf =3D grub_malloc (sizeof (*buf));<br>
+=C2=A0 if (! buf)<br>
+=C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 buf-&gt;data =3D data;<br>
+=C2=A0 buf-&gt;count =3D 0;<br>
<br>
-=C2=A0 cache-&gt;lock =3D 1;<br>
-=C2=A0 grub_free (cache-&gt;data);<br>
-=C2=A0 cache-&gt;data =3D 0;<br>
-=C2=A0 cache-&gt;lock =3D 0;<br>
+=C2=A0 for (offset =3D 0 ; n &gt; 0; sector +=3D GRUB_DISK_CACHE_SIZE, off=
set +=3D (GRUB_DISK_CACHE_SIZE * GRUB_DISK_SECTOR_SIZE), n--)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 unsigned cache_index;<br>
+=C2=A0 =C2=A0 =C2=A0 struct grub_disk_cache *cache;<br>
<br>
-=C2=A0 cache-&gt;data =3D grub_malloc (GRUB_DISK_SECTOR_SIZE &lt;&lt; GRUB=
_DISK_CACHE_BITS);<br>
-=C2=A0 if (! cache-&gt;data)<br>
-=C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 cache_index =3D grub_disk_cache_get_index (dev_id, di=
sk_id, sector);<br>
+=C2=A0 =C2=A0 =C2=A0 cache =3D grub_disk_cache_table + cache_index;<br>
<br>
-=C2=A0 grub_memcpy (cache-&gt;data, data,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 GRUB_DISK_SECTOR_SIZE &lt=
;&lt; GRUB_DISK_CACHE_BITS);<br>
-=C2=A0 cache-&gt;dev_id =3D dev_id;<br>
-=C2=A0 cache-&gt;disk_id =3D disk_id;<br>
-=C2=A0 cache-&gt;sector =3D sector;<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;lock =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 if (cache-&gt;buffer)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_cache_free (cache-&gt;buffer);<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;buffer =3D buf;<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;offset =3D offset;<br>
+=C2=A0 =C2=A0 =C2=A0 buf-&gt;count++;<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;lock =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;dev_id =3D dev_id;<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;disk_id =3D disk_id;<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;sector =3D sector;<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0}<br>
@@ -357,13 +379,11 @@ grub_disk_read_small_real (grub_disk_t disk, grub_dis=
k_addr_t sector,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Copy it and store it in the disk cach=
e.=C2=A0 */<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy (buf, tmp_buf + offset, size=
);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_disk_cache_store (disk-&gt;dev-&gt;=
id, disk-&gt;id,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sector, tmp_buf);<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (tmp_buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sector, 1, tmp_buf);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 grub_free (tmp_buf);<br>
=C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
<br>
=C2=A0 =C2=A0{<br>
@@ -380,10 +400,6 @@ grub_disk_read_small_real (grub_disk_t disk, grub_disk=
_addr_t sector,<br>
=C2=A0 =C2=A0 =C2=A0num =3D ((size + offset + (1ULL &lt;&lt; (disk-&gt;log_=
sector_size))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 - 1) &gt;&gt; (disk-&gt;log_secto=
r_size));<br>
<br>
-=C2=A0 =C2=A0 tmp_buf =3D disk-&gt;malloc (disk, num &lt;&lt; disk-&gt;log=
_sector_size);<br>
-=C2=A0 =C2=A0 if (!tmp_buf)<br>
-=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
-<br>
=C2=A0 =C2=A0 =C2=A0if ((disk-&gt;dev-&gt;read) (disk, transform_sector (di=
sk, aligned_sector),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0num, tmp_buf))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
@@ -488,22 +504,26 @@ grub_disk_read (grub_disk_t disk, grub_disk_addr_t se=
ctor,<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0if (agglomerate)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_addr_t i;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0void *cache =3D disk-&gt;malloc (disk, a=
gglomerate &lt;&lt; (GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS));<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!cache)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 err =3D (disk-&gt;dev-&gt;read) (disk, t=
ransform_sector (disk, sector),<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0agglomerate &lt;&lt; (G=
RUB_DISK_CACHE_BITS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0+ GRUB_DISK_SECTOR_BITS<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0- disk-&gt;log_sector_size),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cache);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_free (cache);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return err;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0for (i =3D 0; i &lt; agglomerate; i ++)<=
br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_cache_store (disk-&gt;d=
ev-&gt;id, disk-&gt;id,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sector + (i &lt;&lt; GRUB_DIS=
K_CACHE_BITS),<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 (char *) buf<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 + (i &lt;&lt; (GRUB_DISK_CACH=
E_BITS<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0+ GRUB_DISK_SECTOR_BITS)));<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_memcpy (buf, cache,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 agglomerate &lt;&lt; (GRUB_DISK_CACHE_BITS + GRUB_DISK_SECTOR_BITS));<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_cache_store (disk-&gt;dev-&gt;=
id, disk-&gt;id,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 sector, agglomerate, cache);<br>
<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (disk-&gt;read_hook)<br>
diff --git a/grub-core/lib/disk.c b/grub-core/lib/disk.c<br>
index 0f18688..07fb117 100644<br>
--- a/grub-core/lib/disk.c<br>
+++ b/grub-core/lib/disk.c<br>
@@ -42,11 +42,11 @@ grub_disk_cache_invalidate (unsigned long dev_id, unsig=
ned long disk_id,<br>
=C2=A0 =C2=A0cache =3D grub_disk_cache_table + cache_index;<br>
<br>
=C2=A0 =C2=A0if (cache-&gt;dev_id =3D=3D dev_id &amp;&amp; cache-&gt;disk_i=
d =3D=3D disk_id<br>
-=C2=A0 =C2=A0 =C2=A0 &amp;&amp; cache-&gt;sector =3D=3D sector &amp;&amp; =
cache-&gt;data)<br>
+=C2=A0 =C2=A0 =C2=A0 &amp;&amp; cache-&gt;sector =3D=3D sector &amp;&amp; =
cache-&gt;buffer)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0cache-&gt;lock =3D 1;<br>
-=C2=A0 =C2=A0 =C2=A0 grub_free (cache-&gt;data);<br>
-=C2=A0 =C2=A0 =C2=A0 cache-&gt;data =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 grub_disk_cache_free (cache-&gt;buffer);<br>
+=C2=A0 =C2=A0 =C2=A0 cache-&gt;buffer =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0cache-&gt;lock =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
diff --git a/include/grub/disk.h b/include/grub/disk.h<br>
index 0fdd779..bbb7830 100644<br>
--- a/include/grub/disk.h<br>
+++ b/include/grub/disk.h<br>
@@ -238,16 +238,25 @@ grub_stop_disk_firmware (void)<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0}<br>
<br>
+struct grub_cache_buffer<br>
+=C2=A0 {<br>
+=C2=A0 =C2=A0 char *data;<br>
+=C2=A0 =C2=A0 unsigned count;<br>
+=C2=A0 };<br>
+<br>
=C2=A0/* Disk cache.=C2=A0 */<br>
=C2=A0struct grub_disk_cache<br>
=C2=A0{<br>
=C2=A0 =C2=A0enum grub_disk_dev_id dev_id;<br>
=C2=A0 =C2=A0unsigned long disk_id;<br>
=C2=A0 =C2=A0grub_disk_addr_t sector;<br>
-=C2=A0 char *data;<br>
+=C2=A0 struct grub_cache_buffer *buffer;<br>
+=C2=A0 grub_addr_t offset;<br>
=C2=A0 =C2=A0int lock;<br>
=C2=A0};<br>
<br>
+void EXPORT_FUNC(grub_disk_cache_free) (struct grub_cache_buffer *buf);<br=
>
+<br>
=C2=A0extern struct grub_disk_cache EXPORT_VAR(grub_disk_cache_table)[GRUB_=
DISK_CACHE_NUM];<br>
<br>
=C2=A0#if defined (GRUB_UTIL)<br>
--<br>
2.1.4<br>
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

--001a114240602b2a61052d05e111--

