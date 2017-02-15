Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ce3KW-0000nm-5D
	for mharc-grub-devel@gnu.org; Wed, 15 Feb 2017 12:25:24 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58880)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ce3KS-0000nW-QZ
	for grub-devel@gnu.org; Wed, 15 Feb 2017 12:25:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ce3KQ-0006SO-Oe
	for grub-devel@gnu.org; Wed, 15 Feb 2017 12:25:20 -0500
Received: from mail-ua0-x244.google.com ([2607:f8b0:400c:c08::244]:32875)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1ce3KQ-0006SJ-Jb
	for grub-devel@gnu.org; Wed, 15 Feb 2017 12:25:18 -0500
Received: by mail-ua0-x244.google.com with SMTP id d5so14138897uag.0
	for <grub-devel@gnu.org>; Wed, 15 Feb 2017 09:25:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=VXSPud27fQKMad+599/2yB+A0GeNJv07SC71WO1k194=;
	b=Qwq0admt+HW4TLjTnxs3b4pAt4OLke6FHyAPrkkyyYOw577/ukHn3sK4tb5oRtQD3e
	0iqX2LupoH5yWitOuTV0cLhKdJ7pAQl/phPoZO/A8AdVBCvKmrEuFiLsgWK174fMHeYI
	IFIim2aNzvNVMr68kLnfCPd8vKTr/RfbV0JGjjKKpmVdk5G59jNYkfus8MR92JW39ZmV
	Ku7q/jYdipEJUJI5WVzBuW8CSzSpLwwSwf3mn/ZasAdEXNEwYcWiacbEVS6RBC1pRSN1
	ln/EFkNKMqLZ33XvOJsCEwSvdQBv8EwcZE2YJJ91d/yybnt+7IZ4UH5zOBCoi2+sWzZ3
	2k/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=VXSPud27fQKMad+599/2yB+A0GeNJv07SC71WO1k194=;
	b=uJ5O4ohFPter6OJ58md7QmgWNLKlClMlSUf8E76Bo3mM9OgGSYcf/FJCpZgS32zrzb
	K+0c6FE9L5CbHdI/xFe51DO3XdnaCkGIzJJCgRPb/Rpx/seRHmnAwHT54zfU/dFaV1jD
	RIib7wPM06KNqMScENO10/OvowCHN3OV3xARHoZR/5HvJve6GLz85AI012M7RqFXPjxz
	sIqzJxoolOqX9c5OmpGs47z+jqzgbNbm1YJ4bVTWCRtjTzfGPfgw+d6WoHX+MfrowuZv
	lrWBPkahmBvRc1mIUxhzQ5cr6MZn1iSCuaIE+IqD3hu/nfnEV1KH4Tx4craa3nBwfbRN
	AsAQ==
X-Gm-Message-State: AMke39lqKLiGX6hXkPatDPedEJwBcJIvaSD30BHXuiGk50kiZNzEM+/iThvsijn5zKsVD6nbyCnCr5iNOTC7OA==
X-Received: by 10.176.67.193 with SMTP id l59mr18593662ual.0.1487179517894;
	Wed, 15 Feb 2017 09:25:17 -0800 (PST)
MIME-Version: 1.0
References: <20170214180035.3461-1-skenton@ou.edu>
	<CAEaD8JOz3M_6iFog5XD21xG4eaB6G8qVeUpMf_XRitWmADP+zA@mail.gmail.com>
	<fbdd45a9-e7e1-70c6-b64c-6579c0c537f1@gmail.com>
In-Reply-To: <fbdd45a9-e7e1-70c6-b64c-6579c0c537f1@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 15 Feb 2017 17:25:07 +0000
Message-ID: <CAEaD8JOkEC1_Y+BBcBBUS36uJcfFVDQZPU7KYZxKvVOJd5BkxQ@mail.gmail.com>
Subject: Re: [PATCH 1/1] add --partuuid to probe
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Steve Kenton <skenton@ou.edu>
Content-Type: multipart/alternative; boundary=001a114bd270e1a5f2054894f60c
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::244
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
X-List-Received-Date: Wed, 15 Feb 2017 17:25:23 -0000

