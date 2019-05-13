Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQAex-0006Z7-Fm
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 09:06:27 -0400
Received: from eggs.gnu.org ([209.51.188.92]:51600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hQAet-0006VF-Lo
	for grub-devel@gnu.org; Mon, 13 May 2019 09:06:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hQAes-0000bN-47
	for grub-devel@gnu.org; Mon, 13 May 2019 09:06:23 -0400
Received: from mail-ed1-x543.google.com ([2a00:1450:4864:20::543]:41518)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hQAer-0000af-Rd
	for grub-devel@gnu.org; Mon, 13 May 2019 09:06:22 -0400
Received: by mail-ed1-x543.google.com with SMTP id m4so17470657edd.8
	for <grub-devel@gnu.org>; Mon, 13 May 2019 06:06:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=shaPu0U/BNjK1HeqtpjLdMitIQDAih5g7OwnCatwLKk=;
	b=UB1BIq2ShV3Q1R3g6xWhQbmoKR+zCHF8gr+l8lLT7va4xSinlte8U4i1soSuPYqoFc
	UI+DC8qNmVOIKYZmVlAIDK7rKiXnInxil+rwhi/ojk3XxEQPeG6ujfazarI9D0Ggm3dK
	gfQq7QFfsqTIpmYqt/joX2qCnw905vF9+f+bvbhN/givpoudqbtHKXUWwJkiuHgbjpEv
	bLaSplyJNku5prWCigXW2OORNxAliJNjDR/GA/mPNXkdjII0eKgFpi7jkfBxYHEllAXK
	QH69Wj66770Pzt+wvqFvrGC5pqe2NZAt3RtL7ErL595F9BfHCTmbGRSbYwnBaFNf7zJU
	toLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=shaPu0U/BNjK1HeqtpjLdMitIQDAih5g7OwnCatwLKk=;
	b=iyNMMVLnRNlZrRZoV70LxhH7m1jOUzhzs5ZOR6Bs1ZmT8lfnmUTCuV39Ryt1TbfVdx
	GcZARA5c+GNiZZJ+IisFZBmlwlO23vrVbH4nt82YpJIR5o+kYbQYOB86hd9iWzWUI0Gq
	Io2HHGFwaT1hy+PkBQCWlFJpzupJg0ODrFGFBE4dQGvybnNKP47gJ/HRnM+lV8OyNCSu
	3rXhcYvm2qtqcbMqiYpopQ7TehooCH7WMa290BRnU/WKzhKtyu7S9LhsnBKcE8a4625q
	p7bz56pwFySmyZGzvgBSHvGvMNRIBCFC5Ps2K54mt/kZXkbNAVCYR+xk4Ux7D7OFVKzI
	HViw==
X-Gm-Message-State: APjAAAVPuigeuyH9nFsOBmYOCsFG1l6r/jOE/asREHLTv+Y0I3WnpXkr
	VMG26+VA9pCMhRTI99MqziQiunGNAnDy8Q1iHO6rrZWv
X-Google-Smtp-Source: APXvYqw6w8NPg1ZU599eu34j9vhKOqCQ7OyBsR2x64zm4gfMA2M458oGKwZi1DDfbZGLitkELKZPce5qV+vtMma5lRc=
X-Received: by 2002:a17:906:708d:: with SMTP id
	b13mr22101416ejk.120.1557752779021; 
	Mon, 13 May 2019 06:06:19 -0700 (PDT)
MIME-Version: 1.0
References: <20190510120502.17102-1-jacob.kroon@gmail.com>
In-Reply-To: <20190510120502.17102-1-jacob.kroon@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 13 May 2019 20:06:06 +0700
Message-ID: <CAEaD8JN1Kjxb=mzkqDX_6JP7wN5D_x5yVpY4chg6jWqdGt_+tg@mail.gmail.com>
Subject: Re: [PATCH v3] probe: Support probing for GPT partition UUID with -q
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000aa49b0588c495eb"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::543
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
X-List-Received-Date: Mon, 13 May 2019 13:06:25 -0000

--0000000000000aa49b0588c495eb
Content-Type: text/plain; charset="UTF-8"

On Fri, 10 May 2019, 19:05 Jacob Kroon, <jacob.kroon@gmail.com> wrote:

> Linux supports root=PARTUUID=<partuuid> boot argument, so add
> support for probing it. Compared to the fs UUID, the partition
> UUID does not change when reformatting a partition.
>
> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> ---
>  grub-core/commands/probe.c | 35 +++++++++++++++++++++++++++++++++++
>  1 file changed, 35 insertions(+)
>
> Changes since v2:
>
>  * Add a proper commit message
>  * Handle endianess in the same way as is currently done in
>    util/grub-probe.c:print_gpt_guid ()
>
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index 95d272287..24742c181 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -24,6 +24,7 @@
>  #include <grub/device.h>
>  #include <grub/disk.h>
>  #include <grub/partition.h>
> +#include <grub/gpt_partition.h>
>  #include <grub/net.h>
>  #include <grub/fs.h>
>  #include <grub/file.h>
> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."),
> 0, 0},
>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
> +    {"partuuid",       'q', 0, N_("Determine GPT partition uuid."), 0, 0},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -98,6 +100,39 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc,
> char **args)
>        grub_device_close (dev);
>        return GRUB_ERR_NONE;
>      }
> +  if (state[6].set)
> +    {
> +      /* AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF + null terminator */
> +      char val[37] = "none";
> +      if (dev->disk && dev->disk->partition &&
> +         grub_strcmp(dev->disk->partition->partmap->name, "gpt") == 0)
> +       {
> +         struct grub_gpt_partentry entry;
> +         struct grub_partition *p = dev->disk->partition;
> +         grub_disk_t disk = grub_disk_open(dev->disk->name);
> +         if (!disk)
> +           return grub_errno;
> +         if (grub_disk_read(disk, p->offset, p->index, sizeof(entry),
> &entry))
> +           return grub_errno;
> +         grub_disk_close(disk);
> +         grub_gpt_part_guid_t *guid = &entry.guid;
> +         guid->data1 = grub_le_to_cpu32 (guid->data1);
> +         guid->data2 = grub_le_to_cpu16 (guid->data2);
> +         guid->data3 = grub_le_to_cpu16 (guid->data3);
>
Please don't modify this in place. This can easily create hard to track
endian-dependent bug. Instead you can transform them right before printing,
in the same statement.
Otherwise the patch is fine

> +         grub_snprintf (val, sizeof(val),
> +
> "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> +                        guid->data1, guid->data2, guid->data3,
> guid->data4[0],
> +                        guid->data4[1], guid->data4[2], guid->data4[3],
> +                        guid->data4[4], guid->data4[5], guid->data4[6],
> +                        guid->data4[7]);
> +       }
> +      if (state[0].set)
> +       grub_env_set (state[0].arg, val);
> +      else
> +       grub_printf ("%s", val);
> +      grub_device_close (dev);
> +      return GRUB_ERR_NONE;
> +    }
>    fs = grub_fs_probe (dev);
>    if (! fs)
>      return grub_errno;
> --
> 2.20.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000aa49b0588c495eb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Fri, 10 May 2019, 19:05 Jacob Kroon, &lt;<a href=3D=
"mailto:jacob.kroon@gmail.com">jacob.kroon@gmail.com</a>&gt; wrote:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex">Linux supports root=3DPARTUUID=3D&lt;partu=
uid&gt; boot argument, so add<br>
support for probing it. Compared to the fs UUID, the partition<br>
UUID does not change when reformatting a partition.<br>
<br>
Signed-off-by: Jacob Kroon &lt;<a href=3D"mailto:jacob.kroon@gmail.com" tar=
get=3D"_blank" rel=3D"noreferrer">jacob.kroon@gmail.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/probe.c | 35 +++++++++++++++++++++++++++++++++++<b=
r>
=C2=A01 file changed, 35 insertions(+)<br>
<br>
Changes since v2:<br>
<br>
=C2=A0* Add a proper commit message<br>
=C2=A0* Handle endianess in the same way as is currently done in<br>
=C2=A0 =C2=A0util/grub-probe.c:print_gpt_guid ()<br>
<br>
diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c<br>
index 95d272287..24742c181 100644<br>
--- a/grub-core/commands/probe.c<br>
+++ b/grub-core/commands/probe.c<br>
@@ -24,6 +24,7 @@<br>
=C2=A0#include &lt;grub/device.h&gt;<br>
=C2=A0#include &lt;grub/disk.h&gt;<br>
=C2=A0#include &lt;grub/partition.h&gt;<br>
+#include &lt;grub/gpt_partition.h&gt;<br>
=C2=A0#include &lt;grub/net.h&gt;<br>
=C2=A0#include &lt;grub/fs.h&gt;<br>
=C2=A0#include &lt;grub/file.h&gt;<br>
@@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =3D<br>
=C2=A0 =C2=A0 =C2=A0{&quot;fs&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&#39;f&#39;, 0, N_(&quot;Determine filesystem type.&quot;), 0, 0}=
,<br>
=C2=A0 =C2=A0 =C2=A0{&quot;fs-uuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &#39;u&#39;, 0, N_(&quot;Determine filesystem UUID.&q=
uot;), 0, 0},<br>
=C2=A0 =C2=A0 =C2=A0{&quot;label&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &=
#39;l&#39;, 0, N_(&quot;Determine filesystem label.&quot;), 0, 0},<br>
+=C2=A0 =C2=A0 {&quot;partuuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;q&#39;=
, 0, N_(&quot;Determine GPT partition uuid.&quot;), 0, 0},<br>
=C2=A0 =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br>
=C2=A0 =C2=A0};<br>
<br>
@@ -98,6 +100,39 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, c=
har **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_device_close (dev);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 if (state[6].set)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 /* AAAABBBB-CCCC-DDDD-EEEE-FFFFFFFFFFFF + null termin=
ator */<br>
+=C2=A0 =C2=A0 =C2=A0 char val[37] =3D &quot;none&quot;;<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp; dev-&gt;disk-&gt;partitio=
n &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_strcmp(dev-&gt;disk-&gt;partition-&=
gt;partmap-&gt;name, &quot;gpt&quot;) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_gpt_partentry entry;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0struct grub_partition *p =3D dev-&gt;dis=
k-&gt;partition;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_t disk =3D grub_disk_open(dev-=
&gt;disk-&gt;name);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!disk)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_disk_read(disk, p-&gt;offset, p=
-&gt;index, sizeof(entry), &amp;entry))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_disk_close(disk);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_gpt_part_guid_t *guid =3D &amp;entr=
y.guid;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0guid-&gt;data1 =3D grub_le_to_cpu32 (gui=
d-&gt;data1);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0guid-&gt;data2 =3D grub_le_to_cpu16 (gui=
d-&gt;data2);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0guid-&gt;data3 =3D grub_le_to_cpu16 (gui=
d-&gt;data3);<br></blockquote></div></div><div dir=3D"auto">Please don&#39;=
t modify this in place. This can easily create hard to track endian-depende=
nt bug. Instead you can transform them right before printing, in the same s=
tatement.</div><div dir=3D"auto">Otherwise the patch is fine</div><div dir=
=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_snprintf (val, sizeof(val),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x&quot;,<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid-&gt;data1, guid-&gt;data2, guid-&gt;data3, guid-&gt;data4[0=
],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid-&gt;data4[1], guid-&gt;data4[2], guid-&gt;data4[3],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid-&gt;data4[4], guid-&gt;data4[5], guid-&gt;data4[6],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid-&gt;data4[7]);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 =C2=A0 =C2=A0 if (state[0].set)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_env_set (state[0].arg, val);<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_printf (&quot;%s&quot;, val);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0fs =3D grub_fs_probe (dev);<br>
=C2=A0 =C2=A0if (! fs)<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
-- <br>
2.20.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000000aa49b0588c495eb--

