Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1c4C7K-0001qi-RC
	for mharc-grub-devel@gnu.org; Tue, 08 Nov 2016 14:31:34 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54988)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <szahur@google.com>) id 1c4C7H-0001oz-W7
	for grub-devel@gnu.org; Tue, 08 Nov 2016 14:31:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <szahur@google.com>) id 1c4C7G-0000NW-42
	for grub-devel@gnu.org; Tue, 08 Nov 2016 14:31:32 -0500
Received: from mail-wm0-x22d.google.com ([2a00:1450:400c:c09::22d]:38891)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <szahur@google.com>) id 1c4C7F-0000Ly-OS
	for grub-devel@gnu.org; Tue, 08 Nov 2016 14:31:30 -0500
Received: by mail-wm0-x22d.google.com with SMTP id f82so201273362wmf.1
	for <grub-devel@gnu.org>; Tue, 08 Nov 2016 11:31:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc; bh=/0M9QihGM/v6TwkAxaS60spO/Mq8+Y+6N7mOyOW+4+k=;
	b=DCrCTAVEI/HrqxFr9SP6fkVe5fE6csF7yZWurSdmfP2ZoHFl1sU/63g1ZskXreh5Vq
	bkE8AJ+PNS1MewbDRTxHCYnwukH/b9e96Y+gDnb53TEtD23jQr9GMDU/S3/27CFqDefi
	WJ0boaFhJmEGW/8TY8O1xzFM9i1j/f0yYnzB3llB6pnBlvF6lBRhgWFxH5JbGYWxN2YO
	BCwjkQgk1VtIPomY6yObHYF31/KJAin1i3coI7ix/JPPdEIZ0KL/d72uhJx2giHb3n9C
	OpKtMUBpMysqtevdUqM6qIJcmYrfO7j4hqqFNvuI6LCvr1v6J51Rd8XHEtkPr9U6c0Rl
	YS9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc;
	bh=/0M9QihGM/v6TwkAxaS60spO/Mq8+Y+6N7mOyOW+4+k=;
	b=iliO08V0Yd2Q7bQakX+1Xfbr0gCZhW/HYpm+vJSDmjTvU43wkr0Gsh5PWwEmZmGQNv
	kyRPeLnrZrj7qGUPVanbB18QfqeWXa+WN0/G9E5CGCEG5oVokP9b6vZn8hYBuLgPNBEF
	SkB4tJmmW1ZqCrE6puivvA902Q0jeo8tvb+J0KvOESqedrDT7VEr3IExpMyeHTnYymOK
	bK5VROXoVzAuoTEztZNn/Ar5nv7XCegAvx58eXN0l9Q/U3anzjvrdr+rrJ3aOu1y7LXA
	lsV87lP0B23eT1LKyrI9AY8tcoeJkeL8os3wYRas3v+65tIWfiDJ6JOs10wuTV5VCVHq
	1zWg==
X-Gm-Message-State: ABUngvdz3qLRJDd6z/sqFO5LSFYHo0N3DkDjRhUTvVM359QFFBir3ubgrLIAmKen2Unc7TC/BfSiO6xNh5SVXHka
X-Received: by 10.28.45.142 with SMTP id t136mr6357272wmt.110.1478633487742;
	Tue, 08 Nov 2016 11:31:27 -0800 (PST)
MIME-Version: 1.0
Received: by 10.28.14.72 with HTTP; Tue, 8 Nov 2016 11:31:27 -0800 (PST)
In-Reply-To: <ff7f1fd9-f487-0909-ab23-b5b8a767851f@gmail.com>
References: <CAP=G5ieRUztQ=kaVg9oFOeAdqUvqgU=e8J7MJ1Si9QP1hGCThw@mail.gmail.com>
	<CAA91j0Ubz1xphVaO-8kTCEw3dVDLUSst+gHrY=6jcKRYQtOfww@mail.gmail.com>
	<CAP=G5icnk-kdsurFdP_5UcL5QNhr7SvWv0w7suG+j+mWvs9xSQ@mail.gmail.com>
	<ff7f1fd9-f487-0909-ab23-b5b8a767851f@gmail.com>
From: Samee Zahur <szahur@google.com>
Date: Tue, 8 Nov 2016 11:31:27 -0800
Message-ID: <CAP=G5idBZQPbEn0NMmjTwZv_mYT81c8xbix5F7Kq_+rTf2A2ZA@mail.gmail.com>
Subject: Re: Patch: Allow Ext4 partitions with encrypted directories.
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: bug-grub <bug-grub@gnu.org>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11423f44caa9690540cf2f95
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22d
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
X-List-Received-Date: Tue, 08 Nov 2016 19:31:34 -0000

