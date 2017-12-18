Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eR49B-0001rW-MZ
	for mharc-grub-devel@gnu.org; Mon, 18 Dec 2017 17:44:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58888)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1eR498-0001pO-WB
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:44:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1eR497-0006zZ-M5
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:44:31 -0500
Received: from mail-oi0-x243.google.com ([2607:f8b0:4003:c06::243]:33218)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1eR497-0006zB-Dz
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:44:29 -0500
Received: by mail-oi0-x243.google.com with SMTP id w131so11692458oiw.0
	for <grub-devel@gnu.org>; Mon, 18 Dec 2017 14:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=xeJ5zJC4W5hBilwz6lt/+vwrKRqqVNbjlzZPNB8wx9I=;
	b=cv9eXVFJBkIX2nK9uxXsgDW7J8RbzI8EeCX5db3qjdjDV4GbInRkAyVJ++DR2sjXWA
	EUAMIbnjO3RTycLjKETfsX3FzktKaaPpMgw35DCvIQbIAhOFH8DSxHjbkdo6jJRC/iMI
	vuOafBZ1tcApT45dpkFP4svC5+JMnr0l2Mg0KVgYErc85BXILfBVilrkt8vYVTqfTBui
	IoigbMPmQEu7qO5Q4Qx1MXfKsriMQLORUlmnYcdROcOgyJFi2k/e9zHnlkd8Fpdkz+XO
	Rk+pS+j5VLwT9mE/PeWwXMWgTiXoSoR3Ou3H9nW3ZMosE3ikD7GyoHDNu0o4Z/yGP094
	4bhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=xeJ5zJC4W5hBilwz6lt/+vwrKRqqVNbjlzZPNB8wx9I=;
	b=kWnvP+pJPaB4MEmBZC/X79G7F6KHZLcCeCXkh/kM+1DkG+XcL7ZlYMX9Q5k5RtmOWK
	dK+t8C2E3SEBYs+rbOFJ810yGniCFuV+44V4ZFqwkIUf3uV3xq5cniAuzm6e7Wua4HnN
	CvjBD4i/2OmfxMy2oyjmJ+ZtotfimynKCQJrTpFmt28jcQzJF1rGbn28J01xN7T9ySJs
	fWAiJI8LTmMdwzll2yhf5pK3Nf5NACIP6Kn1xqzzQYH51ZdIUekpMxpYcPDxsPf3DBU7
	6UVp7QXf/NmWqoQjocsyOqdCtqnybJhYf8Kszb4OpdE7PcmRMgP9YjCcZe4SCzZHNbC1
	4LDQ==
X-Gm-Message-State: AKGB3mJhgOwTVo6NxLHyiM+umH5mp9uWdgEJWkXFwgPHm+ZU/c4mcCPr
	sY7v0w/qwJ4ss9gjQ3qfLA++qragVFBI1CjzBJ4=
X-Google-Smtp-Source: ACJfBovgO2L8OAp2rLjxb4W5EOhDs5tTqRxFHEelpWQVc72vLNP4r7SzA0Xm7owGbcBah8QMPfGrrWYSJXyuh/6XVMs=
X-Received: by 10.202.58.193 with SMTP id h184mr1032082oia.71.1513637068475;
	Mon, 18 Dec 2017 14:44:28 -0800 (PST)
MIME-Version: 1.0
References: <20171212175536.29775-1-carlo@caione.org>
	<CAEaD8JMVKR2jvp5=aEQiSFpgfdMB3eeABaaOOHk7ZsavEtcpfg@mail.gmail.com>
	<CAL9uMOGpseXFFD=6rpP=1f2tU7L8tAOwuhOgv1fQ7TZQqfb4dQ@mail.gmail.com>
In-Reply-To: <CAL9uMOGpseXFFD=6rpP=1f2tU7L8tAOwuhOgv1fQ7TZQqfb4dQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 18 Dec 2017 22:44:18 +0000
Message-ID: <CAEaD8JNKJFJORZu=ftU+1-t=uvpZqNa8iAscBk_LH=9_1tgWKQ@mail.gmail.com>
Subject: Re: [PATCH] grub-core/commands/probe.c: Add bootable parameter
To: Carlo Caione <carlo@endlessm.com>
Cc: Linux Upstreaming Team <linux@endlessm.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="001a113ce7acc913f80560a51702"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::243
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
X-List-Received-Date: Mon, 18 Dec 2017 22:44:32 -0000

--001a113ce7acc913f80560a51702
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 13, 2017, 12:30 Carlo Caione <carlo@endlessm.com> wrote:

