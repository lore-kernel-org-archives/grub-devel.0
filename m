Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aXtqH-0007oj-7T
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2016 12:00:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41415)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aXtqA-0007eH-Ds
	for grub-devel@gnu.org; Mon, 22 Feb 2016 12:00:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aXtq9-0004ej-2N
	for grub-devel@gnu.org; Mon, 22 Feb 2016 12:00:06 -0500
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:38668)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aXtq8-0004dz-PK
	for grub-devel@gnu.org; Mon, 22 Feb 2016 12:00:05 -0500
Received: by mail-wm0-x22d.google.com with SMTP id a4so172138243wme.1
	for <grub-devel@gnu.org>; Mon, 22 Feb 2016 09:00:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:content-type; bh=pas3TMNl2bvTHceznUu/3S8LqA4YGG/yqkqQszvaWLM=;
	b=tvw2XxVVRsT7A1QQ8jnuDeVmZwgL5qqYUeXX4gCTa6lh/q1YROUrDwOcax4ljukVrW
	4cKiHjs/b0gNlWjTLeLhI1wsU15PtL0cYI25pvaAP82sBMGkpzYuZeWZbshw6ol3YwQT
	6SNsTK5PdV7zEYzfXuXL3Lo8kuNiydL92n6g4Ylg0LZqD4C9AmoZGrcCtVempFaEbUqt
	dDSsiXJcWx27rRvaxg7x/25P8l4qfnMWu8mUqio5s473fkHB8PPWCfmIZ8VtFZgaaKG/
	LuGE2lZdsfbB1CuB35XHlcJwwWrkpZyIpj8A6ycVCYvbyuuu4jYmboFFtWcTolfUM6on
	62Eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:content-type;
	bh=pas3TMNl2bvTHceznUu/3S8LqA4YGG/yqkqQszvaWLM=;
	b=Bc7g3t9f68Vf++WVHtyc6SSHgVBVgoqqcW5j+W4Kq/c53YrBQDTcNS6N1AK8CAsdWC
	PUrPGhl6FZ4ZPi/JGpUUA7hquvcGt2sLsFMg8sfbKdN06UkpYoNn7dDGbzW8PCwN4VN0
	B8vgOeOsNvfYEjYnDH1C/a7Cweg54U7HNFlabpTVZCUtjQleq/zMt69QSBYSEAZXJrhF
	qzdnhMEq/wHLE0ClNpzauIGiqopDBUYCv66Y8RvN/lQ1cf659KFSjz6yKIMbmVHhFTqt
	rUkB2EF9H6GnjjClB329414aMAHzf/Vxtv2nG3kbsspkxKptVIxn08D7hTBvC24s/hep
	OvKQ==
X-Gm-Message-State: AG10YOQCQAqLMHYdrRZl0zaSjjqmLKrC1Dk4yULtHOIrimkGR2hqyyuKFxYlu3xXJFkLZ3ft5SXsHKzTGZ3wQA==
X-Received: by 10.28.111.91 with SMTP id k88mr12765038wmc.86.1456160403430;
	Mon, 22 Feb 2016 09:00:03 -0800 (PST)
MIME-Version: 1.0
References: <1455898714-25127-1-git-send-email-leif.lindholm@linaro.org>
	<1455898714-25127-2-git-send-email-leif.lindholm@linaro.org>
	<56CB3E01.9080605@gmail.com>
In-Reply-To: <56CB3E01.9080605@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 22 Feb 2016 16:59:53 +0000
Message-ID: <CAEaD8JNzB0J2vcO-6e_pWkgN29vNSn1ZEENEE0n0sgEa7j4Bag@mail.gmail.com>
Subject: Re: [PATCH 1/2] disk: Add support for device-specific malloc function
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1146978e9523e4052c5ec3d8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Mon, 22 Feb 2016 17:00:12 -0000

--001a1146978e9523e4052c5ec3d8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Rather than having extra code in all drivers, just put it in common init
like we do with log sector size