--001a11423f44caa9690540cf2f95
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

It should be possible, but I'm not sure if I can test that patch (both for
lack of knowledge, and time constraints). I am happy to send the patch over
if somebody else wants to take over testing it.

Here's what my patch would probably do:
In grub-core/fs/ext2.c, at the end of grub_ext2_read_inode, it can test
inode->flags to see if it's encrypted. If so, return some error code
(suggestions?). I think that will do the trick, although I'm not familiar
with grub enough to know for sure.

Testing: it requires creating scenario grub tries to access a file that it
doesn't normally do during the boot process, and observe what the error is.
Possibly using grub shell? Not sure.

Status without any additional files, as things stand:
I have tested on machines here, and things work without a problem. grub
will not return garbage in the sense of arbitrary data from unknown blocks
of disk ... it will return a valid, well-structured file with actual
ciphertext. This was never a problem since, in our configuration, grub
never tries to access files with names it doesn't recognize.

So we can either:
1) Have me send a patch for proper detection so that somebody else can test
it.
2) Accept the current patch as is, given I have already tested it.
3) Ignore it, and not add this feature to grub at this point.

Let me know what you want do.

On Sun, Nov 6, 2016 at 12:08 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> 03.11.2016 20:24, Samee Zahur =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> Hmm ... I had to sign contributor agreement that transfers copyright
> >> to FSF. Not that I care personally but that may be problem ...
> >
> > Yeah, I don't personally care either. If someone at FSF raises an issue=
,
> I
> > can reach out to legal experts here. But this is not the first time
> Google
> > (C) has been checked into GRUB. We patch FSF GNU code all the time.
> >
> >> And what happens when grub does see encrypted content? Returning
> >> garbage is not an option here.
> >
> > Good question. The files simply won't be found. The filenames are also
> > garbled, so GRUB won't find the files it's looking for.
> >
>
> Do you mean that if grub tries to open this garbled name it succeeds? Is
> it possible to detect that directory is encrypted? Then we should refuse
> to access this directory with clear explanation.
>
> > On Thu, Nov 3, 2016 at 8:16 AM, Andrei Borzenkov <arvidjaar@gmail.com>
> > wrote:
> >
> >> On Wed, Nov 2, 2016 at 12:22 AM, Samee Zahur <szahur@google.com> wrote=
:
> >>> Ext4 filesystem now allows users to choose directory trees to be stor=
ed
> >>> encrypted. However, GRUB refuses to boot from such partitions, even i=
f
> >> none
> >>> of the boot-critical files are actually affected. The following patch
> >> fixes
> >>> this. It was tested on the latest release version of ext4.
> >>>
> >>> Please let me know if more information is needed.
> >>>
> >>> diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c
> >>> index cdce63b..eca10e4 100644
> >>> --- a/grub-core/fs/ext2.c
> >>> +++ b/grub-core/fs/ext2.c
> >>> @@ -2,6 +2,7 @@
> >>>  /*
> >>>   *  GRUB  --  GRand Unified Bootloader
> >>>   *  Copyright (C) 2003,2004,2005,2007,2008,2009  Free Software
> >> Foundation,
> >>> Inc.
> >>> + *  Copyright (C) 2016 Google, Inc.
> >>>   *
> >>
> >> Hmm ... I had to sign contributor agreement that transfers copyright
> >> to FSF. Not that I care personally but that may be problem ...
> >>
> >>>   *  GRUB is free software: you can redistribute it and/or modify
> >>>   *  it under the terms of the GNU General Public License as publishe=
d
> by
> >>> @@ -102,6 +103,7 @@ GRUB_MOD_LICENSE ("GPLv3+");
> >>>  #define EXT4_FEATURE_INCOMPAT_64BIT            0x0080
> >>>  #define EXT4_FEATURE_INCOMPAT_MMP              0x0100
> >>>  #define EXT4_FEATURE_INCOMPAT_FLEX_BG          0x0200
> >>> +#define EXT4_FEATURE_INCOMPAT_ENCRYPT          0x10000
> >>>
> >>>  /* The set of back-incompatible features this driver DOES support. A=
dd
> >> (OR)
> >>>   * flags here as the related features are implemented into the drive=
r.
> >> */
> >>> @@ -120,9 +122,12 @@ GRUB_MOD_LICENSE ("GPLv3+");
> >>>   * mmp:            Not really back-incompatible - was added as such =
to
> >>>   *                 avoid multiple read-write mounts. Safe to ignore
> for
> >>> this
> >>>   *                 RO driver.
> >>> + * encrypt:        We assume boot files are not encrypted (grub
> config,
> >>> kernel,
> >>> + *                 initramd etc.). If we are wrong, boot will fail a=
s
> it
> >>> should.
> >>>   */
> >>
> >> Do not assume users won't try to access something else.
> >>
> >>>  #define EXT2_DRIVER_IGNORED_INCOMPAT ( EXT3_FEATURE_INCOMPAT_RECOVER=
 \