--001a114bd270e1a5f2054894f60c
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, Feb 15, 2017, 17:27 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 15.02.2017 13:56, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
> > On Tue, Feb 14, 2017, 19:01 Steve Kenton <skenton@ou.edu> wrote:
> >
> >> Support both EFI and NT Disk Signature for passing to kernel as
> >> root=3DPARTUUID=3D$val
> >>
> >> Signed-off-by: Steve Kenton <skenton@ou.edu>
> >> ---
> >> It's been six months so I thought I'd resend this so it does not get
> lost
> >> in case I get hit by a meteor or something before the next release
> >>
> >>  grub-core/commands/probe.c | 53
> >> ++++++++++++++++++++++++++++++++++++++++++++++
> >>  1 file changed, 53 insertions(+)
> >>
> >> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> >> index cf2793e..3afc8b8 100644
> >> --- a/grub-core/commands/probe.c
> >> +++ b/grub-core/commands/probe.c
> >> @@ -45,6 +45,7 @@ static const struct grub_arg_option options[] =3D
> >>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0=
},
> >>      {"fs-uuid",                'u', 0, N_("Determine filesystem
> UUID."),
> >> 0, 0},
> >>      {"label",          'l', 0, N_("Determine filesystem label."), 0,
> 0},
> >> +    {"partuuid",       'g', 0, N_("Determine partition GUID/UUID."), =
0,
> >> 0}, /* GUID but Linux kernel calls it "PARTUUID" */
> >>
> > I like how it generalizes.
> >
> >>      {0, 0, 0, 0, 0, 0}
> >>    };
> >>
> >> @@ -154,6 +155,58 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int
> argc,
> >> char **args)
> >>        grub_device_close (dev);
> >>        return GRUB_ERR_NONE;
> >>      }
> >> +  if (state[6].set)
> >> +    {
> >> +      char *partuuid =3D NULL; /* NULL to silence a spurious GCC warn=
ing
> */
> >> +      grub_uint8_t diskbuf[16];
> >> +      if (dev->disk && dev->disk->partition)
> >> +       {
> >> +         grub_partition_t p =3D dev->disk->partition;
> >> +         if (!grub_strcmp (p->partmap->name, "msdos"))
> >>
> > Please use =3D=3D 0 rather than !
> >
> >> +           {
> >> +             const int diskid_offset =3D 440; /* location in MBR */
> >>
> > Please get this from a common header rather than hard coding. I think w=
e
> > have it in msdos.h
> >
> >> +             dev->disk->partition =3D p->parent;
> >> +             /* little-endian 4-byte NT disk signature */
> >> +             err =3D grub_disk_read (dev->disk, 0, diskid_offset, 4,
> >> diskbuf);
> >> +             dev->disk->partition =3D p;
> >> +             if (err)
> >> +               return grub_errno;
> >> +             partuuid =3D grub_xasprintf ("%02x%02x%02x%02x-%02x",
> >> +                                        diskbuf[3], diskbuf[2],
> >> diskbuf[1], diskbuf[0],
> >> +                                        p->number + 1); /* one based
> >> partition number */
> >>
> > This is not NT-style. NT uses partition offset. Who uses this format? A=
re
>
> This is used by util-linux and Linux kernel.
>
>
>  *      6) PARTUUID=3D00112233-4455-6677-8899-AABBCCDDEEFF representing t=
he
>  *         unique id of a partition if the partition table provides it.
>  *         The UUID may be either an EFI/GPT UUID, or refer to an MSDOS
>  *         partition using the format SSSSSSSS-PP, where SSSSSSSS is a
> zero-
>  *         filled hex representation of the 32-bit "NT disk signature",
> and PP
>  *         is a zero-filled hex representation of the 1-based partition
> number.
>
> > you sure that partition numbers are synced with user? Even in presence =
of
> > Solaris and bsd partitions.
> >
>
> It is not clear what we should return for nested partition. I'm not sure
> whether linux kernel scans nested partitions at all in which case we
> probably should follow the suite and assign PARTUUID to top-level
> partitions only.
>
Linux scans nested partitions and it uses though numeration in dev/sdaX, in
some cases shifting numbering of normal partitions. In those cases grub and
Linux numeration get out of sync

>
> >> +           }
> >> +         else if (!grub_strcmp (p->partmap->name, "gpt"))
> >>
> > Ditto.
> >
> >> +           {
> >> +             const int guid_offset =3D 16; /* location in entry */
> >>
> > Ditto.
> >
> >> +             dev->disk->partition =3D p->parent;
> >> +             /* little-endian 16-byte EFI partition GUID */
> >> +             err =3D grub_disk_read (dev->disk, p->offset, p->index +
> >> guid_offset, 16, diskbuf);
> >> +             dev->disk->partition =3D p;
> >> +             if (err)
> >> +               return grub_errno;
> >> +             partuuid =3D grub_xasprintf
> >> ("%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02x%02x%02x=
",
> >> +                                        diskbuf[3], diskbuf[2],
> >> diskbuf[1], diskbuf[0],
> >> +                                        diskbuf[5], diskbuf[4],
> >> +                                        diskbuf[7], diskbuf[6],
> >> +                                        diskbuf[8], diskbuf[9],
> >> +                                        diskbuf[10], diskbuf[11],
> >> diskbuf[12], diskbuf[13], diskbuf[14], diskbuf[15]);
> >> +           }
> >> +         else
> >> +           return grub_error (GRUB_ERR_NOT_IMPLEMENTED_YET,
> >> +                              N_("partition map %s does not support
> >> partition UUIDs"),
> >> +                              dev->disk->partition->partmap->name);
> >> +       }
> >> +      else
> >> +       partuuid =3D grub_strdup (""); /* a freeable empty string */
> >> +
> >> +      if (state[0].set)
> >> +       grub_env_set (state[0].arg, partuuid);
> >> +      else
> >> +       grub_printf ("%s", partuuid);
> >> +      grub_free (partuuid);
> >> +      grub_device_close (dev);
> >> +      return GRUB_ERR_NONE;
> >> +    }
> >>    grub_device_close (dev);
> >>    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
> >>  }
> >> --
> >> 2.9.0.137.gcf4c2cf
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114bd270e1a5f2054894f60c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Feb 15, 2017, 1=
7:27 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@=
gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">15.02.20=
17 13:56, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br class=3D"gmail_msg">
&gt; On Tue, Feb 14, 2017, 19:01 Steve Kenton &lt;<a href=3D"mailto:skenton=
@ou.edu" class=3D"gmail_msg" target=3D"_blank">skenton@ou.edu</a>&gt; wrote=
:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; Support both EFI and NT Disk Signature for passing to kernel as<br=
 class=3D"gmail_msg">
