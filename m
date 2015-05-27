Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yxarc-0008Rw-Kr
	for mharc-grub-devel@gnu.org; Wed, 27 May 2015 08:55:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:52791)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1YxarY-0008Q4-GM
	for grub-devel@gnu.org; Wed, 27 May 2015 08:55:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1YxarW-0007O9-TI
	for grub-devel@gnu.org; Wed, 27 May 2015 08:55:12 -0400
Received: from mail-oi0-x233.google.com ([2607:f8b0:4003:c06::233]:34824)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mathieu.tl@gmail.com>) id 1YxarW-0007NZ-NZ
	for grub-devel@gnu.org; Wed, 27 May 2015 08:55:10 -0400
Received: by oihd6 with SMTP id d6so6413082oih.2
	for <grub-devel@gnu.org>; Wed, 27 May 2015 05:55:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=3Q6zks7Khrerc/9Ff7LCgcj+cFLWwtkZU804p3Z9pfQ=;
	b=qNZDWtsRdXn898kChDK0496QBsH4BZTh8VrAVHlM/6NU/MtFDIwVOsdmvtApKCbDWX
	y8MeeX9xw2N4GBIDSKascoAErV65N/abb1SxyNI3295+uE/JGVTv3td/FsZG1y8cgf+Y
	0vntqgmlQr/UnkM2dR6aVwVGqmTZ19L7Vtokh0IZ7fL3TGxcqRxl1/yyEyWDHzmf7oke
	rmln4BfcptNvdukimGBIi6MwB9IKVKmKZ5oYYZcLt0dJoIA54ucD9F5cJUgpV3LCCifD
	bVjTqwUCdKl3IrA7JBR8p8wmrCkAYQ5j/dRfK8BjgWoUqDEriBSqetQgyJIYW8poX93i
	liHw==
MIME-Version: 1.0
X-Received: by 10.182.246.3 with SMTP id xs3mr25800805obc.17.1432731309509;
	Wed, 27 May 2015 05:55:09 -0700 (PDT)
Received: by 10.76.174.8 with HTTP; Wed, 27 May 2015 05:55:09 -0700 (PDT)
In-Reply-To: <20150527070407.05884736@opensuse.site>
References: <1432658768-4225-1-git-send-email-mathieu.trudel-lapierre@canonical.com>
	<20150527070407.05884736@opensuse.site>
Date: Wed, 27 May 2015 08:55:09 -0400
Message-ID: <CACfMzvrSmbNyZHSqTud_U_ejiiBb-GQFXCbhk7ymc4mEbL97dg@mail.gmail.com>
Subject: Re: Set a bootdrive environment variable.
From: Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a11c2f59ec3127505170fc02c
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::233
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
X-List-Received-Date: Wed, 27 May 2015 12:55:15 -0000

--001a11c2f59ec3127505170fc02c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, May 27, 2015 at 12:04 AM, Andrei Borzenkov <arvidjaar@gmail.com>
wrote:

> =D0=92 Tue, 26 May 2015 12:46:07 -0400
> Mathieu Trudel-Lapierre <mathieu.tl@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
> > I've been playing with fixing Ubuntu bug 1097570; trying to debug a
> script we
> > use for the EFI images which detects where to boot from based on the
> location
> > of a .disk/info file.
> >
> > Turns out this mostly works, except for the fact that grub appears to
> always
> > list devices in a specific order, which interferes with the detection i=
f
> more
> > than one device contains that file.
> >
> > I think I can make this work appropriately provided we:
> >   - Use hints for search --file;
> >   - Have some value to pass to --hint=3D designating the boot drive.
> >
>
> If you always want to use the same device GRUB was booted from why do
> you need to search for anything at all?
>

My understanding from why the search was used is that $root may not have
been set for all types of devices (i.e. CDs), and the same built grub
images (for EFI) were used on bootable USB and CDs since they are both
built from a single ISO.

In retrospect, having a properly set $cmdpath (or $grub_bootdev or
whatever), probably makes this unnecessary.


> > Included is a patch that adds a "bootdrive" variable alongside cmdpath;
> which
> > contains just the drive designation for the boot device, to be used as
> such:
> >
> > search --set=3Droot --hint=3D$bootdrive --file .disk/info
> >
> > I'd much appreciate review on that patch :)
> >
>
> You can extract it from $cmdpath using regexp already. In retrospect
> having separate variables for device and path would be more flexible;
> but $drive is not appropriate name as it can refer to network as well.
> Something like $grub_bootdev and $grub_bootpath.
>

