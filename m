Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dsZiD-0007et-QF
	for mharc-grub-devel@gnu.org; Thu, 14 Sep 2017 15:22:09 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51683)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <p.a.lagerweij@gmail.com>) id 1dsZiA-0007cX-Ra
	for grub-devel@gnu.org; Thu, 14 Sep 2017 15:22:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <p.a.lagerweij@gmail.com>) id 1dsZi9-0003xw-Fc
	for grub-devel@gnu.org; Thu, 14 Sep 2017 15:22:06 -0400
Received: from mail-lf0-x22b.google.com ([2a00:1450:4010:c07::22b]:45934)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <p.a.lagerweij@gmail.com>)
	id 1dsZi9-0003w4-2r
	for grub-devel@gnu.org; Thu, 14 Sep 2017 15:22:05 -0400
Received: by mail-lf0-x22b.google.com with SMTP id d17so336607lfe.2
	for <grub-devel@gnu.org>; Thu, 14 Sep 2017 12:22:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=T0qcsbSHgrfJFb2pt+3z+RCKxQaMTi5LtYXEv7m0yj4=;
	b=UIxFhiRd9TKp8ZOhROIWG7iTbqX2DqDiLje9NEGPhtMa5xoB4Du3n5G7Nwjx9NRK0k
	oFwYrDocfON22qb9fg/TeI6hNKeCdkIXdGRiXXTaTeCIUDbDd3aLTVuOnGsmF60/imQZ
	2DcsFlK9gLjZ3bHWemAD1FzYAhHj0yTNcbGY7/ySomjhXO9Zy/nAtjMwV6+1ByNSkxdz
	eD8qMYTB28rpXgDoEzVOSofGpU6AbK5AisnotUETSYUSyx493RIT2OR5awXBElNrJqmG
	v+pulOiJxGfRAJxRf26h44n564tBAqcu9FDzxHLrR6WPjlusQjpax7oQ0S6DU47ZUi32
	YJqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=T0qcsbSHgrfJFb2pt+3z+RCKxQaMTi5LtYXEv7m0yj4=;
	b=Yf9rAi8mh7iCQH1P2jICL7Ioxd8q/MKUSR6Dwgdhrl9a0kCA8v/BBo4ORNmL6wQOVc
	sY25IzADbGgtH2NBaklapTZM6/j3CWRJX7rUsXpxiYQmgZg8E3O/TQh9tzBzX8HoliHW
	j0DGdeYg5KrpbGFqqv6cqf2/Lzop76q16dTxL4F+Vbytm5p/tHf5YrLdVsG7FW0G878t
	GlYS/QWu40/EI9P9LX2cTnGfTBUSrnZ+rzFd4IQ4hLDKtyu2t0Myj3RwXqVWry68LfWz
	PUJphz3UzRIFuISw1rUbrp72sMLLGaarHKMmCtR6Os2Y6bPZnR9a+FL1xxOef6ztUQeQ
	i+NQ==
X-Gm-Message-State: AHPjjUjmWXkNE2lLV/lsP7uySR9jy+TWilnMvE1m96vfIOlZieqXSoLv
	egBbwzMDNusRGbVCOpM/I5IItbqUABiZwRrZ8jq/kQ==
X-Google-Smtp-Source: AOwi7QBtIddzTYB1rbkyPtx2QSSa+rJm+AvReD5Ua873JejqAhaj03hpUBqy3u6+M4Cirdvzrvl68sXG1177jsv97bE=
X-Received: by 10.25.23.153 with SMTP id 25mr8356426lfx.189.1505416921838;
	Thu, 14 Sep 2017 12:22:01 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.25.152.142 with HTTP; Thu, 14 Sep 2017 12:22:01 -0700 (PDT)
From: Paul Lagerweij <p.a.lagerweij@gmail.com>
Date: Thu, 14 Sep 2017 21:22:01 +0200
Message-ID: <CALysVxuHzba_hgEKtAY1cZ28Ax+V13O+xBvpQ7w6cJEFcdr=Bw@mail.gmail.com>
Subject: Re: ZFS boot environment patch
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a114064e8dd792805592b305c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4010:c07::22b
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
X-List-Received-Date: Thu, 14 Sep 2017 19:22:08 -0000

