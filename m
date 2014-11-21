Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XroHN-0006D2-9J
	for mharc-grub-devel@gnu.org; Fri, 21 Nov 2014 08:29:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38238)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rao.subba.venkata@gmail.com>) id 1XroHK-0006Cv-QP
	for grub-devel@gnu.org; Fri, 21 Nov 2014 08:29:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rao.subba.venkata@gmail.com>) id 1XroHH-0004yS-R8
	for grub-devel@gnu.org; Fri, 21 Nov 2014 08:29:38 -0500
Received: from mail-qa0-x236.google.com ([2607:f8b0:400d:c00::236]:35947)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rao.subba.venkata@gmail.com>) id 1XroHH-0004yL-L9
	for grub-devel@gnu.org; Fri, 21 Nov 2014 08:29:35 -0500
Received: by mail-qa0-f54.google.com with SMTP id i13so3463743qae.27
	for <grub-devel@gnu.org>; Fri, 21 Nov 2014 05:29:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=P5umpZ/JPu7+2lF1ROx8ahQc9bwDavzZXqY/ba7YYeU=;
	b=0CaY/8IYhl6NetgacQZca+nhcR/zOpcG1I5vRXJ2jULWpexwrasV1ul2hSN+MmxRO/
	gg9D2bOI5IGPdHoVmj1h8Y9E8MuPN5hVqUIkZCYSE0rLUdm+zT7xrMNB/90VcMAjm3sH
	qaN+mWLmIlY4nLK8EUujk3qFD+7TU/TmaGKWaMbQ+f5KrIsbBAOV/jq3BNE3DmUsrH28
	RepVRw1HU8rWpAvAH99Nu9YHvk15pNQZ+zTF8rLeOz2FdHqR5F8miwsSkyj1eGMILzAp
	0joNY3Pb5bJ651xIzua2jmtSvkZt6ww5eMFnYyzzHlXLnR44Le1BDuleW3mP3PSSUrDn
	q20A==
MIME-Version: 1.0
X-Received: by 10.140.104.236 with SMTP id a99mr6491335qgf.56.1416576575133;
	Fri, 21 Nov 2014 05:29:35 -0800 (PST)
Received: by 10.140.89.133 with HTTP; Fri, 21 Nov 2014 05:29:35 -0800 (PST)
In-Reply-To: <20141120202316.5afdeaab@opensuse.site>
References: <loom.20141118T114635-457@post.gmane.org>
	<20141119061654.3de675c8@opensuse.site>
	<CAFQyPcp7XO+Vs+fO-oYSPjvdHdTiB=oj8GCGbOLxmf6vs7YZGA@mail.gmail.com>
	<CAFQyPcqOS+tRaDqvGS9FEa10vXFZYJmfQXXsc7fUmibT3DbFzQ@mail.gmail.com>
	<20141120202316.5afdeaab@opensuse.site>
Date: Fri, 21 Nov 2014 18:59:35 +0530
Message-ID: <CAFQyPcoecL-L1m46-WZVB1kbsyZ5fed+_aWZjUbPVYK-a7waTA@mail.gmail.com>
Subject: Re: Switching to another boot device on failure
From: Venkata Subbarao <rao.subba.venkata@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a1134f6e68edf8105085e6fa9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::236
Cc: grub-devel@gnu.org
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
X-List-Received-Date: Fri, 21 Nov 2014 13:29:40 -0000

--001a1134f6e68edf8105085e6fa9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I purposefully modified grub.cfg and changed the UUID in the line starts
with "linux /boot/vmlinuz...... root=3DUUID=3DXXXX"
Ended up in the (initramfs) prompt because such partition is not present.
Hence, I was thinking of checking CRC.

Thanks and Regards,
Subbarao

On Thu, Nov 20, 2014 at 10:53 PM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> =D0=92 Thu, 20 Nov 2014 19:08:10 +0530
> Venkata Subbarao <rao.subba.venkata@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
> > Once again Thank you Andrei.
> > Modified the grub source and added grub_exit (). After this BIOS booted
> > from next device.
> >
> > I am now working on a solution where if the UUID present in the grub.cf=
g
> > goes bad.
> > One way I am thinking is to check the CRC of the grub.cfg and other ima=
ge
> > files required for booting. This may be bit lengthy.
> > Let me know if you have suggestions.
> >
>
> grub supports automatic signature verification for files; in case of
> mismatch file open fails. Does it help?
>
> > Thanks,
> > Subbarao
> >
> > On Wed, Nov 19, 2014 at 8:57 AM, Venkata Subbarao <
> > rao.subba.venkata@gmail.com> wrote:
> >
> > > Thank you very much Andrei.
> > > I will try out this and update.
> > >
> > >
> > > - Subbarao
> > >
> > > On Wed, Nov 19, 2014 at 8:46 AM, Andrei Borzenkov <arvidjaar@gmail.co=
m
> >
> > > wrote:
> > >
> > >> =D0=92 Tue, 18 Nov 2014 10:51:00 +0000 (UTC)
> > >> Venkata Subbarao <rao.subba.venkata@gmail.com> =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
> > >>
> > >> > Hi All,
> > >> >
> > >> > I am working on a task on XUbuntu OS in which due to any reason if
> > >> booting
> > >> > fails I would like to switch to another boot device by zeroing the
> MBR
> > >> of
> > >> > current boot disk. Is this possible ?
> > >> >
> > >> > For example instead of showing following prompt, I would like to
> zero
> > >> out
> > >> > the MBR so that the BIOS can select next boot device upon reset.
> > >> >
> > >> > error: no such partition
> > >> > grub rescue>
> > >> >
> > >>
> > >> grub supports only very limited and controlled ways to write to
> > >> device/file. Doing something like this in unattended manner is
> probably
> > >> way too dangerous.
> > >>
> > >> What would be possible is to optionally exit grub (after timeout) in
> > >> this case; then BIOS should proceed to next boot device.
> > >>
> > >
> > >
>
>