&gt;&gt; root=3DPARTUUID=3D$val<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Signed-off-by: Steve Kenton &lt;<a href=3D"mailto:skenton@ou.edu" =
class=3D"gmail_msg" target=3D"_blank">skenton@ou.edu</a>&gt;<br class=3D"gm=
ail_msg">
&gt;&gt; ---<br class=3D"gmail_msg">
&gt;&gt; It&#39;s been six months so I thought I&#39;d resend this so it do=
es not get lost<br class=3D"gmail_msg">
&gt;&gt; in case I get hit by a meteor or something before the next release=
<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 grub-core/commands/probe.c | 53<br class=3D"gmail_msg">
&gt;&gt; ++++++++++++++++++++++++++++++++++++++++++++++<br class=3D"gmail_m=
sg">
&gt;&gt;=C2=A0 1 file changed, 53 insertions(+)<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe=
.c<br class=3D"gmail_msg">
&gt;&gt; index cf2793e..3afc8b8 100644<br class=3D"gmail_msg">
&gt;&gt; --- a/grub-core/commands/probe.c<br class=3D"gmail_msg">
&gt;&gt; +++ b/grub-core/commands/probe.c<br class=3D"gmail_msg">
&gt;&gt; @@ -45,6 +45,7 @@ static const struct grub_arg_option options[] =
=3D<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;fs&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0&#39;f&#39;, 0, N_(&quot;Determine filesystem type.&quo=
t;), 0, 0},<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;fs-uuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;u&#39;, 0, N_(&quot;Determine filesyst=
em UUID.&quot;),<br class=3D"gmail_msg">
&gt;&gt; 0, 0},<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;label&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 &#39;l&#39;, 0, N_(&quot;Determine filesystem label.&quot;), 0, 0},=
<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 {&quot;partuuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#=
39;g&#39;, 0, N_(&quot;Determine partition GUID/UUID.&quot;), 0,<br class=
=3D"gmail_msg">
&gt;&gt; 0}, /* GUID but Linux kernel calls it &quot;PARTUUID&quot; */<br c=
lass=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; I like how it generalizes.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {0, 0, 0, 0, 0, 0}<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 };<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; @@ -154,6 +155,58 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, i=
nt argc,<br class=3D"gmail_msg">
&gt;&gt; char **args)<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br class=3D"gm=
ail_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br class=3D"gmail=
_msg">
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 if (state[6].set)<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 {<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 char *partuuid =3D NULL; /* NULL to silence =
a spurious GCC warning */<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_uint8_t diskbuf[16];<br class=3D"gmail_=
msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp; dev-&gt;disk-&gt=
;partition)<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_partition_t p =3D dev-&gt;=
disk-&gt;partition;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!grub_strcmp (p-&gt;partmap=
-&gt;name, &quot;msdos&quot;))<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; Please use =3D=3D 0 rather than !<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg"=
>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const int diskid_=
offset =3D 440; /* location in MBR */<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; Please get this from a common header rather than hard coding. I think =
we<br class=3D"gmail_msg">
&gt; have it in msdos.h<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;=
partition =3D p-&gt;parent;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* little-endian =
4-byte NT disk signature */<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_disk=
_read (dev-&gt;disk, 0, diskid_offset, 4,<br class=3D"gmail_msg">
&gt;&gt; diskbuf);<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;=
partition =3D p;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br class=
=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return gru=
b_errno;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partuuid =3D grub=
_xasprintf (&quot;%02x%02x%02x%02x-%02x&quot;,<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 diskbuf[3], diskbuf[2],<br class=3D"gmail_msg">
&gt;&gt; diskbuf[1], diskbuf[0],<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 p-&gt;number + 1); /* one based<br class=3D"gmail_msg">
&gt;&gt; partition number */<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; This is not NT-style. NT uses partition offset. Who uses this format? =
Are<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
This is used by util-linux and Linux kernel.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
=C2=A0*=C2=A0 =C2=A0 =C2=A0 6) PARTUUID=3D00112233-4455-6677-8899-AABBCCDDE=
EFF representing the<br class=3D"gmail_msg">
=C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0unique id of a partition if the pa=
rtition table provides it.<br class=3D"gmail_msg">
=C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0The UUID may be either an EFI/GPT =
UUID, or refer to an MSDOS<br class=3D"gmail_msg">
=C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partition using the format SSSSSSS=
S-PP, where SSSSSSSS is a zero-<br class=3D"gmail_msg">
=C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0filled hex representation of the 3=
2-bit &quot;NT disk signature&quot;,<br class=3D"gmail_msg">
and PP<br class=3D"gmail_msg">
=C2=A0*=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0is a zero-filled hex representatio=
n of the 1-based partition<br class=3D"gmail_msg">
number.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt; you sure that partition numbers are synced with user? Even in presence=
 of<br class=3D"gmail_msg">