--001a114064e8dd792805592b305c
Content-Type: text/plain; charset="UTF-8"

Thanks for answering.

On Wed, Sep 13, 2017 at 11:02:48AM -0400, Konrad Rzeszutek Wilk wrote:
> You seem to be missing an Signed off?

Signed-off-by: Paul Lagerweij <p.a.lagerweij@gmail.com>

I'm quite new with submitting code like this. I asked questions about where
to start at Ubuntu and they sent me here.

> And perhaps an commit description?

So first this makes grub-mkconfig use the bootfs property if set, because
the beadm tool changes that property to change the active boot environment.
Secondly for each kernel this adds bootable ZFS boot environment entries in
the advanced menu of grub.cfg by looking for valid boot environments and if
/boot resides in ZFS it checks if that boot environment has that kernel.

> > +     zfs_active_bootfs="`zpool list -H -o bootfs ${rpool} || true`"
> > +     if [ -n "${zfs_active_bootfs}" ] && [ "${zfs_active_bootfs}" !=
"-" ]
> > && \
> > +        [ `echo ${zfs_active_bootfs} | grep -o '/' | wc -l` -gt 1 ];
then
> > +         zfs_be="1"
> > +         LINUX_ROOT_DEVICE="ZFS=${zfs_active_bootfs}"
> > +     else
> > +         bootfs="`make_system_path_relative_to_its_root / | sed -e
"s,@$,,"`"
> > +         LINUX_ROOT_DEVICE="ZFS=${rpool}${bootfs}"
> > +     fi;;
>
> Did you test this where zpool is not installed?

I did and grub-mkconfig failed long before reaching this, because
grub-probe failed. Apparently grub-probe depends on the zpool command.

On Wed, 13 Sep 2017 at 09:17:42PM +0100, Colin Watson wrote:
> > On Wed, Sep 13, 2017 at 11:02:48AM -0400, Konrad Rzeszutek Wilk wrote:
> > > @@ -62,9 +63,15 @@ case x"$GRUB_FS" in
> > >     fi;;
> > >      xzfs)
> > >     rpool=`${grub_probe} --device ${GRUB_DEVICE} --target=fs_label
> > > 2>/dev/null || true`
> > > -   bootfs="`make_system_path_relative_to_its_root / | sed -e
"s,@$,,"`"
> > > -   LINUX_ROOT_DEVICE="ZFS=${rpool}${bootfs}"
> > > -   ;;
> > > +   zfs_active_bootfs="`zpool list -H -o bootfs ${rpool} || true`"
> >
> > Is zpool usually in /sbin or such? Perhaps a full path?
>
> Full paths are brittle when they refer to something installed by a
> different package.  If you need to do that kind of thing then it's
> usually better to temporarily extend $PATH instead.

Do you mean that grub-mkconfig has its own $PATH and that I should
temporarily change it to the user's $PATH? If so, can the 10_linux script
see the user's $PATH?

--001a114064e8dd792805592b305c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks for answering.<br><br>On Wed, Sep 13, 2017 at 11:02=
:48AM -0400, Konrad Rzeszutek Wilk wrote:<br>&gt; You seem to be missing an=
 Signed off?<br><br>Signed-off-by: Paul Lagerweij &lt;<a href=3D"mailto:p.a=
.lagerweij@gmail.com">p.a.lagerweij@gmail.com</a>&gt;<br><br>I&#39;m quite =
new with submitting code like this. I asked questions about where to start =
at Ubuntu and they sent me here.<br><br>&gt; And perhaps an commit descript=
ion?<br><br>So first this makes grub-mkconfig use the bootfs property if se=
t, because the beadm tool changes that property to change the active boot e=
nvironment. Secondly for each kernel this adds bootable ZFS boot environmen=
t entries in the advanced menu of grub.cfg by looking for valid boot enviro=
nments and if /boot resides in ZFS it checks if that boot environment has t=
hat kernel.<br><br>&gt; &gt; +=C2=A0=C2=A0=C2=A0=C2=A0 zfs_active_bootfs=3D=
&quot;`zpool list -H -o bootfs ${rpool} || true`&quot;<br>&gt; &gt; +=C2=A0=
=C2=A0=C2=A0=C2=A0 if [ -n &quot;${zfs_active_bootfs}&quot; ] &amp;&amp; [ =
&quot;${zfs_active_bootfs}&quot; !=3D &quot;-&quot; ] <br>&gt; &gt; &amp;&a=
mp; \<br>&gt; &gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 [ `echo ${zf=
s_active_bootfs} | grep -o &#39;/&#39; | wc -l` -gt 1 ]; then<br>&gt; &gt; =
+=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 zfs_be=3D&quot;1&quot;<br=
>&gt; &gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 LINUX_ROOT_DEV=
ICE=3D&quot;ZFS=3D${zfs_active_bootfs}&quot;<br>&gt; &gt; +=C2=A0=C2=A0=C2=
=A0=C2=A0 else<br>&gt; &gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 bootfs=3D&quot;`make_system_path_relative_to_its_root / | sed -e &quot;=
s,@$,,&quot;`&quot;<br>&gt; &gt; +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0 LINUX_ROOT_DEVICE=3D&quot;ZFS=3D${rpool}${bootfs}&quot;<br>&gt; &=
gt; +=C2=A0=C2=A0=C2=A0=C2=A0 fi;;<br>&gt;<br>&gt; Did you test this where =
zpool is not installed?<br><br>I did and grub-mkconfig failed long before r=
eaching this, because grub-probe failed. Apparently grub-probe depends on t=
he zpool command.<br><br>On Wed, 13 Sep 2017 at 09:17:42PM +0100, Colin Wat=
son wrote:<br>&gt; &gt; On Wed, Sep 13, 2017 at 11:02:48AM -0400, Konrad Rz=
eszutek Wilk wrote:<br>&gt; &gt; &gt; @@ -62,9 +63,15 @@ case x&quot;$GRUB_=
FS&quot; in<br>&gt; &gt; &gt;=C2=A0=C2=A0=C2=A0=C2=A0 fi;;<br>&gt; &gt; &gt=
;=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 xzfs)<br>&gt; &gt; &gt;=C2=A0=C2=A0=C2=A0=
=C2=A0 rpool=3D`${grub_probe} --device ${GRUB_DEVICE} --target=3Dfs_label <=
br>&gt; &gt; &gt; 2&gt;/dev/null || true`<br>&gt; &gt; &gt; -=C2=A0=C2=A0 b=
ootfs=3D&quot;`make_system_path_relative_to_its_root / | sed -e &quot;s,@$,=
,&quot;`&quot;<br>&gt; &gt; &gt; -=C2=A0=C2=A0 LINUX_ROOT_DEVICE=3D&quot;ZF=
S=3D${rpool}${bootfs}&quot;<br>&gt; &gt; &gt; -=C2=A0=C2=A0 ;;<br>&gt; &gt;=
 &gt; +=C2=A0=C2=A0 zfs_active_bootfs=3D&quot;`zpool list -H -o bootfs ${rp=
ool} || true`&quot;<br>&gt; &gt; <br>&gt; &gt; Is zpool usually in /sbin or=
 such? Perhaps a full path?<br>&gt;<br>&gt; Full paths are brittle when the=
y refer to something installed by a<br>&gt; different package.=C2=A0 If you=
 need to do that kind of thing then it&#39;s<br>&gt; usually better to temp=
orarily extend $PATH instead.<br><br>Do you mean that grub-mkconfig has its=
 own $PATH and that I should temporarily change it to the user&#39;s $PATH?=
 If so, can the 10_linux script see the user&#39;s $PATH?<br></div>

--001a114064e8dd792805592b305c--