> >>> -                                    | EXT4_FEATURE_INCOMPAT_MMP)
> >>> +                                    | EXT4_FEATURE_INCOMPAT_MMP     =
\
> >>> +                                    | EXT4_FEATURE_INCOMPAT_ENCRYPT)
> >>>
> >>
> >> And what happens when grub does see encrypted content? Returning
> >> garbage is not an option here.
> >>
> >>>
> >>>  #define EXT3_JOURNAL_MAGIC_NUMBER      0xc03b3998U
> >>>
> >>>
> >>> _______________________________________________
> >>> Bug-grub mailing list
> >>> Bug-grub@gnu.org
> >>> https://lists.gnu.org/mailman/listinfo/bug-grub
> >>>
> >>
> >
>
>

--001a11423f44caa9690540cf2f95
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">It should be possible, but I&#39;m not sure if I can test =
that patch (both for lack of knowledge, and time constraints). I am happy t=
o send the patch over if somebody else wants to take over testing it.<div><=
br></div><div>Here&#39;s what my patch would probably do:</div><div>In grub=
-core/fs/ext2.c, at the end of grub_ext2_read_inode, it can test inode-&gt;=
flags to see if it&#39;s encrypted. If so, return some error code (suggesti=
ons?). I think that will do the trick, although I&#39;m not familiar with g=
rub enough to know for sure.</div><div><br></div><div>Testing: it requires =
creating scenario grub tries to access a file that it doesn&#39;t normally =
do during the boot process, and observe what the error is. Possibly using g=
rub shell? Not sure.</div><div><br></div><div>Status without any additional=
 files, as things stand:</div><div>I have tested on machines here, and thin=
gs work without a problem. grub will not return garbage in the sense of arb=
itrary data from unknown blocks of disk ... it will return a valid, well-st=
ructured file with actual ciphertext. This was never a problem since, in ou=
r configuration, grub never tries to access files with names it doesn&#39;t=
 recognize.=C2=A0</div><div><br></div><div>So we can either:</div><div>1) H=
ave me send a patch for proper detection so that somebody else can test it.=
</div><div>2) Accept the current patch as is, given I have already tested i=
t.</div><div>3) Ignore it, and not add this feature to grub at this point.<=
/div><div><br></div><div>Let me know what you want do.</div></div><div clas=
s=3D"gmail_extra"><br><div class=3D"gmail_quote">On Sun, Nov 6, 2016 at 12:=
08 AM, Andrei Borzenkov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@g=
mail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">03.11.2016 20:24, Samee Zahur =D0=BF=D0=B8=D1=
=88=D0=B5=D1=82:<br>
<span class=3D"">&gt;&gt; Hmm ... I had to sign contributor agreement that =
transfers copyright<br>
&gt;&gt; to FSF. Not that I care personally but that may be problem ...<br>
&gt;<br>
&gt; Yeah, I don&#39;t personally care either. If someone at FSF raises an =
issue, I<br>
&gt; can reach out to legal experts here. But this is not the first time Go=
ogle<br>
&gt; (C) has been checked into GRUB. We patch FSF GNU code all the time.<br=
>
&gt;<br>
&gt;&gt; And what happens when grub does see encrypted content? Returning<b=
r>
&gt;&gt; garbage is not an option here.<br>
&gt;<br>
&gt; Good question. The files simply won&#39;t be found. The filenames are =
also<br>
&gt; garbled, so GRUB won&#39;t find the files it&#39;s looking for.<br>
&gt;<br>
<br>
</span>Do you mean that if grub tries to open this garbled name it succeeds=
? Is<br>
it possible to detect that directory is encrypted? Then we should refuse<br=
>
to access this directory with clear explanation.<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; On Thu, Nov 3, 2016 at 8:16 AM, Andrei Borzenkov &lt;<a href=3D"mailto=
:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt;<br>
&gt; wrote:<br>
&gt;<br>
&gt;&gt; On Wed, Nov 2, 2016 at 12:22 AM, Samee Zahur &lt;<a href=3D"mailto=
:szahur@google.com">szahur@google.com</a>&gt; wrote:<br>
&gt;&gt;&gt; Ext4 filesystem now allows users to choose directory trees to =
be stored<br>
&gt;&gt;&gt; encrypted. However, GRUB refuses to boot from such partitions,=
 even if<br>
