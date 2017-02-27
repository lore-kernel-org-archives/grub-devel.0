Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ci9KG-0002E3-HF
	for mharc-grub-devel@gnu.org; Sun, 26 Feb 2017 19:38:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50938)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9KD-0002Dk-Iz
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:38:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ci9KB-000418-U8
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:38:01 -0500
Received: from mail-ua0-x241.google.com ([2607:f8b0:400c:c08::241]:36652)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ci9KB-000414-O4
	for grub-devel@gnu.org; Sun, 26 Feb 2017 19:37:59 -0500
Received: by mail-ua0-x241.google.com with SMTP id j56so5647726uaa.3
	for <grub-devel@gnu.org>; Sun, 26 Feb 2017 16:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=5KIg7M5SD5tqPc594d5b3SvjGzggfD6NbZODbhH0foI=;
	b=UqtB9pnUcbfwFKbiwOWeUn0WKJDTbMZqe3qsS8UAiIMXFx6I/z6BoNE5cN7HZ8LmIW
	vwygdXJT741Qz4jUnur/9If3KdZGTHSSctM6G895RYfh8WqPbUn0Ye/TlKhWUR7gv50I
	DyrW5duoeadfVTBHdrSN56BEX9HdHng200NQekJdddj8DgyaGlAO/hghMy8qen9k+mxu
	w37GFlE3ldOWw22g4SEdBWERV+EB/g9Qqtd8/sqWq74QCoUgOLBt5GkrPaUOcqMxMwj5
	yASMktgW/9ejomkWsusOj/2MZP3RhhOWeTFLLKCbzgYwBUNEf0ydfuXopL1LyAMyDS9a
	MAqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=5KIg7M5SD5tqPc594d5b3SvjGzggfD6NbZODbhH0foI=;
	b=W4yDpb6OrJHmrfneuv0JEz+MUl0jQ+IYOdRGGcaIa1rJ/O+QrQ0IaqaPyCxyLguL8U
	aIKqiV8yRX+/gWEVhOS91vHl4O3iWovK8gHEeMHkP0DSnnW8KhCPeh2OQeKdGsgssozR
	XDrS2EuOD3+UMXPSwZNXLdaNlNaPJqAklmDSn5MuGgUj31aQo7fMx2UpnS23G8dv6p62
	is91NWiqpvNTJwNPbB2P/vc57wi4b8/9Rj56FfNV+xjk/ETUUPs9t/itjdmkuKE7Cs83
	Xjj1LN/zIhPWmccFp7/JE1m4E4CmDfW58//0kb6ubRo9Fi0VXg+UefVfpGaq2KndJD9D
	Np7A==
X-Gm-Message-State: AMke39n4EEwz2My2sc/enMXbgXueE8MeJenvoysuvfOCPy41Y4AnjgFO/3W2xC8A4cPbXKgScCGJUmqFSV87Lg==
X-Received: by 10.159.48.218 with SMTP id k26mr4921045uab.134.1488155879073;
	Sun, 26 Feb 2017 16:37:59 -0800 (PST)
MIME-Version: 1.0
References: <20170214180035.3461-1-skenton@ou.edu>
	<CAEaD8JOz3M_6iFog5XD21xG4eaB6G8qVeUpMf_XRitWmADP+zA@mail.gmail.com>
	<fbdd45a9-e7e1-70c6-b64c-6579c0c537f1@gmail.com>
	<CAEaD8JOkEC1_Y+BBcBBUS36uJcfFVDQZPU7KYZxKvVOJd5BkxQ@mail.gmail.com>
	<b887abcb-aaa5-f524-cf9a-fb5c9fdd88b9@gmail.com>
In-Reply-To: <b887abcb-aaa5-f524-cf9a-fb5c9fdd88b9@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 27 Feb 2017 00:37:48 +0000
Message-ID: <CAEaD8JOC7fSLOtbKo+2LpPj_3qe0nY-MT7eZu367bh=0P=2U7w@mail.gmail.com>
Subject: Re: [PATCH 1/1] add --partuuid to probe
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steve Kenton <skenton@ou.edu>
Content-Type: multipart/alternative; boundary=f403045dc5fa8af9120549784a4b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::241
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
X-List-Received-Date: Mon, 27 Feb 2017 00:38:03 -0000

