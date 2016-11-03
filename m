Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c2Onj-0000eD-Et
	for mharc-grub-devel@gnu.org; Thu, 03 Nov 2016 16:39:55 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55192)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <szahur@google.com>) id 1c2Lkl-0004P8-3K
	for grub-devel@gnu.org; Thu, 03 Nov 2016 13:24:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <szahur@google.com>) id 1c2Lkj-0004OB-ML
	for grub-devel@gnu.org; Thu, 03 Nov 2016 13:24:39 -0400
Received: from mail-wm0-x22a.google.com ([2a00:1450:400c:c09::22a]:35289)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <szahur@google.com>) id 1c2Lkj-0004Lt-8e
	for grub-devel@gnu.org; Thu, 03 Nov 2016 13:24:37 -0400
Received: by mail-wm0-x22a.google.com with SMTP id a197so774625wmd.0
	for <grub-devel@gnu.org>; Thu, 03 Nov 2016 10:24:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=8PPjWrAIrIJWAUx7/OaMuez1/vz1cre9LbDz/ns02p8=;
	b=pr9W5WocwCwkhoeBuHDZzIyC2lqcibEKoMI6TquTxcoW+VAGCiABsHUOv2tiLdwOyi
	MDHWKUNoxlHirzmfL6F9KQh8JHR0XB43B/wXEinb2vaZR2+UrpUQjUVFCZaTVkIkjABb
	AiHe9Swk0mtKb7dJSdQUEPwm9w4gVG7eNyR0HNqOIfvwRkcBMkO75zK5pC3k8v/Vcbay
	twtFk+oIZPRn3oKKgV0QOwhactfN26MXSJ/yIhzUEMvJdy9x9QIYXHMod8/TLH/ZKsNe
	tJBs77m4x8+fOfbu4O0RX2P23HDVyDM6ZUfZGnIr6YSdAXhx9xDDL22UaiR7AD0oRy9G
	cWeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=8PPjWrAIrIJWAUx7/OaMuez1/vz1cre9LbDz/ns02p8=;
	b=K9YIUltDfT3jIS9QNFHtSjc9XM6+id8l0yY3taloM0mAr+qjzrZxLVxizz3tqgeHyx
	qSXp+e5x8hSOOUEKNMQiyWSRYpeuNiFalNfHA4G9FwoA173mT5U4KlHHz9f9HaNFx3ig
	KCNuo4nv7HKEVOy0z+cpYzG5OhYnCKy3mBxLWd6oDZDA9hB2Yev26XuUccKAI5jrMj7/
	KKCLyE0ANUXT8Vi71wEQ4I/k8psqSRTjWVjoTPhQSpZHwC5N+OkCbZMlD8LTG039hZw0
	HuSQW3u4FrAEg+mO2htl8XBZAg9F5t5cU4rsaY0ERITeDzS1L3dyShNdROwS7/NVDEd/
	96Tg==
X-Gm-Message-State: ABUngvc0aJA8CPCwcg9sbItMk+7oHVNHYobp2COeQnU3Mz6s1qsujoqCcQ7aM5Pb77j3ofhItYxvYCHESicw0iYR
X-Received: by 10.28.130.199 with SMTP id e190mr3260803wmd.110.1478193872835; 
	Thu, 03 Nov 2016 10:24:32 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.28.14.72 with HTTP; Thu, 3 Nov 2016 10:24:32 -0700 (PDT)
In-Reply-To: <CAA91j0Ubz1xphVaO-8kTCEw3dVDLUSst+gHrY=6jcKRYQtOfww@mail.gmail.com>
References: <CAP=G5ieRUztQ=kaVg9oFOeAdqUvqgU=e8J7MJ1Si9QP1hGCThw@mail.gmail.com>
	<CAA91j0Ubz1xphVaO-8kTCEw3dVDLUSst+gHrY=6jcKRYQtOfww@mail.gmail.com>
From: Samee Zahur <szahur@google.com>
Date: Thu, 3 Nov 2016 10:24:32 -0700
Message-ID: <CAP=G5icnk-kdsurFdP_5UcL5QNhr7SvWv0w7suG+j+mWvs9xSQ@mail.gmail.com>
Subject: Re: Patch: Allow Ext4 partitions with encrypted directories.
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: bug-grub <bug-grub@gnu.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11441eccb36bce054068d483
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22a
X-Mailman-Approved-At: Thu, 03 Nov 2016 16:39:54 -0400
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
X-List-Received-Date: Thu, 03 Nov 2016 17:24:41 -0000

--001a11441eccb36bce054068d483
Content-Type: text/plain; charset=UTF-8

> Hmm ... I had to sign contributor agreement that transfers copyright
> to FSF. Not that I care personally but that may be problem ...