--001a1134f6e68edf8105085e6fa9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I purposefully modified grub.cfg and changed the UUID in t=
he line starts with &quot;linux /boot/vmlinuz...... root=3DUUID=3DXXXX&quot=
;<div>Ended up in the (initramfs) prompt because such partition is not pres=
ent. Hence, I was thinking of checking CRC.</div><div><br></div><div>Thanks=
 and Regards,</div><div>Subbarao</div></div><div class=3D"gmail_extra"><br>=
<div class=3D"gmail_quote">On Thu, Nov 20, 2014 at 10:53 PM, Andrei Borzenk=
ov <span dir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_=
blank">arvidjaar@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">=D0=92 Thu, 20 Nov 2014 19:08:10 +0530<br>
Venkata Subbarao &lt;<a href=3D"mailto:rao.subba.venkata@gmail.com">rao.sub=
ba.venkata@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<span class=3D""><br>
&gt; Once again Thank you Andrei.<br>
&gt; Modified the grub source and added grub_exit (). After this BIOS boote=
d<br>
&gt; from next device.<br>
&gt;<br>
&gt; I am now working on a solution where if the UUID present in the grub.c=
fg<br>
&gt; goes bad.<br>
&gt; One way I am thinking is to check the CRC of the grub.cfg and other im=
age<br>
&gt; files required for booting. This may be bit lengthy.<br>
&gt; Let me know if you have suggestions.<br>
&gt;<br>
<br>
</span>grub supports automatic signature verification for files; in case of=
<br>
mismatch file open fails. Does it help?<br>
<div class=3D"HOEnZb"><div class=3D"h5"><br>
&gt; Thanks,<br>
&gt; Subbarao<br>
&gt;<br>
&gt; On Wed, Nov 19, 2014 at 8:57 AM, Venkata Subbarao &lt;<br>
&gt; <a href=3D"mailto:rao.subba.venkata@gmail.com">rao.subba.venkata@gmail=
.com</a>&gt; wrote:<br>
&gt;<br>
&gt; &gt; Thank you very much Andrei.<br>
&gt; &gt; I will try out this and update.<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; - Subbarao<br>
&gt; &gt;<br>
&gt; &gt; On Wed, Nov 19, 2014 at 8:46 AM, Andrei Borzenkov &lt;<a href=3D"=
mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt;<br>
&gt; &gt; wrote:<br>
&gt; &gt;<br>
&gt; &gt;&gt; =D0=92 Tue, 18 Nov 2014 10:51:00 +0000 (UTC)<br>
&gt; &gt;&gt; Venkata Subbarao &lt;<a href=3D"mailto:rao.subba.venkata@gmai=
l.com">rao.subba.venkata@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<=
br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; &gt; Hi All,<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; I am working on a task on XUbuntu OS in which due to any=
 reason if<br>
&gt; &gt;&gt; booting<br>
&gt; &gt;&gt; &gt; fails I would like to switch to another boot device by z=
eroing the MBR<br>
&gt; &gt;&gt; of<br>
&gt; &gt;&gt; &gt; current boot disk. Is this possible ?<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; For example instead of showing following prompt, I would=
 like to zero<br>
&gt; &gt;&gt; out<br>
&gt; &gt;&gt; &gt; the MBR so that the BIOS can select next boot device upo=
n reset.<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt; &gt; error: no such partition<br>
&gt; &gt;&gt; &gt; grub rescue&gt;<br>
&gt; &gt;&gt; &gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; grub supports only very limited and controlled ways to write =
to<br>
&gt; &gt;&gt; device/file. Doing something like this in unattended manner i=
s probably<br>
&gt; &gt;&gt; way too dangerous.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; What would be possible is to optionally exit grub (after time=
out) in<br>
&gt; &gt;&gt; this case; then BIOS should proceed to next boot device.<br>
&gt; &gt;&gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
<br>
</div></div></blockquote></div><br></div>

--001a1134f6e68edf8105085e6fa9--

