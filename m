Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciPuO-0007Ql-Hx
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 13:20:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55476)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciPuL-0007JZ-2y
	for grub-devel@gnu.org; Mon, 27 Feb 2017 13:20:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ciPuJ-0006iD-No
	for grub-devel@gnu.org; Mon, 27 Feb 2017 13:20:25 -0500
Received: from mail-ua0-x233.google.com ([2607:f8b0:400c:c08::233]:33226)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ciPuJ-0006hI-Gp
	for grub-devel@gnu.org; Mon, 27 Feb 2017 13:20:23 -0500
Received: by mail-ua0-x233.google.com with SMTP id e4so31655258uae.0
	for <grub-devel@gnu.org>; Mon, 27 Feb 2017 10:20:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=dq961Q0ffBBe0/Ix0tobQ9A52VSWr+Qz7xctrducy/g=;
	b=kURPYut5D/ZoOGLIgS8XBvsOajJZTPQp44LOrHEkCOy1pTt6cmhyDc5Vyx8CJ8Ui6I
	AcjjfgUipgZ3uPOKg/3Lusow9EHCrOKk/ewoFOAJtMELd/NOkq4YV4ECUHjdQJHrZuGt
	gAWqyuVdSX+9xvzGJV0H9joZIKddKEipYwitjt9QDc7FatGQcoFN+oqyoeewB6jHpSMh
	H3ePVb/nViUZuwWA5MBY6TroXRUSE1/JjZ7zt7jcvqxG8YddbPuFN/He7Tt2Hu+K7dZr
	82+laJDqT/FARppl8nnJpJvfmnFRQKTRKSXbxqRRq8qqaugkZJ7wb8ikMRudSqEr3ZAd
	p66g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=dq961Q0ffBBe0/Ix0tobQ9A52VSWr+Qz7xctrducy/g=;
	b=CgRQxoQ6Rlt4zQ8PIxjw8kVgnhfT/uEjA3DMefKPnHEJGMpdnKuuJY1jaMFGH4HHyC
	2Hvd1ViNXTXh104NxMwD8+VpveCPnrGtXkHyPm+AE3R4EvokUVH9DxelFfwHT3tTGD04
	Pqj2T6izWK7e2RePj1pjB61AJUUTX3BESXGzcFvYTsjYFEk+0lyi3v40yfLaMZ07RgZd
	2U5dJ5q+NrQ2aFXSZ7UkujE4WXiYwcBbNPyx5I1EpeqxruUJH/+oLqUGay3Mrj3Isq/I
	prVfJu6s1a+wbbYLN/4FR3Yr01yXw9LNzzOKoAwok/6wGABd572WbIflxQ/0Y0QEd3Zm
	YesA==
X-Gm-Message-State: AMke39k+JcmtjHauOqMShVdV+lsauLUl1wloVfcOiBSn+Xo0CPx9EcqPaKCorH5vRIyG/yQ4tXwORq8px2qwaQ==
X-Received: by 10.176.90.147 with SMTP id w19mr8498631uae.0.1488219622667;
	Mon, 27 Feb 2017 10:20:22 -0800 (PST)
MIME-Version: 1.0
References: <20170214180035.3461-1-skenton@ou.edu>
	<CAEaD8JOz3M_6iFog5XD21xG4eaB6G8qVeUpMf_XRitWmADP+zA@mail.gmail.com>
	<fbdd45a9-e7e1-70c6-b64c-6579c0c537f1@gmail.com>
	<CAEaD8JOkEC1_Y+BBcBBUS36uJcfFVDQZPU7KYZxKvVOJd5BkxQ@mail.gmail.com>
	<b887abcb-aaa5-f524-cf9a-fb5c9fdd88b9@gmail.com>
	<CAEaD8JOC7fSLOtbKo+2LpPj_3qe0nY-MT7eZu367bh=0P=2U7w@mail.gmail.com>
	<2e48f17a-20d7-c9cb-2300-1bc5fec88f12@gmail.com>
In-Reply-To: <2e48f17a-20d7-c9cb-2300-1bc5fec88f12@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Feb 2017 18:20:11 +0000
Message-ID: <CAEaD8JM0_Knt03i2E25qTs5Npc1KXDnhso_3cpPXxANKjPn0Lw@mail.gmail.com>
Subject: Re: [PATCH 1/1] add --partuuid to probe
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f403045f8a20f4fa6405498721fe
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::233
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
X-List-Received-Date: Mon, 27 Feb 2017 18:20:26 -0000

--f403045f8a20f4fa6405498721fe
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, Feb 27, 2017, 09:55 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 27.02.2017 03:37, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> ...
> >>>>> This is not NT-style. NT uses partition offset. Who uses this forma=
t?
> >> Are
> >>>>
> >>>> This is used by util-linux and Linux kernel.
> >>>>
> >>>>
> >>>>  *      6) PARTUUID=3D00112233-4455-6677-8899-AABBCCDDEEFF represent=
ing
> >> the
> >>>>  *         unique id of a partition if the partition table provides
> it.
> >>>>  *         The UUID may be either an EFI/GPT UUID, or refer to an
> MSDOS
> >>>>  *         partition using the format SSSSSSSS-PP, where SSSSSSSS is=
 a