> On Tue, Dec 12, 2017 at 7:23 PM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> >
> > On Tue, Dec 12, 2017, 09:56 Carlo Caione <carlo@caione.org> wrote:
> >>
> >> From: Carlo Caione <carlo@endlessm.com>
> >>
> >> Sometimes we are interested in checking whether an msdos partition has
> >> the boot flag set. Introduce a new parameter to the probe command to
> >> check this.
> >>
> >> Signed-off-by: Carlo Caione <carlo@endlessm.com>
> >> ---
> >>  grub-core/commands/probe.c | 18 ++++++++++++++++++
> >>  grub-core/partmap/msdos.c  |  1 +
> >>  include/grub/partition.h   |  3 +++
> >>  3 files changed, 22 insertions(+)
> >>
> >> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> >> index cf2793e1d..22d1c5660 100644
> >> --- a/grub-core/commands/probe.c
> >> +++ b/grub-core/commands/probe.c
> >> @@ -31,6 +31,7 @@
> >>  #include <grub/env.h>
> >>  #include <grub/extcmd.h>
> >>  #include <grub/i18n.h>
> >> +#include <grub/msdos_partition.h>
> >>
> >>  GRUB_MOD_LICENSE ("GPLv3+");
> >>
> >> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
> >>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
> >>      {"fs-uuid",                'u', 0, N_("Determine filesystem
> UUID."),
> >> 0, 0},
> >>      {"label",          'l', 0, N_("Determine filesystem label."), 0,
> 0},
> >> +    {"bootable",       'b', 0, N_("Determine if bootable / active flag
> is
> >> set."), 0, 0},
> >>      {0, 0, 0, 0, 0, 0}
> >>    };
> >>
> >> @@ -154,6 +156,22 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int
> argc,
> >> char **args)
> >>        grub_device_close (dev);
> >>        return GRUB_ERR_NONE;
> >>      }
> >> +  if (state[6].set)
> >> +    {
> >> +      const char *val = "none";
> >> +      if (dev->disk &&
> >> +          dev->disk->partition &&
> >> +          dev->disk->partition->msdostype !=
> >> GRUB_PC_PARTITION_TYPE_GPT_DISK &&
> >> +          grub_strcmp (dev->disk->partition->partmap->name, "msdos") ==
> >> 0)
> >> +      if (dev->disk->partition->flag & 0x80)
> >> +        val = "bootable";
> >> +      if (state[0].set)
> >> +        grub_env_set (state[0].arg, val);
> >> +      else
> >> +        grub_printf ("%s", val);
> >> +      grub_device_close (dev);
> >> +      return GRUB_ERR_NONE;
> >> +    }
> >>    grub_device_close (dev);
> >>    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
> >>  }
> >> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> >> index 6d4b455a1..6c13c6b8b 100644
> >> --- a/grub-core/partmap/msdos.c
> >> +++ b/grub-core/partmap/msdos.c
> >> @@ -180,6 +180,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,
> >>           p.len = grub_le_to_cpu32 (e->length)
> >>             << (disk->log_sector_size - GRUB_DISK_SECTOR_BITS);
> >>           p.msdostype = e->type;
> >> +         p.flag = e->flag;
> >
> > part_msdos is too size-sensitive. Please don't add anything there. Just
> > reread the sector with MBR or EBR in probing.
>
> the new flag entry is added to struct grub_partition not struct
> grub_msdos_partition_mbr, is that actually risky?
>
I spoke about part_msdos module. It's already larger than it should be

>
> --
> Carlo Caione  |  +39.340.80.30.096  |  Endless
>

--001a113ce7acc913f80560a51702
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Dec 13, 2017, 1=
2:30 Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com">carlo@endlessm.=
com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue, Dec 12, =
2017 at 7:23 PM, Vladimir &#39;phcoder&#39; Serbinenko<br>
&lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.co=
m</a>&gt; wrote:<br>
&gt;<br>
&gt;<br>
&gt; On Tue, Dec 12, 2017, 09:56 Carlo Caione &lt;<a href=3D"mailto:carlo@c=
aione.org" target=3D"_blank">carlo@caione.org</a>&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; From: Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com" targe=
t=3D"_blank">carlo@endlessm.com</a>&gt;<br>
&gt;&gt;<br>
&gt;&gt; Sometimes we are interested in checking whether an msdos partition=
 has<br>