--f403045dc5fa8af9120549784a4b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Sat, Feb 18, 2017, 22:13 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 15.02.2017 20:25, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > On Wed, Feb 15, 2017, 17:27 Andrei Borzenkov <arvidjaar@gmail.com>
> wrote:
> >
> >> 15.02.2017 13:56, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
> >>> On Tue, Feb 14, 2017, 19:01 Steve Kenton <skenton@ou.edu> wrote:
> >>>
> >>>> Support both EFI and NT Disk Signature for passing to kernel as
> >>>> root=3DPARTUUID=3D$val
> >>>>
> >>>> Signed-off-by: Steve Kenton <skenton@ou.edu>
> >>>> ---
> >>>> It's been six months so I thought I'd resend this so it does not get
> >> lost
> >>>> in case I get hit by a meteor or something before the next release
> >>>>
> >>>>  grub-core/commands/probe.c | 53
> >>>> ++++++++++++++++++++++++++++++++++++++++++++++
> >>>>  1 file changed, 53 insertions(+)
> >>>>
> >>>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> >>>> index cf2793e..3afc8b8 100644
> >>>> --- a/grub-core/commands/probe.c
> >>>> +++ b/grub-core/commands/probe.c
> >>>> @@ -45,6 +45,7 @@ static const struct grub_arg_option options[] =3D
> >>>>      {"fs",             'f', 0, N_("Determine filesystem type."), 0,
> 0},
> >>>>      {"fs-uuid",                'u', 0, N_("Determine filesystem
> >> UUID."),
> >>>> 0, 0},
> >>>>      {"label",          'l', 0, N_("Determine filesystem label."), 0=
,
> >> 0},
> >>>> +    {"partuuid",       'g', 0, N_("Determine partition GUID/UUID.")=
,
> 0,
> >>>> 0}, /* GUID but Linux kernel calls it "PARTUUID" */
> >>>>
> >>> I like how it generalizes.
> >>>
> >>>>      {0, 0, 0, 0, 0, 0}
> >>>>    };
> >>>>
> >>>> @@ -154,6 +155,58 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int
> >> argc,
> >>>> char **args)
> >>>>        grub_device_close (dev);
> >>>>        return GRUB_ERR_NONE;
> >>>>      }
> >>>> +  if (state[6].set)
> >>>> +    {
> >>>> +      char *partuuid =3D NULL; /* NULL to silence a spurious GCC
> warning
> >> */
> >>>> +      grub_uint8_t diskbuf[16];
> >>>> +      if (dev->disk && dev->disk->partition)
> >>>> +       {
> >>>> +         grub_partition_t p =3D dev->disk->partition;
> >>>> +         if (!grub_strcmp (p->partmap->name, "msdos"))
> >>>>
> >>> Please use =3D=3D 0 rather than !
> >>>
> >>>> +           {
> >>>> +             const int diskid_offset =3D 440; /* location in MBR */
> >>>>
> >>> Please get this from a common header rather than hard coding. I think
> we
> >>> have it in msdos.h
> >>>
> >>>> +             dev->disk->partition =3D p->parent;
> >>>> +             /* little-endian 4-byte NT disk signature */
> >>>> +             err =3D grub_disk_read (dev->disk, 0, diskid_offset, 4=
,
> >>>> diskbuf);
> >>>> +             dev->disk->partition =3D p;
> >>>> +             if (err)
> >>>> +               return grub_errno;
> >>>> +             partuuid =3D grub_xasprintf ("%02x%02x%02x%02x-%02x",
> >>>> +                                        diskbuf[3], diskbuf[2],
> >>>> diskbuf[1], diskbuf[0],
> >>>> +                                        p->number + 1); /* one base=
d
> >>>> partition number */
> >>>>
> >>> This is not NT-style. NT uses partition offset. Who uses this format?
> Are
> >>
> >> This is used by util-linux and Linux kernel.
> >>
> >>
> >>  *      6) PARTUUID=3D00112233-4455-6677-8899-AABBCCDDEEFF representin=
g
> the
> >>  *         unique id of a partition if the partition table provides it=
.
> >>  *         The UUID may be either an EFI/GPT UUID, or refer to an MSDO=
S
> >>  *         partition using the format SSSSSSSS-PP, where SSSSSSSS is a
> >> zero-
> >>  *         filled hex representation of the 32-bit "NT disk signature"=
,
> >> and PP
> >>  *         is a zero-filled hex representation of the 1-based partitio=
n
> >> number.
> >>
> >>> you sure that partition numbers are synced with user? Even in presenc=
e
> of
> >>> Solaris and bsd partitions.
> >>>
> >>
> >> It is not clear what we should return for nested partition. I'm not su=
re
> >> whether linux kernel scans nested partitions at all in which case we
> >> probably should follow the suite and assign PARTUUID to top-level
> >> partitions only.
> >>
> > Linux scans nested partitions and it uses though numeration in dev/sdaX=
,
> in
> > some cases shifting numbering of normal partitions. In those cases grub
> and
> > Linux numeration get out of sync
> >
>
> Can you provide example?

Bsd and Solaris partitions. I remember we had problem with numbering of
those.

> I tried to create nested partition table, but
> Linux will not display it (actually attempt to "blockdev --rereadpt
> /dev/vda5" fails with "Invalid argument").
>
>         if (!disk_part_scan_enabled(disk) || bdev !=3D bdev->bd_contains)
>                 return -EINVAL;
>
> Where bdev->bd_contains points to containing device for partition and to
> itself for the whole disk.
>
> As util-linux does not scan partition table itself, it does show these
> nested partitions either.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f403045dc5fa8af9120549784a4b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Feb 18, 2017, 2=
2:13 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">15.02.20=
17 20:25, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br class=3D"gmail_msg">
&gt; On Wed, Feb 15, 2017, 17:27 Andrei Borzenkov &lt;<a href=3D"mailto:arv=
idjaar@gmail.com" class=3D"gmail_msg" target=3D"_blank">arvidjaar@gmail.com=
</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; 15.02.2017 13:56, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:<br class=3D"gmail_msg">
&gt;&gt;&gt; On Tue, Feb 14, 2017, 19:01 Steve Kenton &lt;<a href=3D"mailto=
:skenton@ou.edu" class=3D"gmail_msg" target=3D"_blank">skenton@ou.edu</a>&g=
t; wrote:<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; Support both EFI and NT Disk Signature for passing to kern=
el as<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; root=3DPARTUUID=3D$val<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; Signed-off-by: Steve Kenton &lt;<a href=3D"mailto:skenton@=
ou.edu" class=3D"gmail_msg" target=3D"_blank">skenton@ou.edu</a>&gt;<br cla=
ss=3D"gmail_msg">
&gt;&gt;&gt;&gt; ---<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; It&#39;s been six months so I thought I&#39;d resend this =
so it does not get<br class=3D"gmail_msg">
&gt;&gt; lost<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; in case I get hit by a meteor or something before the next=
 release<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 grub-core/commands/probe.c | 53<br class=3D"gmail_ms=
g">
&gt;&gt;&gt;&gt; ++++++++++++++++++++++++++++++++++++++++++++++<br class=3D=
"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 1 file changed, 53 insertions(+)<br class=3D"gmail_m=
sg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; diff --git a/grub-core/commands/probe.c b/grub-core/comman=
ds/probe.c<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; index cf2793e..3afc8b8 100644<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; --- a/grub-core/commands/probe.c<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +++ b/grub-core/commands/probe.c<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; @@ -45,6 +45,7 @@ static const struct grub_arg_option opti=
ons[] =3D<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;fs&quot;,=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;f&#39;, 0, N_(&quot;Determine filesystem ty=
pe.&quot;), 0, 0},<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;fs-uuid&quot;,=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;u&#39;, 0, N_(&quot;Determine f=
ilesystem<br class=3D"gmail_msg">
&gt;&gt; UUID.&quot;),<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; 0, 0},<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;label&quot;,=C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &#39;l&#39;, 0, N_(&quot;Determine filesystem label.&quot=
;), 0,<br class=3D"gmail_msg">
&gt;&gt; 0},<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 {&quot;partuuid&quot;,=C2=A0 =C2=A0 =C2=A0 =
=C2=A0&#39;g&#39;, 0, N_(&quot;Determine partition GUID/UUID.&quot;), 0,<br=
 class=3D"gmail_msg">
&gt;&gt;&gt;&gt; 0}, /* GUID but Linux kernel calls it &quot;PARTUUID&quot;=
 */<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; I like how it generalizes.<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {0, 0, 0, 0, 0, 0}<br class=3D"gmail_m=