&gt; Solaris and bsd partitions.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
It is not clear what we should return for nested partition. I&#39;m not sur=
e<br class=3D"gmail_msg">
whether linux kernel scans nested partitions at all in which case we<br cla=
ss=3D"gmail_msg">
probably should follow the suite and assign PARTUUID to top-level<br class=
=3D"gmail_msg">
partitions only.<br class=3D"gmail_msg"></blockquote></div><div>Linux scans=
 nested partitions and it uses though numeration in dev/sdaX, in some cases=
 shifting numbering of normal partitions. In those cases grub and Linux num=
eration get out of sync</div><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg"=
>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else if (!grub_strcmp (p-&gt;pa=
rtmap-&gt;name, &quot;gpt&quot;))<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; Ditto.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br class=3D"gmail_msg"=
>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const int guid_of=
fset =3D 16; /* location in entry */<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt; Ditto.<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;=
partition =3D p-&gt;parent;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* little-endian =
16-byte EFI partition GUID */<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_disk=
_read (dev-&gt;disk, p-&gt;offset, p-&gt;index +<br class=3D"gmail_msg">
&gt;&gt; guid_offset, 16, diskbuf);<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev-&gt;disk-&gt;=
partition =3D p;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (err)<br class=
=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return gru=
b_errno;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0partuuid =3D grub=
_xasprintf<br class=3D"gmail_msg">
&gt;&gt; (&quot;%02x%02x%02x%02x-%02x%02x-%02x%02x-%02x%02x-%02x%02x%02x%02=
x%02x%02x&quot;,<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 diskbuf[3], diskbuf[2],<br class=3D"gmail_msg">
&gt;&gt; diskbuf[1], diskbuf[0],<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 diskbuf[5], diskbuf[4],<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 diskbuf[7], diskbuf[6],<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 diskbuf[8], diskbuf[9],<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 diskbuf[10], diskbuf[11],<br class=3D"gmail_msg">
&gt;&gt; diskbuf[12], diskbuf[13], diskbuf[14], diskbuf[15]);<br class=3D"g=
mail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg"=
>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_=
ERR_NOT_IMPLEMENTED_YET,<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 N_(&quot;partition map %s does no=
t support<br class=3D"gmail_msg">
&gt;&gt; partition UUIDs&quot;),<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition-&gt;pa=
rtmap-&gt;name);<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0partuuid =3D grub_strdup (&quot;&quot;=
); /* a freeable empty string */<br class=3D"gmail_msg">
&gt;&gt; +<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (state[0].set)<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (state[0].arg, partuuid);=
<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;%s&quot;, partuuid)=
;<br class=3D"gmail_msg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_free (partuuid);<br class=3D"gmail_msg"=
>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br class=3D"gmail_m=
sg">
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br class=3D"gmail_msg"=
>
&gt;&gt; +=C2=A0 =C2=A0 }<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 grub_device_close (dev);<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;unrec=
ognised target&quot;);<br class=3D"gmail_msg">
&gt;&gt;=C2=A0 }<br class=3D"gmail_msg">
&gt;&gt; --<br class=3D"gmail_msg">
&gt;&gt; 2.9.0.137.gcf4c2cf<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; _______________________________________________<br class=3D"gmail_=
msg">
&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=
=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org=
/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; _______________________________________________<br class=3D"gmail_msg"=
>
&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_b=
lank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mail=
man/listinfo/grub-devel</a><br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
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

--001a114bd270e1a5f2054894f60c--