On Mon, 22 Feb 2016 17:59 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 19.02.2016 19:18, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Some disk types have allocation requirements beyond normal grub_malloc.
> > Add a function pointer to grub_disk_t and a wrapper function in
> > kern/disk.c making use of that function if available, to enable these
> > disk drivers to implement their own malloc.
> > ---
> >  grub-core/kern/disk.c | 13 +++++++++++--
> >  include/grub/disk.h   |  5 +++++
> >  2 files changed, 16 insertions(+), 2 deletions(-)
> >
> > diff --git a/grub-core/kern/disk.c b/grub-core/kern/disk.c
> > index 789f8c0..e186586 100644
> > --- a/grub-core/kern/disk.c
> > +++ b/grub-core/kern/disk.c
> > @@ -184,6 +184,15 @@ find_part_sep (const char *name)
> >    return NULL;
> >  }
> >
> > +static void *
> > +disk_malloc (struct grub_disk *disk, grub_size_t size)
> > +{
> > +  if (disk->malloc)
> > +    return disk->malloc (disk, size);
> > +
> > +  return grub_malloc (size);
> > +}
>
> Just initialize disk->malloc to grub_alloc in all other drivers then, no
> need for repeated runtime check.
>
> > +
> >  grub_disk_t
> >  grub_disk_open (const char *name)
> >  {
> > @@ -331,7 +340,7 @@ grub_disk_read_small_real (grub_disk_t disk,
> grub_disk_addr_t sector,
> >      }
> >
> >    /* Allocate a temporary buffer.  */
> > -  tmp_buf =3D grub_malloc (GRUB_DISK_SECTOR_SIZE << GRUB_DISK_CACHE_BI=
TS);
> > +  tmp_buf =3D disk_malloc (disk, GRUB_DISK_SECTOR_SIZE <<
> GRUB_DISK_CACHE_BITS);
> >    if (! tmp_buf)
> >      return grub_errno;
> >
> > @@ -373,7 +382,7 @@ grub_disk_read_small_real (grub_disk_t disk,
> grub_disk_addr_t sector,
> >      num =3D ((size + offset + (1ULL << (disk->log_sector_size))
> >           - 1) >> (disk->log_sector_size));
> >
> > -    tmp_buf =3D grub_malloc (num << disk->log_sector_size);
> > +    tmp_buf =3D disk_malloc (disk, num << disk->log_sector_size);
> >      if (!tmp_buf)
> >        return grub_errno;
> >
> > diff --git a/include/grub/disk.h b/include/grub/disk.h
> > index b385af8..0fdd779 100644
> > --- a/include/grub/disk.h
> > +++ b/include/grub/disk.h
> > @@ -111,6 +111,8 @@ typedef void (*grub_disk_read_hook_t)
> (grub_disk_addr_t sector,
> >                                      unsigned offset, unsigned length,
> >                                      void *data);
> >
> > +typedef void *(*grub_disk_malloc_t) (struct grub_disk *disk,
> grub_size_t size);
> > +
> >  /* Disk.  */
> >  struct grub_disk
> >  {
> > @@ -144,6 +146,9 @@ struct grub_disk
> >
> >    /* Device-specific data.  */
> >    void *data;
> > +
> > +  /* Device-specific malloc function. */
> > +  grub_disk_malloc_t malloc;
> >  };
> >  typedef struct grub_disk *grub_disk_t;
> >
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1146978e9523e4052c5ec3d8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Rather than having extra code in all drivers, just put it in=
 common init like we do with log sector size</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, 22 Feb 2016 17:59=
=C2=A0Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar=
@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">19.02.20=
16 19:18, Leif Lindholm =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; Some disk types have allocation requirements beyond normal grub_malloc=
.<br>
&gt; Add a function pointer to grub_disk_t and a wrapper function in<br>
&gt; kern/disk.c making use of that function if available, to enable these<=
br>
&gt; disk drivers to implement their own malloc.<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/disk.c | 13 +++++++++++--<br>
&gt;=C2=A0 include/grub/disk.h=C2=A0 =C2=A0|=C2=A0 5 +++++<br>
&gt;=C2=A0 2 files changed, 16 insertions(+), 2 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/disk.c b/grub-core/kern/disk.c<br>
&gt; index 789f8c0..e186586 100644<br>
&gt; --- a/grub-core/kern/disk.c<br>
&gt; +++ b/grub-core/kern/disk.c<br>
&gt; @@ -184,6 +184,15 @@ find_part_sep (const char *name)<br>
&gt;=C2=A0 =C2=A0 return NULL;<br>
&gt;=C2=A0 }<br>
&gt;<br>
&gt; +static void *<br>
&gt; +disk_malloc (struct grub_disk *disk, grub_size_t size)<br>
&gt; +{<br>
&gt; +=C2=A0 if (disk-&gt;malloc)<br>
&gt; +=C2=A0 =C2=A0 return disk-&gt;malloc (disk, size);<br>
&gt; +<br>
&gt; +=C2=A0 return grub_malloc (size);<br>
&gt; +}<br>
<br>
Just initialize disk-&gt;malloc to grub_alloc in all other drivers then, no=
<br>
need for repeated runtime check.<br>
<br>
&gt; +<br>
&gt;=C2=A0 grub_disk_t<br>
&gt;=C2=A0 grub_disk_open (const char *name)<br>
&gt;=C2=A0 {<br>
&gt; @@ -331,7 +340,7 @@ grub_disk_read_small_real (grub_disk_t disk, grub_=
disk_addr_t sector,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 /* Allocate a temporary buffer.=C2=A0 */<br>
&gt; -=C2=A0 tmp_buf =3D grub_malloc (GRUB_DISK_SECTOR_SIZE &lt;&lt; GRUB_D=
ISK_CACHE_BITS);<br>
&gt; +=C2=A0 tmp_buf =3D disk_malloc (disk, GRUB_DISK_SECTOR_SIZE &lt;&lt; =
GRUB_DISK_CACHE_BITS);<br>
&gt;=C2=A0 =C2=A0 if (! tmp_buf)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt;<br>
&gt; @@ -373,7 +382,7 @@ grub_disk_read_small_real (grub_disk_t disk, grub_=
disk_addr_t sector,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 num =3D ((size + offset + (1ULL &lt;&lt; (disk-&gt=
;log_sector_size))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0- 1) &gt;&gt; (disk-&gt;log_se=
ctor_size));<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 tmp_buf =3D grub_malloc (num &lt;&lt; disk-&gt;log_sect=
or_size);<br>
&gt; +=C2=A0 =C2=A0 tmp_buf =3D disk_malloc (disk, num &lt;&lt; disk-&gt;lo=
g_sector_size);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (!tmp_buf)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
&gt;<br>
&gt; diff --git a/include/grub/disk.h b/include/grub/disk.h<br>
&gt; index b385af8..0fdd779 100644<br>
&gt; --- a/include/grub/disk.h<br>
&gt; +++ b/include/grub/disk.h<br>
&gt; @@ -111,6 +111,8 @@ typedef void (*grub_disk_read_hook_t) (grub_disk_a=
ddr_t sector,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned off=
set, unsigned length,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 void *data);=
<br>
&gt;<br>
&gt; +typedef void *(*grub_disk_malloc_t) (struct grub_disk *disk, grub_siz=
e_t size);<br>
&gt; +<br>
&gt;=C2=A0 /* Disk.=C2=A0 */<br>
&gt;=C2=A0 struct grub_disk<br>
&gt;=C2=A0 {<br>
&gt; @@ -144,6 +146,9 @@ struct grub_disk<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 /* Device-specific data.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 void *data;<br>
&gt; +<br>
&gt; +=C2=A0 /* Device-specific malloc function. */<br>
&gt; +=C2=A0 grub_disk_malloc_t malloc;<br>
&gt;=C2=A0 };<br>
&gt;=C2=A0 typedef struct grub_disk *grub_disk_t;<br>
&gt;<br>
&gt;<br>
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

--001a1146978e9523e4052c5ec3d8--