That was one of the reasons I wanted review on it, so thanks!

I'm happy to change it to $grub_bootdev or whatever else if we feel having
separate variable for this in indeed a good idea (and I'll add what's
needed to get $grub_bootpath).


Mathieu Trudel-Lapierre <mathieu.tl@gmail.com>
Freenode: cyphermox, Jabber: mathieu.tl@gmail.com
4096R/EE018C93 1967 8F7D 03A1 8F38 732E  FF82 C126 33E1 EE01 8C93

--001a11c2f59ec3127505170fc02c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">On Wed, May 27, 2015 at 12:04 AM, Andrei Borzenkov <span d=
ir=3D"ltr">&lt;<a href=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arv=
idjaar@gmail.com</a>&gt;</span> wrote:<br><div class=3D"gmail_extra"><div c=
lass=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px =
0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">=D0=
=92 Tue, 26 May 2015 12:46:07 -0400<br>
Mathieu Trudel-Lapierre &lt;<a href=3D"mailto:mathieu.tl@gmail.com">mathieu=
.tl@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; I&#39;ve been playing with fixing Ubuntu bug 1097570; trying to debug =
a script we<br>
&gt; use for the EFI images which detects where to boot from based on the l=
ocation<br>
&gt; of a .disk/info file.<br>
&gt;<br>
&gt; Turns out this mostly works, except for the fact that grub appears to =
always<br>
&gt; list devices in a specific order, which interferes with the detection =
if more<br>
&gt; than one device contains that file.<br>
&gt;<br>
&gt; I think I can make this work appropriately provided we:<br>
&gt;=C2=A0 =C2=A0- Use hints for search --file;<br>
&gt;=C2=A0 =C2=A0- Have some value to pass to --hint=3D designating the boo=
t drive.<br>
&gt;<br>
<br>
If you always want to use the same device GRUB was booted from why do<br>
you need to search for anything at all?<br></blockquote><div><br><div>My un=
derstanding from why the search was used is that $root may not
 have been set for all types of devices (i.e. CDs), and the same built=20
grub images (for EFI) were used on bootable USB and CDs since they are=20
both built from a single ISO.<br><br></div>In retrospect, having a properly=
 set $cmdpath (or $grub_bootdev or whatever), probably makes this unnecessa=
ry. <br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex">
&gt; Included is a patch that adds a &quot;bootdrive&quot; variable alongsi=
de cmdpath; which<br>
&gt; contains just the drive designation for the boot device, to be used as=
 such:<br>
&gt;<br>
&gt; search --set=3Droot --hint=3D$bootdrive --file .disk/info<br>
&gt;<br>
&gt; I&#39;d much appreciate review on that patch :)<br>
&gt;<br>
<br>
You can extract it from $cmdpath using regexp already. In retrospect<br>
having separate variables for device and path would be more flexible;<br>
but $drive is not appropriate name as it can refer to network as well.<br>
Something like $grub_bootdev and $grub_bootpath.<br>
</blockquote></div><br><div class=3D"gmail_extra">That was one of the reaso=
ns I wanted review on it, so thanks!<br><br></div>I&#39;m
 happy to change it to $grub_bootdev or whatever else if we feel having=20
separate variable for this in indeed a good idea (and I&#39;ll add what&#39=
;s=20
needed to get $grub_bootpath).<br><br><br clear=3D"all"><div><div class=3D"=
gmail_signature">Mathieu Trudel-Lapierre &lt;<a href=3D"http://mathieu.tl" =
target=3D"_blank">mathieu.tl</a>@<a href=3D"http://gmail.com" target=3D"_bl=
ank">gmail.com</a>&gt;<br>Freenode: cyphermox, Jabber: <a href=3D"http://ma=
thieu.tl" target=3D"_blank">mathieu.tl</a>@<a href=3D"http://gmail.com" tar=
get=3D"_blank">gmail.com</a><br>4096R/EE018C93 1967 8F7D 03A1 8F38 732E =C2=
=A0FF82 C126 33E1 EE01 8C93</div></div>
</div></div>

--001a11c2f59ec3127505170fc02c--