&gt;&gt; the boot flag set. Introduce a new parameter to the probe command =
to<br>
&gt;&gt; check this.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.c=
om" target=3D"_blank">carlo@endlessm.com</a>&gt;<br>
&gt;&gt; ---<br>
&gt;&gt;=C2=A0 grub-core/commands/probe.c | 18 ++++++++++++++++++<br>
&gt;&gt;=C2=A0 grub-core/partmap/msdos.c=C2=A0 |=C2=A0 1 +<br>
&gt;&gt;=C2=A0 include/grub/partition.h=C2=A0 =C2=A0|=C2=A0 3 +++<br>
&gt;&gt;=C2=A0 3 files changed, 22 insertions(+)<br>
&gt;&gt;<br>
&gt;&gt; diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe=
.c<br>
&gt;&gt; index cf2793e1d..22d1c5660 100644<br>
&gt;&gt; --- a/grub-core/commands/probe.c<br>
&gt;&gt; +++ b/grub-core/commands/probe.c<br>
&gt;&gt; @@ -31,6 +31,7 @@<br>
&gt;&gt;=C2=A0 #include &lt;grub/env.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/extcmd.h&gt;<br>
&gt;&gt;=C2=A0 #include &lt;grub/i18n.h&gt;<br>
&gt;&gt; +#include &lt;grub/msdos_partition.h&gt;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
&gt;&gt;<br>
&gt;&gt; @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
=3D<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;fs&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0&#39;f&#39;, 0, N_(&quot;Determine filesystem type.&quo=
t;), 0, 0},<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;fs-uuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &#39;u&#39;, 0, N_(&quot;Determine filesyst=
em UUID.&quot;),<br>
&gt;&gt; 0, 0},<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {&quot;label&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 &#39;l&#39;, 0, N_(&quot;Determine filesystem label.&quot;), 0, 0},=
<br>
&gt;&gt; +=C2=A0 =C2=A0 {&quot;bootable&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#=
39;b&#39;, 0, N_(&quot;Determine if bootable / active flag is<br>
&gt;&gt; set.&quot;), 0, 0},<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 {0, 0, 0, 0, 0, 0}<br>
&gt;&gt;=C2=A0 =C2=A0 };<br>
&gt;&gt;<br>
&gt;&gt; @@ -154,6 +156,22 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, i=
nt argc,<br>
&gt;&gt; char **args)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;&gt; +=C2=A0 if (state[6].set)<br>
&gt;&gt; +=C2=A0 =C2=A0 {<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 const char *val =3D &quot;none&quot;;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition &am=
p;&amp;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition-&gt=
;msdostype !=3D<br>
&gt;&gt; GRUB_PC_PARTITION_TYPE_GPT_DISK &amp;&amp;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_strcmp (dev-&gt;disk-&gt;=
partition-&gt;partmap-&gt;name, &quot;msdos&quot;) =3D=3D<br>
&gt;&gt; 0)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk-&gt;partition-&gt;flag &amp=
; 0x80)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 val =3D &quot;bootable&quot;;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 if (state[0].set)<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_env_set (state[0].arg, val);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 else<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s&quot;, val);<br=
>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;&gt; +=C2=A0 =C2=A0 }<br>
&gt;&gt;=C2=A0 =C2=A0 grub_device_close (dev);<br>
&gt;&gt;=C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;unrec=
ognised target&quot;);<br>
&gt;&gt;=C2=A0 }<br>
&gt;&gt; diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c=
<br>
&gt;&gt; index 6d4b455a1..6c13c6b8b 100644<br>
&gt;&gt; --- a/grub-core/partmap/msdos.c<br>
&gt;&gt; +++ b/grub-core/partmap/msdos.c<br>
&gt;&gt; @@ -180,6 +180,7 @@ grub_partition_msdos_iterate (grub_disk_t disk=
,<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p.len =3D grub_le_to_cpu32=
 (e-&gt;length)<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0&lt;&lt; (disk-&gt;=
log_sector_size - GRUB_DISK_SECTOR_BITS);<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p.msdostype =3D e-&gt;type=
;<br>
&gt;&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p.flag =3D e-&gt;flag;<br>
&gt;<br>
&gt; part_msdos is too size-sensitive. Please don&#39;t add anything there.=
 Just<br>
&gt; reread the sector with MBR or EBR in probing.<br>
<br>
the new flag entry is added to struct grub_partition not struct<br>
grub_msdos_partition_mbr, is that actually risky?<br></blockquote></div><di=
v>I spoke about part_msdos module. It&#39;s already larger than it should b=
e</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
--<br>
Carlo Caione=C2=A0 |=C2=A0 +39.340.80.30.096=C2=A0 |=C2=A0 Endless<br>
</blockquote></div>

--001a113ce7acc913f80560a51702--