Yeah, I don't personally care either. If someone at FSF raises an issue, I
can reach out to legal experts here. But this is not the first time Google
(C) has been checked into GRUB. We patch FSF GNU code all the time.

> And what happens when grub does see encrypted content? Returning
> garbage is not an option here.

Good question. The files simply won't be found. The filenames are also
garbled, so GRUB won't find the files it's looking for.

On Thu, Nov 3, 2016 at 8:16 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> On Wed, Nov 2, 2016 at 12:22 AM, Samee Zahur <szahur@google.com> wrote:
> > Ext4 filesystem now allows users to choose directory trees to be stored
> > encrypted. However, GRUB refuses to boot from such partitions, even if
> none
> > of the boot-critical files are actually affected. The following patch
> fixes
> > this. It was tested on the latest release version of ext4.
> >
> > Please let me know if more information is needed.
> >
> > diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c
> > index cdce63b..eca10e4 100644
> > --- a/grub-core/fs/ext2.c
> > +++ b/grub-core/fs/ext2.c
> > @@ -2,6 +2,7 @@
> >  /*
> >   *  GRUB  --  GRand Unified Bootloader
> >   *  Copyright (C) 2003,2004,2005,2007,2008,2009  Free Software
> Foundation,
> > Inc.
> > + *  Copyright (C) 2016 Google, Inc.
> >   *
>
> Hmm ... I had to sign contributor agreement that transfers copyright
> to FSF. Not that I care personally but that may be problem ...
>
> >   *  GRUB is free software: you can redistribute it and/or modify
> >   *  it under the terms of the GNU General Public License as published by
> > @@ -102,6 +103,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
> >  #define EXT4_FEATURE_INCOMPAT_64BIT            0x0080
> >  #define EXT4_FEATURE_INCOMPAT_MMP              0x0100
> >  #define EXT4_FEATURE_INCOMPAT_FLEX_BG          0x0200
> > +#define EXT4_FEATURE_INCOMPAT_ENCRYPT          0x10000
> >
> >  /* The set of back-incompatible features this driver DOES support. Add
> (OR)
> >   * flags here as the related features are implemented into the driver.
> */
> > @@ -120,9 +122,12 @@ GRUB_MOD_LICENSE ("GPLv3+");
> >   * mmp:            Not really back-incompatible - was added as such to
> >   *                 avoid multiple read-write mounts. Safe to ignore for
> > this
> >   *                 RO driver.
> > + * encrypt:        We assume boot files are not encrypted (grub config,
> > kernel,
> > + *                 initramd etc.). If we are wrong, boot will fail as it
> > should.
> >   */
>
> Do not assume users won't try to access something else.
>
> >  #define EXT2_DRIVER_IGNORED_INCOMPAT ( EXT3_FEATURE_INCOMPAT_RECOVER \
> > -                                    | EXT4_FEATURE_INCOMPAT_MMP)
> > +                                    | EXT4_FEATURE_INCOMPAT_MMP     \
> > +                                    | EXT4_FEATURE_INCOMPAT_ENCRYPT)
> >
>
> And what happens when grub does see encrypted content? Returning
> garbage is not an option here.
>
> >
> >  #define EXT3_JOURNAL_MAGIC_NUMBER      0xc03b3998U
> >
> >
> > _______________________________________________
> > Bug-grub mailing list
> > Bug-grub@gnu.org
> > https://lists.gnu.org/mailman/listinfo/bug-grub
> >
>

--001a11441eccb36bce054068d483
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">&gt;=C2=A0<span style=3D"font-size:12.8px">Hmm ... I had t=
o sign contributor agreement that transfers copyright</span><br style=3D"fo=
nt-size:12.8px"><span style=3D"font-size:12.8px">&gt; to FSF. Not that I ca=
re personally but that may be problem ...</span><div><span style=3D"font-si=
ze:12.8px"><br></span></div><div><span style=3D"font-size:12.8px">Yeah, I d=
on&#39;t personally care either. If someone at FSF raises an issue, I can r=
each out to legal experts here. But this is not the first time Google (C) h=
as been checked into GRUB. We patch FSF GNU code all the time.</span></div>=
<div><span style=3D"font-size:12.8px"><br></span></div><div><span style=3D"=
font-size:12.8px">&gt;=C2=A0</span><span style=3D"font-size:12.8px">And wha=
t happens when grub does see encrypted content? Returning</span></div><span=
 style=3D"font-size:12.8px">&gt; garbage is not an option here.</span><div>=
