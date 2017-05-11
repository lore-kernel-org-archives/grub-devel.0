Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8c7F-0000mc-SB
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 20:38:01 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49588)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8c7B-0000lR-Fi
	for grub-devel@gnu.org; Wed, 10 May 2017 20:37:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8c79-0001K8-MB
	for grub-devel@gnu.org; Wed, 10 May 2017 20:37:57 -0400
Received: from mail-yb0-x242.google.com ([2607:f8b0:4002:c09::242]:35724)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d8c79-0001Ju-E6
	for grub-devel@gnu.org; Wed, 10 May 2017 20:37:55 -0400
Received: by mail-yb0-x242.google.com with SMTP id 19so421282ybl.2
	for <grub-devel@gnu.org>; Wed, 10 May 2017 17:37:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=lNuFBzky3j+mDkoGnZycm99PPjaszWoZ92Gdrv5m7us=;
	b=GFKrXMKBUooPISxWwBJE1vtd34YXpTZAkpNbZSiSsI8wtY5SYsbQW2pUuwkdtT9pce
	/4E6v77ly1t7br5AGsomjHk4Fh+mMPk0S9moYOA7d3GlU/Oy9jS6Ek9uMEzToMFs2RSi
	4QF7yp+rNxNqpcx5Vn1+mDQX7BxFtmWC0EXS1RSbKaWDJ7Ha/91toKkPFUUAfdovgOJS
	Jyx5DnJ+6L8p7kHPqBCbcXHXnfyXsxcAUJCUOdMNELumC4JgJ0szE++EiKnSqtR+04yJ
	oX3xIa1HG5RyA5BdhDG76AZqh5XBhlpvLXFx5prgJZrJJupnpeWw1WYzR3HzVJv0lZ8K
	Dzwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=lNuFBzky3j+mDkoGnZycm99PPjaszWoZ92Gdrv5m7us=;
	b=WG3UpR4eiLQZ35kbnznMx98gx9p1qhMpDnUI400PXYZNS2T55WUTqvJ3QheYO/Em0H
	pJkUtYrtvd8pgEAWXdSN/ZKjQguec/k3idjAXfLo49sugiqi62Yw5jh8jeoESbZOjm6u
	3sv9gRoIKxPZj5xbd8nv5+jz2Et+znGy9kkY7zqTnWtMks3YHx8OmBvR84yWlkvNME8/
	cvpN0wBluBkIvKajC3B5jFx8bwmMJc4/pi2COrogD9xB72hi53SfMcwzof+y87UZhP9s
	74rdJoJleEqfPX0p9eMaSzt/mOGP9fMS8hVrZq3/BouZGd8vKu5kss9HTNqPd7l6S/iu
	BwOg==
X-Gm-Message-State: AODbwcB0VkXbCubU342sXDWxipbff80oXMHfdf5LEkt+LEh1DBtaI+8v
	xC/Y6ifcL3atY1w1XVlW0UQymJ2yh+fE
X-Received: by 10.37.164.69 with SMTP id f63mr7649681ybi.78.1494463074346;
	Wed, 10 May 2017 17:37:54 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1467232724.git.eric.snowberg@oracle.com>
	<96643090207a64ea6be92fe09f17db96e2a8fff9.1467232724.git.eric.snowberg@oracle.com>
	<CAEaD8JPYuiPA4DJzpd=Ab2T=ZsApX6oXQ+bEPhqzg+TnWBV7PA@mail.gmail.com>
	<F4D9FC48-DAB3-45BB-86BF-FF86A62F8E1C@oracle.com>
In-Reply-To: <F4D9FC48-DAB3-45BB-86BF-FF86A62F8E1C@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 11 May 2017 00:37:43 +0000
Message-ID: <CAEaD8JOdtOo2KaA-851cFWGFPm0vrMs4+1F6HtB3aNkQLeG7AA@mail.gmail.com>
Subject: Re: [PATCH 02/15] sparc64: Add blocklist GPT support for SPARC
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045c713aad2987054f34cce5
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::242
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
X-List-Received-Date: Thu, 11 May 2017 00:37:59 -0000

--f403045c713aad2987054f34cce5
Content-Type: text/plain; charset=UTF-8

On Thu, May 11, 2017, 01:21 Eric Snowberg <eric.snowberg@oracle.com> wrote:

>
> > On May 10, 2017, at 4:42 PM, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
> >
> >
> >
> > On Wed, Jun 29, 2016, 23:47 Eric Snowberg <eric.snowberg@oracle.com>
> wrote:
> > Add block-list GPT support for SPARC.  The OBP "load" and "boot" methods
> > are partition aware and neither command can see the partition table. Also
> > neither command can address the entire physical disk. When the install
> happens,
> > grub generates the block-list entries based on the beginning of the
> physical
> > disk, not the beginning of the parition. This patch fixes the block-list
> > entries so they match what OBP expects during boot for a GPT disk.
> >
> > T5 and above now supports GPT as well as VTOC.
> >
> > This patch has been tested on T5-2 and newer SPARC systems.
> >
> > Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> > ---
> >  grub-core/osdep/linux/blocklist.c |    5 +++++
> >  util/setup.c                      |   12 +++++++++---
> >  2 files changed, 14 insertions(+), 3 deletions(-)
> >
> > diff --git a/grub-core/osdep/linux/blocklist.c
> b/grub-core/osdep/linux/blocklist.c
> > index c77d608..caf8d4e 100644
> > --- a/grub-core/osdep/linux/blocklist.c
> > +++ b/grub-core/osdep/linux/blocklist.c
> > @@ -58,6 +58,11 @@ grub_install_get_blocklist (grub_device_t root_dev,
> >    struct fiemap fie1;
> >    int fd;
> >
> > +#ifdef __sparc__
> > +  if (grub_strstr (container->partmap->name, "gpt"))
> > +    container_start = 0;
> > +#endif
> > +
> > This makes ifdef conditional on platform of the tool, not of the
> binaries and they can be different.
>
> Exactly, they are different, that is why the ifdef was added for SPARC.
> The tool was putting the wrong value into the binary.
>
No. What I mean is that someone with x86 cpu fan prepare a disk for
sparc64. He would compile tools for x86 and binaries for sparc64. With your
code tool will end up with wrong offsets.

>
> > Also there are several implementations of blocklist retrieving for
> different platform. This condition needs to be detected and adjusted for in
> the caller (setup)
>
> How do you recommend I adjusted it in the setup when container_start is
> obtained from grub_partition_get_start?
>
Just subtract partition offset in save_blocklists or its caller

>
>
> >    /* Write the first two sectors of the core image onto the disk.  */
> >    grub_util_info ("opening the core image `%s'", core_path);
> >    fd = open (core_path, O_RDONLY);
> > diff --git a/util/setup.c b/util/setup.c
> > index 8aa5a39..5908498 100644
> > --- a/util/setup.c
> > +++ b/util/setup.c
> > @@ -721,15 +721,21 @@ unable_to_embed:
> >    {
> >      char *buf, *ptr = core_img;
> >      size_t len = core_size;
> > -    grub_uint64_t blk;
> > +    grub_uint64_t blk, offset = 0;
> >      grub_partition_t container = core_dev->disk->partition;
> >      grub_err_t err;
> >
> >      core_dev->disk->partition = 0;
> > +#ifdef GRUB_SETUP_SPARC64
> > +    {
> > +      if (grub_strstr (container->partmap->name, "gpt"))
> > +        offset = grub_partition_get_start (container);
> > +    }
> > +#endif
> >
> >      buf = xmalloc (core_size);
> >      blk = bl.first_sector;
> > -    err = grub_disk_read (core_dev->disk, blk, 0,
> GRUB_DISK_SECTOR_SIZE, buf);
> > +    err = grub_disk_read (core_dev->disk, blk + offset, 0,
> GRUB_DISK_SECTOR_SIZE, buf);
> >      if (err)
> >        grub_util_error (_("cannot read `%s': %s"), core_dev->disk->name,
> >                        grub_errmsg);
> > @@ -748,7 +754,7 @@ unable_to_embed:
> >         if (cur > len)
> >           cur = len;
> >
> > -       err = grub_disk_read (core_dev->disk, blk, 0, cur, buf);
> > +       err = grub_disk_read (core_dev->disk, blk + offset, 0, cur, buf);
> >         if (err)
> >           grub_util_error (_("cannot read `%s': %s"),
> core_dev->disk->name,
> >                            grub_errmsg);
> > --
> > 1.7.1
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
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

--f403045c713aad2987054f34cce5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, May 11, 2017, 0=
1:21 Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.com">eric.sno=
wberg@oracle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><br=
>
&gt; On May 10, 2017, at 4:42 PM, Vladimir &#39;phcoder&#39; Serbinenko &lt=
;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</=
a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; On Wed, Jun 29, 2016, 23:47 Eric Snowberg &lt;<a href=3D"mailto:eric.s=
nowberg@oracle.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt; wrot=
e:<br>
&gt; Add block-list GPT support for SPARC.=C2=A0 The OBP &quot;load&quot; a=
nd &quot;boot&quot; methods<br>
&gt; are partition aware and neither command can see the partition table. A=
lso<br>
&gt; neither command can address the entire physical disk. When the install=
 happens,<br>
&gt; grub generates the block-list entries based on the beginning of the ph=
ysical<br>
&gt; disk, not the beginning of the parition. This patch fixes the block-li=
st<br>
&gt; entries so they match what OBP expects during boot for a GPT disk.<br>
&gt;<br>
&gt; T5 and above now supports GPT as well as VTOC.<br>
&gt;<br>
&gt; This patch has been tested on T5-2 and newer SPARC systems.<br>
&gt;<br>
&gt; Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracl=
e.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/osdep/linux/blocklist.c |=C2=A0 =C2=A0 5 +++++<br>
&gt;=C2=A0 util/setup.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A012 +++++++++---<br>
&gt;=C2=A0 2 files changed, 14 insertions(+), 3 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/osdep/linux/blocklist.c b/grub-core/osdep/linux=
/blocklist.c<br>
&gt; index c77d608..caf8d4e 100644<br>
&gt; --- a/grub-core/osdep/linux/blocklist.c<br>
&gt; +++ b/grub-core/osdep/linux/blocklist.c<br>
&gt; @@ -58,6 +58,11 @@ grub_install_get_blocklist (grub_device_t root_dev,=
<br>
&gt;=C2=A0 =C2=A0 struct fiemap fie1;<br>
&gt;=C2=A0 =C2=A0 int fd;<br>
&gt;<br>
&gt; +#ifdef __sparc__<br>
&gt; +=C2=A0 if (grub_strstr (container-&gt;partmap-&gt;name, &quot;gpt&quo=
t;))<br>
&gt; +=C2=A0 =C2=A0 container_start =3D 0;<br>
&gt; +#endif<br>
&gt; +<br>
&gt; This makes ifdef conditional on platform of the tool, not of the binar=
ies and they can be different.<br>
<br>
Exactly, they are different, that is why the ifdef was added for SPARC.=C2=
=A0 The tool was putting the wrong value into the binary.<br></blockquote><=
/div><div>No. What I mean is that someone with x86 cpu fan prepare a disk f=
or sparc64. He would compile tools for x86 and binaries for sparc64. With y=
our code tool will end up with wrong offsets.</div><div class=3D"gmail_quot=
e"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">
<br>
&gt; Also there are several implementations of blocklist retrieving for dif=
ferent platform. This condition needs to be detected and adjusted for in th=
e caller (setup)<br>
<br>
How do you recommend I adjusted it in the setup when container_start is obt=
ained from grub_partition_get_start?<br></blockquote></div><div>Just subtra=
ct partition offset in save_blocklists or its caller</div><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bord=
er-left:1px #ccc solid;padding-left:1ex">
<br><br>
&gt;=C2=A0 =C2=A0 /* Write the first two sectors of the core image onto the=
 disk.=C2=A0 */<br>
&gt;=C2=A0 =C2=A0 grub_util_info (&quot;opening the core image `%s&#39;&quo=
t;, core_path);<br>
&gt;=C2=A0 =C2=A0 fd =3D open (core_path, O_RDONLY);<br>
&gt; diff --git a/util/setup.c b/util/setup.c<br>
&gt; index 8aa5a39..5908498 100644<br>
&gt; --- a/util/setup.c<br>
&gt; +++ b/util/setup.c<br>
&gt; @@ -721,15 +721,21 @@ unable_to_embed:<br>
&gt;=C2=A0 =C2=A0 {<br>
&gt;=C2=A0 =C2=A0 =C2=A0 char *buf, *ptr =3D core_img;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 size_t len =3D core_size;<br>
&gt; -=C2=A0 =C2=A0 grub_uint64_t blk;<br>
&gt; +=C2=A0 =C2=A0 grub_uint64_t blk, offset =3D 0;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 grub_partition_t container =3D core_dev-&gt;disk-&=
gt;partition;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 grub_err_t err;<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 core_dev-&gt;disk-&gt;partition =3D 0;<br>
&gt; +#ifdef GRUB_SETUP_SPARC64<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (grub_strstr (container-&gt;partmap-&gt;name,=
 &quot;gpt&quot;))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 offset =3D grub_partition_get_start (cont=
ainer);<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +#endif<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0 buf =3D xmalloc (core_size);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 blk =3D bl.first_sector;<br>
&gt; -=C2=A0 =C2=A0 err =3D grub_disk_read (core_dev-&gt;disk, blk, 0, GRUB=
_DISK_SECTOR_SIZE, buf);<br>
&gt; +=C2=A0 =C2=A0 err =3D grub_disk_read (core_dev-&gt;disk, blk + offset=
, 0, GRUB_DISK_SECTOR_SIZE, buf);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 if (err)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (_(&quot;cannot read `%s&#3=
9;: %s&quot;), core_dev-&gt;disk-&gt;name,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 grub_errmsg);<br>
&gt; @@ -748,7 +754,7 @@ unable_to_embed:<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (cur &gt; len)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0cur =3D len;<br>
&gt;<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_disk_read (core_dev-&gt;disk,=
 blk, 0, cur, buf);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_disk_read (core_dev-&gt;disk,=
 blk + offset, 0, cur, buf);<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;canno=
t read `%s&#39;: %s&quot;), core_dev-&gt;disk-&gt;name,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errmsg);<br>
&gt; --<br>
&gt; 1.7.1<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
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

--f403045c713aad2987054f34cce5--