> >>>> zero-
> >>>>  *         filled hex representation of the 32-bit "NT disk
> signature",
> >>>> and PP
> >>>>  *         is a zero-filled hex representation of the 1-based
> partition
> >>>> number.
> >>>>
> >>>>> you sure that partition numbers are synced with user? Even in
> presence
> >> of
> >>>>> Solaris and bsd partitions.
> >>>>>
> >>>>
> >>>> It is not clear what we should return for nested partition. I'm not
> sure
> >>>> whether linux kernel scans nested partitions at all in which case we
> >>>> probably should follow the suite and assign PARTUUID to top-level
> >>>> partitions only.
> >>>>
> >>> Linux scans nested partitions and it uses though numeration in
> dev/sdaX,
> >> in
> >>> some cases shifting numbering of normal partitions. In those cases gr=
ub
> >> and
> >>> Linux numeration get out of sync
> >>>
> >>
> >> Can you provide example?
> >
> > Bsd and Solaris partitions. I remember we had problem with numbering of
> > those.
> >
>
> Linux ignores nested BSD partitions (just tested). There are no special
> files created. Of course someone needs to test what happens under
> *BSD/Solaris in this case.
>
Kpartx or normal sdX? Is bsd-partition support enabled in kernel build?

>
> I never liked idea of artificial partition GUIDs for MBR, but as long as
> only Linux is using them and we are consistent with its usage - so be it.
>
> >> I tried to create nested partition table, but
> >> Linux will not display it (actually attempt to "blockdev --rereadpt
> >> /dev/vda5" fails with "Invalid argument").
> >>
> >>         if (!disk_part_scan_enabled(disk) || bdev !=3D bdev->bd_contai=
ns)
> >>                 return -EINVAL;
> >>
> >> Where bdev->bd_contains points to containing device for partition and =
to
> >> itself for the whole disk.
> >>
> >> As util-linux does not scan partition table itself, it does show these
> >> nested partitions either.
> >>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045f8a20f4fa6405498721fe
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, Feb 27, 2017, 0=
9:55 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">27.02.20=
17 03:37, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br class=3D"gmail_msg">
...<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; This is not NT-style. NT uses partition offset. Who us=
es this format?<br class=3D"gmail_msg">
&gt;&gt; Are<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; This is used by util-linux and Linux kernel.<br class=3D"g=
mail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 6) PARTUUID=3D00112233-4455-66=
77-8899-AABBCCDDEEFF representing<br class=3D"gmail_msg">
&gt;&gt; the<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unique id of a pa=
rtition if the partition table provides it.<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0The UUID may be e=
ither an EFI/GPT UUID, or refer to an MSDOS<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partition using t=
he format SSSSSSSS-PP, where SSSSSSSS is a<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; zero-<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filled hex repres=
entation of the 32-bit &quot;NT disk signature&quot;,<br class=3D"gmail_msg=
">
&gt;&gt;&gt;&gt; and PP<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is a zero-filled =
hex representation of the 1-based partition<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; number.<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; you sure that partition numbers are synced with user? =
Even in presence<br class=3D"gmail_msg">
&gt;&gt; of<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt; Solaris and bsd partitions.<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; It is not clear what we should return for nested partition=
. I&#39;m not sure<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; whether linux kernel scans nested partitions at all in whi=
ch case we<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; probably should follow the suite and assign PARTUUID to to=
p-level<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; partitions only.<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; Linux scans nested partitions and it uses though numeration in=
 dev/sdaX,<br class=3D"gmail_msg">
&gt;&gt; in<br class=3D"gmail_msg">
&gt;&gt;&gt; some cases shifting numbering of normal partitions. In those c=
ases grub<br class=3D"gmail_msg">
&gt;&gt; and<br class=3D"gmail_msg">
&gt;&gt;&gt; Linux numeration get out of sync<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Can you provide example?<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; Bsd and Solaris partitions. I remember we had problem with numbering o=
f<br class=3D"gmail_msg">
&gt; those.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Linux ignores nested BSD partitions (just tested). There are no special<br =
class=3D"gmail_msg">
files created. Of course someone needs to test what happens under<br class=
=3D"gmail_msg">
*BSD/Solaris in this case.<br class=3D"gmail_msg"></blockquote></div><div>K=
partx or normal sdX? Is bsd-partition support enabled in kernel build?</div=
><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br class=3D"gmail_msg">
I never liked idea of artificial partition GUIDs for MBR, but as long as<br=
 class=3D"gmail_msg">
only Linux is using them and we are consistent with its usage - so be it.<b=
r class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt;&gt; I tried to create nested partition table, but<br class=3D"gmail_ms=
g">
&gt;&gt; Linux will not display it (actually attempt to &quot;blockdev --re=
readpt<br class=3D"gmail_msg">
&gt;&gt; /dev/vda5&quot; fails with &quot;Invalid argument&quot;).<br class=
=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!disk_part_scan_enabled(disk)=
 || bdev !=3D bdev-&gt;bd_contains)<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0retur=
n -EINVAL;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Where bdev-&gt;bd_contains points to containing device for partiti=
on and to<br class=3D"gmail_msg">
&gt;&gt; itself for the whole disk.<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; As util-linux does not scan partition table itself, it does show t=
hese<br class=3D"gmail_msg">
&gt;&gt; nested partitions either.<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--f403045f8a20f4fa6405498721fe--