<span style=3D"font-size:12.8px"><br></span></div><div><span style=3D"font-=
size:12.8px">Good question. The files simply won&#39;t be found. The filena=
mes are also garbled, so GRUB won&#39;t find the files it&#39;s looking for=
.</span></div></div><div class=3D"gmail_extra"><br><div class=3D"gmail_quot=
e">On Thu, Nov 3, 2016 at 8:16 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<=
a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com=
</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><span class=3D"">O=
n Wed, Nov 2, 2016 at 12:22 AM, Samee Zahur &lt;<a href=3D"mailto:szahur@go=
ogle.com">szahur@google.com</a>&gt; wrote:<br>
&gt; Ext4 filesystem now allows users to choose directory trees to be store=
d<br>
&gt; encrypted. However, GRUB refuses to boot from such partitions, even if=
 none<br>
&gt; of the boot-critical files are actually affected. The following patch =
fixes<br>
&gt; this. It was tested on the latest release version of ext4.<br>
&gt;<br>
&gt; Please let me know if more information is needed.<br>
&gt;<br>
&gt; diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c<br>
&gt; index cdce63b..eca10e4 100644<br>
&gt; --- a/grub-core/fs/ext2.c<br>
&gt; +++ b/grub-core/fs/ext2.c<br>
&gt; @@ -2,6 +2,7 @@<br>
&gt;=C2=A0 /*<br>
&gt;=C2=A0 =C2=A0*=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootloader<br>
&gt;=C2=A0 =C2=A0*=C2=A0 Copyright (C) 2003,2004,2005,2007,2008,2009=C2=A0 =
Free Software Foundation,<br>
&gt; Inc.<br>
&gt; + *=C2=A0 Copyright (C) 2016 Google, Inc.<br>
&gt;=C2=A0 =C2=A0*<br>
<br>
</span>Hmm ... I had to sign contributor agreement that transfers copyright=
<br>
to FSF. Not that I care personally but that may be problem ...<br>
<span class=3D""><br>
&gt;=C2=A0 =C2=A0*=C2=A0 GRUB is free software: you can redistribute it and=
/or modify<br>
&gt;=C2=A0 =C2=A0*=C2=A0 it under the terms of the GNU General Public Licen=
se as published by<br>
&gt; @@ -102,6 +103,7 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;=C2=A0 #define EXT4_FEATURE_INCOMPAT_64BIT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 0x0080<br>
&gt;=C2=A0 #define EXT4_FEATURE_INCOMPAT_MMP=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 0x0100<br>
&gt;=C2=A0 #define EXT4_FEATURE_INCOMPAT_FLEX_BG=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 0x0200<br>
&gt; +#define EXT4_FEATURE_INCOMPAT_ENCRYPT=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 0x10000<br>
&gt;<br>
&gt;=C2=A0 /* The set of back-incompatible features this driver DOES suppor=
t. Add (OR)<br>
&gt;=C2=A0 =C2=A0* flags here as the related features are implemented into =
the driver.=C2=A0 */<br>
&gt; @@ -120,9 +122,12 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;=C2=A0 =C2=A0* mmp:=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Not really=
 back-incompatible - was added as such to<br>
&gt;=C2=A0 =C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0avoid multiple read-write mounts. Safe to ignore for<br>
&gt; this<br>
&gt;=C2=A0 =C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0RO driver.<br>
&gt; + * encrypt:=C2=A0 =C2=A0 =C2=A0 =C2=A0 We assume boot files are not e=
ncrypted (grub config,<br>
&gt; kernel,<br>
&gt; + *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0initr=
amd etc.). If we are wrong, boot will fail as it<br>
&gt; should.<br>
&gt;=C2=A0 =C2=A0*/<br>
<br>
</span>Do not assume users won&#39;t try to access something else.<br>
<span class=3D""><br>
&gt;=C2=A0 #define EXT2_DRIVER_IGNORED_INCOMPAT ( EXT3_FEATURE_INCOMPAT_REC=
OVER \<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_FEATURE_INC=
OMPAT_MMP)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_FEATURE_INC=
OMPAT_MMP=C2=A0 =C2=A0 =C2=A0\<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_FEATURE_INC=
OMPAT_ENCRYPT)<br>
&gt;<br>
<br>
</span>And what happens when grub does see encrypted content? Returning<br>
garbage is not an option here.<br>
<br>
&gt;<br>
&gt;=C2=A0 #define EXT3_JOURNAL_MAGIC_NUMBER=C2=A0 =C2=A0 =C2=A0 0xc03b3998=
U<br>
&gt;<br>
&gt;<br>
&gt; ______________________________<wbr>_________________<br>
&gt; Bug-grub mailing list<br>
&gt; <a href=3D"mailto:Bug-grub@gnu.org">Bug-grub@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/bug-grub" rel=3D"nor=
eferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listinfo/bug-=
grub</a><br>
&gt;<br>
</blockquote></div><br></div>

--001a11441eccb36bce054068d483--