sg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 };<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; @@ -154,6 +155,58 @@ grub_cmd_probe (grub_extcmd_context_t=
 ctxt, int<br class=3D"gmail_msg">
&gt;&gt; argc,<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; char **args)<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br cla=
ss=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br class=
=3D"gmail_msg">
&gt;&gt;&gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 if (state[6].set)<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 {<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 char *partuuid =3D NULL; /* NULL to =
silence a spurious GCC warning<br class=3D"gmail_msg">
&gt;&gt; */<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint8_t diskbuf[16];<br class=
=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp; dev-&gt;=
disk-&gt;partition)<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_partition_t p =3D =
dev-&gt;disk-&gt;partition;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!grub_strcmp (p-&gt=
;partmap-&gt;name, &quot;msdos&quot;))<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; Please use =3D=3D 0 rather than !<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gm=
ail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const int=
 diskid_offset =3D 440; /* location in MBR */<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; Please get this from a common header rather than hard coding. =
I think we<br class=3D"gmail_msg">
&gt;&gt;&gt; have it in msdos.h<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;d=
isk-&gt;partition =3D p-&gt;parent;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* little=
-endian 4-byte NT disk signature */<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D g=
rub_disk_read (dev-&gt;disk, 0, diskid_offset, 4,<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; diskbuf);<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;d=
isk-&gt;partition =3D p;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<=
br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0re=
turn grub_errno;<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partuuid =
=3D grub_xasprintf (&quot;%02x%02x%02x%02x-%02x&quot;,<br class=3D"gmail_ms=
g">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 diskbuf[3], diskbuf[2],<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; diskbuf[1], diskbuf[0],<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 p-&gt;number + 1); /* one based<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt; partition number */<br class=3D"gmail_msg">
&gt;&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; This is not NT-style. NT uses partition offset. Who uses this =
format? Are<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; This is used by util-linux and Linux kernel.<br class=3D"gmail_msg=
">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 6) PARTUUID=3D00112233-4455-6677-8899-=
AABBCCDDEEFF representing the<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unique id of a partition =
if the partition table provides it.<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0The UUID may be either an=
 EFI/GPT UUID, or refer to an MSDOS<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partition using the forma=
t SSSSSSSS-PP, where SSSSSSSS is a<br class=3D"gmail_msg">
&gt;&gt; zero-<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filled hex representation=
 of the 32-bit &quot;NT disk signature&quot;,<br class=3D"gmail_msg">
&gt;&gt; and PP<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 *=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is a zero-filled hex repr=
esentation of the 1-based partition<br class=3D"gmail_msg">
&gt;&gt; number.<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;&gt; you sure that partition numbers are synced with user? Even in =
presence of<br class=3D"gmail_msg">
&gt;&gt;&gt; Solaris and bsd partitions.<br class=3D"gmail_msg">
&gt;&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; It is not clear what we should return for nested partition. I&#39;=
m not sure<br class=3D"gmail_msg">
&gt;&gt; whether linux kernel scans nested partitions at all in which case =
we<br class=3D"gmail_msg">
&gt;&gt; probably should follow the suite and assign PARTUUID to top-level<=
br class=3D"gmail_msg">
&gt;&gt; partitions only.<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; Linux scans nested partitions and it uses though numeration in dev/sda=
X, in<br class=3D"gmail_msg">
&gt; some cases shifting numbering of normal partitions. In those cases gru=
b and<br class=3D"gmail_msg">
&gt; Linux numeration get out of sync<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Can you provide example?</blockquote></div><div>Bsd and Solaris partitions.=
 I remember we had problem with numbering of those.</div><div class=3D"gmai=
l_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex"> I tried to create nested partition=
 table, but<br class=3D"gmail_msg">
Linux will not display it (actually attempt to &quot;blockdev --rereadpt<br=
 class=3D"gmail_msg">
/dev/vda5&quot; fails with &quot;Invalid argument&quot;).<br class=3D"gmail=
_msg">
<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!disk_part_scan_enabled(disk) || bdev !=3D =
bdev-&gt;bd_contains)<br class=3D"gmail_msg">
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -EINVAL;<br =
class=3D"gmail_msg">
<br class=3D"gmail_msg">
Where bdev-&gt;bd_contains points to containing device for partition and to=
<br class=3D"gmail_msg">
itself for the whole disk.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
As util-linux does not scan partition table itself, it does show these<br c=
lass=3D"gmail_msg">
nested partitions either.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--f403045dc5fa8af9120549784a4b--