&gt;&gt; none<br>
&gt;&gt;&gt; of the boot-critical files are actually affected. The followin=
g patch<br>
&gt;&gt; fixes<br>
&gt;&gt;&gt; this. It was tested on the latest release version of ext4.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; Please let me know if more information is needed.<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; diff --git a/grub-core/fs/ext2.c b/grub-core/fs/ext2.c<br>
&gt;&gt;&gt; index cdce63b..eca10e4 100644<br>
&gt;&gt;&gt; --- a/grub-core/fs/ext2.c<br>
&gt;&gt;&gt; +++ b/grub-core/fs/ext2.c<br>
&gt;&gt;&gt; @@ -2,6 +2,7 @@<br>
&gt;&gt;&gt;=C2=A0 /*<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*=C2=A0 GRUB=C2=A0 --=C2=A0 GRand Unified Bootload=
er<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*=C2=A0 Copyright (C) 2003,2004,2005,2007,2008,200=
9=C2=A0 Free Software<br>
&gt;&gt; Foundation,<br>
&gt;&gt;&gt; Inc.<br>
&gt;&gt;&gt; + *=C2=A0 Copyright (C) 2016 Google, Inc.<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*<br>
&gt;&gt;<br>
&gt;&gt; Hmm ... I had to sign contributor agreement that transfers copyrig=
ht<br>
&gt;&gt; to FSF. Not that I care personally but that may be problem ...<br>
&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*=C2=A0 GRUB is free software: you can redistribut=
e it and/or modify<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*=C2=A0 it under the terms of the GNU General Publ=
ic License as published by<br>
&gt;&gt;&gt; @@ -102,6 +103,7 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;&gt;&gt;=C2=A0 #define EXT4_FEATURE_INCOMPAT_64BIT=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 0x0080<br>
&gt;&gt;&gt;=C2=A0 #define EXT4_FEATURE_INCOMPAT_MMP=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 0x0100<br>
&gt;&gt;&gt;=C2=A0 #define EXT4_FEATURE_INCOMPAT_FLEX_BG=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 0x0200<br>
&gt;&gt;&gt; +#define EXT4_FEATURE_INCOMPAT_ENCRYPT=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 0x10000<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 /* The set of back-incompatible features this driver DOE=
S support. Add<br>
&gt;&gt; (OR)<br>
&gt;&gt;&gt;=C2=A0 =C2=A0* flags here as the related features are implement=
ed into the driver.<br>
&gt;&gt; */<br>
&gt;&gt;&gt; @@ -120,9 +122,12 @@ GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br=
>
&gt;&gt;&gt;=C2=A0 =C2=A0* mmp:=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 No=
t really back-incompatible - was added as such to<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0avoid multiple read-write mounts. Safe to ignore for<br>
&gt;&gt;&gt; this<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0RO driver.<br>
&gt;&gt;&gt; + * encrypt:=C2=A0 =C2=A0 =C2=A0 =C2=A0 We assume boot files a=
re not encrypted (grub config,<br>
&gt;&gt;&gt; kernel,<br>
&gt;&gt;&gt; + *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0initramd etc.). If we are wrong, boot will fail as it<br>
&gt;&gt;&gt; should.<br>
&gt;&gt;&gt;=C2=A0 =C2=A0*/<br>
&gt;&gt;<br>
&gt;&gt; Do not assume users won&#39;t try to access something else.<br>
&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 #define EXT2_DRIVER_IGNORED_INCOMPAT ( EXT3_FEATURE_INCO=
MPAT_RECOVER \<br>
&gt;&gt;&gt; -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_F=
EATURE_INCOMPAT_MMP)<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_F=
EATURE_INCOMPAT_MMP=C2=A0 =C2=A0 =C2=A0\<br>
&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | EXT4_F=
EATURE_INCOMPAT_ENCRYPT)<br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; And what happens when grub does see encrypted content? Returning<b=
r>
&gt;&gt; garbage is not an option here.<br>
&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;=C2=A0 #define EXT3_JOURNAL_MAGIC_NUMBER=C2=A0 =C2=A0 =C2=A0 0x=
c03b3998U<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; ______________________________<wbr>_________________<br>
&gt;&gt;&gt; Bug-grub mailing list<br>
&gt;&gt;&gt; <a href=3D"mailto:Bug-grub@gnu.org">Bug-grub@gnu.org</a><br>
&gt;&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/bug-grub" re=
l=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/<wbr>listi=
nfo/bug-grub</a><br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;<br>
<br>
</div></div></blockquote></div><br></div>

--001a11423f44caa9690540cf2f95--

