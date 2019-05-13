Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQHHh-0000Lr-F9
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 16:10:53 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41308)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hQHHe-0000Dd-5b
	for grub-devel@gnu.org; Mon, 13 May 2019 16:10:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1hQHHc-0007NC-B7
	for grub-devel@gnu.org; Mon, 13 May 2019 16:10:50 -0400
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:41001)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1hQHHc-0007Mh-1j
	for grub-devel@gnu.org; Mon, 13 May 2019 16:10:48 -0400
Received: by mail-ed1-x541.google.com with SMTP id m4so19312291edd.8
	for <grub-devel@gnu.org>; Mon, 13 May 2019 13:10:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=L6zk+v+lgG9bo1h8cWReou3VaqroOY9PbShgMLMIpyM=;
	b=VFCL6PgLqjm4CLzO+j5jYLzy+ZXcUqyyF3Z+s+foUPsj79ONivVXCSymoh1MaN2xb6
	k/9BiI3qPCP47dP7tHWnDY18om0/xferxrARFoKAfc1mcbDz0SFyQ1XdLNXjlNGdlZqW
	bFERWQvFhLFt8iydtTn8vulDT1n0cbZuDi/2NLNTZTqdjy17A29ch7/ihkVFlpCLO+Ay
	iJ4ttlGN6Fz80DlVAMdQtL/lJpeq2pFMHbuSt8QLHk72Mg8P0ycXC/g0W3hJG7hWyZ4e
	fYocX8/vBTiyNH13RLJB2uNnOfz42/czLWKbyv6j28fESm0jclRUOq8hT6j/kIXyOTlL
	nsTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=L6zk+v+lgG9bo1h8cWReou3VaqroOY9PbShgMLMIpyM=;
	b=XBzT377T+BoLt3cJyh/OBSSQqTsITMV+xsU/5y0oCuSdUjvcpKomJ6dEhhsuu20Uvy
	RzuVg8GExXMScWljwx9szi6SMwnDbGumJUY/zshd+d7GywXtGKAwwYnPaVGNtDEBllA/
	i2fgDVpgProBtOPlbIkd9wF4YCGl53rmeTPxkaNsL6FvpQwSDqTZo+pRQYOWokDd9yAr
	lyEfD603Ntu1H/TEKhMcCA9UxHlrHSDl4thP3xsuqXJnvuDblw7lls7uSF1Zt/R8Jxzi
	AWAWGFWgQj8iv/HK0CD6dJauMLNOqoxy6mMMbnk1AAb48chr8IQiWKqoU4LmISCbXCVX
	vs1g==
X-Gm-Message-State: APjAAAWrikNhcfg8ZtNqA1PZtZ9Tju+h/Pnz8E0B647JRYmlnd91B/de
	P7xkueNAXRKksDTnHyjdC47k+Vwqzz6yelrs9/5GTdKq
X-Google-Smtp-Source: APXvYqxwb7RpXX7i0y3rvhj3DKOGXomlDlwYtFTasHC+BAK0h08LdxwN9zDeGZ/DctF60Ft6BrSoqkclmzNv+T4NsQs=
X-Received: by 2002:a17:906:708d:: with SMTP id
	b13mr24076133ejk.120.1557778245114; 
	Mon, 13 May 2019 13:10:45 -0700 (PDT)
MIME-Version: 1.0
References: <20190513133222.2373-1-jacob.kroon@gmail.com>
In-Reply-To: <20190513133222.2373-1-jacob.kroon@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 14 May 2019 03:10:33 +0700
Message-ID: <CAEaD8JOnMmhq4qR979iwu2Pr1AvBACSDZuZ5Dhe_5=o3KPgEVw@mail.gmail.com>
Subject: Re: [PATCH v5] probe: Support probing for GPT partition UUID with -g
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000f061be0588ca82d4"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Mon, 13 May 2019 20:10:52 -0000

--000000000000f061be0588ca82d4
Content-Type: text/plain; charset="UTF-8"

Ideally the option shouldn't be specific to GPT as other partmaps also have
stable IDs. I think it's better not to have short option at all

On Mon, 13 May 2019, 20:33 Jacob Kroon, <jacob.kroon@gmail.com> wrote:

