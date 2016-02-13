Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aUanx-0005j9-Ac
	for mharc-grub-devel@gnu.org; Sat, 13 Feb 2016 09:04:09 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55725)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUanu-0005ie-U8
	for grub-devel@gnu.org; Sat, 13 Feb 2016 09:04:08 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUant-0003M9-Ei
	for grub-devel@gnu.org; Sat, 13 Feb 2016 09:04:06 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:36280)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aUant-0003M4-4t
	for grub-devel@gnu.org; Sat, 13 Feb 2016 09:04:05 -0500
Received: by mail-wm0-x235.google.com with SMTP id g62so1601544wme.1
	for <grub-devel@gnu.org>; Sat, 13 Feb 2016 06:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-type;
	bh=8qOc/9O66Na1dMYMzdtWnt7wZQQl/Q7TtWlqEwinT4Y=;
	b=iNVJ7ySF1KXEbxPdkrXSZUAB6dDX91zKtpa2eoecsG3e/Pm3W4gY03f6z2F0yXd2og
	93SA+9iTGP7ACwQ6Rhwwwsorj5PpNV0lZDACLbLK1MCycDC2Zwr10SRk7s9UP1guQUre
	lK2w4/rPZdwGCXe5FWgDqoSrZw9eaK2hBLnKFFreUwhye//0H3tks+gtFixiWuUu/rER
	sEn8imj7qOFI++2VPyLRJzxnK57rlFd+euNfF9+N0UuOrDSMmXHcUPcn0T6BwyNCOwKi
	zBK4Ct1aRGNQ6wlFzRoGhIVZYhMRUdMhg67tTMEAJhyskPU2goWdg8gts5lnrvanZArL
	cvzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-type;
	bh=8qOc/9O66Na1dMYMzdtWnt7wZQQl/Q7TtWlqEwinT4Y=;
	b=ALL8b9mVMTQv8ZgvHzNbfknj6sMK1DmVl+pk6zMOO42d89g1l8qvVFa4uhrW0B8/Eg
	BCL0ghwFbrqNPIsuRn0Hl3BL92xjifGzOKW2dK2I1i0PDBwp+BVFL0ePS8Zo27QMS83m
	VwPzLwfx8scpLEhGU7lv7Q0FLvx+dsJWU7h5wjhMLFttzuQHXMLuWnOggqs5zczVa79i
	vCKDpyq07paTOO5/x17sbevnqSZNE5Kh+Ys7JuKDKmN7DM3E0YllLC43BbZ0zQcjCj6z
	oayNywjaroEqPdElkGXQWg5Sp97lBLPzWfK1nj1f7W+Ees9ROgs2GgaCNmjztAcuf/H1
	oKRQ==
X-Gm-Message-State: AG10YOQ5+y/6u3ckKhlpKXs/9cLjKDMg7kVrzPlaQGBv5CgwN70Wlhukc5RACRi+U5Xn6KxA9C1dFlQYi+P1Ig==
X-Received: by 10.194.60.20 with SMTP id d20mr7947925wjr.109.1455372244445;
	Sat, 13 Feb 2016 06:04:04 -0800 (PST)
MIME-Version: 1.0
References: <1455324637-45091-1-git-send-email-eric.snowberg@oracle.com>
	<56BEC0DA.5050202@gmail.com>
In-Reply-To: <56BEC0DA.5050202@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 13 Feb 2016 14:03:54 +0000
Message-ID: <CAEaD8JOnZaZ8_fLPiDucMwfPHAo0F5BJoPPP291d3nUjy6v6Uw@mail.gmail.com>
Subject: Re: [PATCH] ieee1275: prevent buffer over-read
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b86c8daa5721f052ba74131
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
Cc: Eric Snowberg <eric.snowberg@oracle.com>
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
X-List-Received-Date: Sat, 13 Feb 2016 14:04:08 -0000

--047d7b86c8daa5721f052ba74131
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On powerpc-ieee1275 we use mmap_iterate to claim heap, so we can't malloc
here yet. But can we perhaps have at least 512 bytes fit more robustness?

Le sam. 13 f=C3=A9vr. 2016 06:36, Andrei Borzenkov <arvidjaar@gmail.com> a
=C3=A9crit :