> Linux supports root=PARTUUID=<partuuid> boot argument, so add
> support for probing it. Compared to the fs UUID, the partition
> UUID does not change when reformatting a partition.
>
> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> ---
>  docs/grub.texi             |  2 +-
>  grub-core/commands/probe.c | 34 ++++++++++++++++++++++++++++++++++
>  2 files changed, 35 insertions(+), 1 deletion(-)
>
> Changes since v4:
>  * Do endianess byte-swapping on the fly when formatting string
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index 308b25074..d85818744 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -4771,7 +4771,7 @@ a rest.
>  @node probe
>  @subsection probe
>
> -@deffn Command probe [@option{--set} var]
> @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label}
> device
> +@deffn Command probe [@option{--set} var]
> @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label}|@option{--part-uuid}
> device
>  Retrieve device information. If option @option{--set} is given, assign
> result
>  to variable @var{var}, otherwise print information on the screen.
>  @end deffn
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index 95d272287..b26cbe2cc 100644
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
> +    {"part-uuid",      'g', 0, N_("Determine GPT partition UUID."), 0, 0},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -98,6 +100,38 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc,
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
> +         grub_snprintf (val, sizeof(val),
> +
> "%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x",
> +                        grub_le_to_cpu32 (guid->data1),
> +                        grub_le_to_cpu16 (guid->data2),
> +                        grub_le_to_cpu16 (guid->data3),
> +                        guid->data4[0], guid->data4[1], guid->data4[2],
> +                        guid->data4[3], guid->data4[4], guid->data4[5],
> +                        guid->data4[6], guid->data4[7]);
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

--000000000000f061be0588ca82d4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"auto">Ideally the option shouldn&#39;t be spec=
ific to GPT as other partmaps also have stable IDs. I think it&#39;s better=
 not to have short option at all</div></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Mon, 13 May 2019, 20:33 Jacob Kroo=
n, &lt;<a href=3D"mailto:jacob.kroon@gmail.com" target=3D"_blank">jacob.kro=
on@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);paddin=
g-left:1ex">Linux supports root=3DPARTUUID=3D&lt;partuuid&gt; boot argument=
, so add<br>
support for probing it. Compared to the fs UUID, the partition<br>
UUID does not change when reformatting a partition.<br>
<br>
Signed-off-by: Jacob Kroon &lt;<a href=3D"mailto:jacob.kroon@gmail.com" rel=
=3D"noreferrer" target=3D"_blank">jacob.kroon@gmail.com</a>&gt;<br>
---<br>
=C2=A0docs/grub.texi=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0|=C2=A0=
 2 +-<br>
=C2=A0grub-core/commands/probe.c | 34 ++++++++++++++++++++++++++++++++++<br=
>
=C2=A02 files changed, 35 insertions(+), 1 deletion(-)<br>
<br>
Changes since v4:<br>
=C2=A0* Do endianess byte-swapping on the fly when formatting string<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index 308b25074..d85818744 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -4771,7 +4771,7 @@ a rest.<br>
=C2=A0@node probe<br>
=C2=A0@subsection probe<br>
<br>
-@deffn Command probe [@option{--set} var] @option{--driver}|@option{--part=
map}|@option{--fs}|@option{--fs-uuid}|@option{--label} device<br>
+@deffn Command probe [@option{--set} var] @option{--driver}|@option{--part=
map}|@option{--fs}|@option{--fs-uuid}|@option{--label}|@option{--part-uuid}=
 device<br>
=C2=A0Retrieve device information. If option @option{--set} is given, assig=
n result<br>
=C2=A0to variable @var{var}, otherwise print information on the screen.<br>
=C2=A0@end deffn<br>
diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c<br>
index 95d272287..b26cbe2cc 100644<br>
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
+=C2=A0 =C2=A0 {&quot;part-uuid&quot;,=C2=A0 =C2=A0 =C2=A0 &#39;g&#39;, 0, =
N_(&quot;Determine GPT partition UUID.&quot;), 0, 0},<br>
=C2=A0 =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br>
=C2=A0 =C2=A0};<br>
<br>
@@ -98,6 +100,38 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, c=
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
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0grub_snprintf (val, sizeof(val),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;%08x-%04x-%04x-%02x%02x-%02x%02x%02x%02x%02x%02x&quot;,<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_le_to_cpu32 (guid-&gt;data1),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_le_to_cpu16 (guid-&gt;data2),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 grub_le_to_cpu16 (guid-&gt;data3),<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid-&gt;data4[0], guid-&gt;data4[1], guid-&gt;data4[2],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid-&gt;data4[3], guid-&gt;data4[4], guid-&gt;data4[5],<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 guid-&gt;data4[6], guid-&gt;data4[7]);<br>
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
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer" target=3D"_blank">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000f061be0588ca82d4--