> 13.02.2016 03:50, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > Prevent buffer over-read in grub_machine_mmap_iterate. This was
> > causing phys_base from being calculated properly. This then
> > caused the wrong value to be placed in ramdisk_image within
> > struct linux_hdrs. Which prevented the ramdisk from loading on
> > boot.
> >
> > Newer SPARC systems contain more than 8 available memory entries.
> >
> > For example on a T5-8 with 2TB of memory, the memory layout could
> > look like this:
> >
> > T5-8 Memory
> > reg                      00000000 30000000 0000003f b0000000
> >                          00000800 00000000 00000040 00000000
> >                          00001000 00000000 00000040 00000000
> >                          00001800 00000000 00000040 00000000
> >                          00002000 00000000 00000040 00000000
> >                          00002800 00000000 00000040 00000000
> >                          00003000 00000000 00000040 00000000
> >                          00003800 00000000 00000040 00000000
> > available                00003800 00000000 0000003f ffcae000
> >                          00003000 00000000 00000040 00000000
> >                          00002800 00000000 00000040 00000000
> >                          00002000 00000000 00000040 00000000
> >                          00001800 00000000 00000040 00000000
> >                          00001000 00000000 00000040 00000000
> >                          00000800 00000000 00000040 00000000
> >                          00000000 70000000 0000003f 70000000
> >                          00000000 6eef8000 00000000 00002000
> >                          00000000 30400000 00000000 3eaf6000
> > name                     memory
> >
> > Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> > ---
> >  grub-core/kern/ieee1275/mmap.c |    5 ++++-
> >  1 files changed, 4 insertions(+), 1 deletions(-)
> >
> > diff --git a/grub-core/kern/ieee1275/mmap.c
> b/grub-core/kern/ieee1275/mmap.c
> > index 911bb00..8df4e9b 100644
> > --- a/grub-core/kern/ieee1275/mmap.c
> > +++ b/grub-core/kern/ieee1275/mmap.c
> > @@ -25,7 +25,7 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook,
> void *hook_data)
> >  {
> >    grub_ieee1275_phandle_t root;
> >    grub_ieee1275_phandle_t memory;
> > -  grub_uint32_t available[32];
> > +  grub_uint32_t available[64];
>
> Can we make it allocate dynamically according to available_size or is
> memory allocator not yet initialized at this point?
>
> >    grub_ssize_t available_size;
> >    grub_uint32_t address_cells =3D 1;
> >    grub_uint32_t size_cells =3D 1;
> > @@ -49,6 +49,9 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook,
> void *hook_data)
> >                                         sizeof available,
> &available_size))
> >      return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
> >                      "couldn't examine /memory/available property");
> > +  if (available_size > sizeof available)
> > +    return grub_error (GRUB_ERR_UNKNOWN_DEVICE,
> > +                       "/memory response buffer exceeded");
> >
> >    if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN_ADDRESS_CELLS=
))
> >      {
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b86c8daa5721f052ba74131
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">On powerpc-ieee1275 we use mmap_iterate to claim heap, so we=
 can&#39;t malloc here yet. But can we perhaps have at least 512 bytes fit =
more robustness?</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=A0sam. 13 f=C3=A9vr. =
2016 06:36,=C2=A0Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com=
">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">13.02.2016 03:50, Eric Snowberg =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br>
&gt; Prevent buffer over-read in grub_machine_mmap_iterate. This was<br>
&gt; causing phys_base from being calculated properly. This then<br>
&gt; caused the wrong value to be placed in ramdisk_image within<br>
&gt; struct linux_hdrs. Which prevented the ramdisk from loading on<br>
&gt; boot.<br>
&gt;<br>
&gt; Newer SPARC systems contain more than 8 available memory entries.<br>
&gt;<br>
&gt; For example on a T5-8 with 2TB of memory, the memory layout could<br>
&gt; look like this:<br>
&gt;<br>
&gt; T5-8 Memory<br>
&gt; reg=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 00000000 30000000 0000003f b0000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00000800 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00001000 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00001800 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00002000 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00002800 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00003000 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00003800 00000000 00000040 00000000<br>
&gt; available=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 00003=
800 00000000 0000003f ffcae000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00003000 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00002800 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00002000 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00001800 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00001000 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00000800 00000000 00000040 00000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00000000 70000000 0000003f 70000000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00000000 6eef8000 00000000 00002000<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 00000000 30400000 00000000 3eaf6000<br>
&gt; name=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0memory<br>
&gt;<br>
&gt; Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracl=
e.com" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/ieee1275/mmap.c |=C2=A0 =C2=A0 5 ++++-<br>
&gt;=C2=A0 1 files changed, 4 insertions(+), 1 deletions(-)<br>
&gt;<br>
&gt; diff --git a/grub-core/kern/ieee1275/mmap.c b/grub-core/kern/ieee1275/=
mmap.c<br>
&gt; index 911bb00..8df4e9b 100644<br>
&gt; --- a/grub-core/kern/ieee1275/mmap.c<br>
&gt; +++ b/grub-core/kern/ieee1275/mmap.c<br>
&gt; @@ -25,7 +25,7 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook, =
void *hook_data)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_ieee1275_phandle_t root;<br>
&gt;=C2=A0 =C2=A0 grub_ieee1275_phandle_t memory;<br>
&gt; -=C2=A0 grub_uint32_t available[32];<br>
&gt; +=C2=A0 grub_uint32_t available[64];<br>
<br>
Can we make it allocate dynamically according to available_size or is<br>
memory allocator not yet initialized at this point?<br>
<br>
&gt;=C2=A0 =C2=A0 grub_ssize_t available_size;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t address_cells =3D 1;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t size_cells =3D 1;<br>
&gt; @@ -49,6 +49,9 @@ grub_machine_mmap_iterate (grub_memory_hook_t hook, =
void *hook_data)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0sizeof available, &amp;available_size))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 &quot;couldn&#39;t examine /memory/available property&quot;);<br>
&gt; +=C2=A0 if (available_size &gt; sizeof available)<br>
&gt; +=C2=A0 =C2=A0 return grub_error (GRUB_ERR_UNKNOWN_DEVICE,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0&quot;/memory response buffer exceeded&quot;);<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_BROKEN_AD=
DRESS_CELLS))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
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

--047d7b86c8daa5721f052ba74131--

