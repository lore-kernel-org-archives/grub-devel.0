Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eOq9Q-0006Qk-CS
	for mharc-grub-devel@gnu.org; Tue, 12 Dec 2017 14:23:36 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55024)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1eOq9M-0006P4-OB
	for grub-devel@gnu.org; Tue, 12 Dec 2017 14:23:34 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1eOq9L-0002Cr-4G
	for grub-devel@gnu.org; Tue, 12 Dec 2017 14:23:32 -0500
Received: from mail-oi0-x242.google.com ([2607:f8b0:4003:c06::242]:33602)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1eOq9K-0002CW-TN
	for grub-devel@gnu.org; Tue, 12 Dec 2017 14:23:31 -0500
Received: by mail-oi0-x242.google.com with SMTP id w131so14772584oiw.0
	for <grub-devel@gnu.org>; Tue, 12 Dec 2017 11:23:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=kf5F8gKn8CZRzL4PH5dZvnGMEvtW/AVV49xvVNIKjIw=;
	b=Qo9ty8lNUH9Mw1bCVT/N3tGyWOa1tbR0ILTilkI9umjyHEYMKYhAOY2vhsNR6Bzdla
	Y/Jgjm1beoQowDI8/gpL7SBVBCu722G/lz66C0uQDbFvvIjUG3mfJrO0AgFM4Fn6oBbK
	QbCLjGOGvJj0/2UqqoO1pTUVmS9NFiDU3VU19Jur0Hr5h/9cfLrqYeb1QYEOH0zqj9VJ
	IH8fQoaWNNoS8zVfLUXc4rSJElneE5dVzTgl0jYktvjnc1jcP8OLaExA8VPhR3iXZca1
	AssPsRrO29HX5/p6UfsADqr/jdLIU5Seu84JNtRoatOBIWbCEb0zQcJ7WIOpxZ5/nYRy
	+wMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=kf5F8gKn8CZRzL4PH5dZvnGMEvtW/AVV49xvVNIKjIw=;
	b=cCYVlG40SHKzwoCpQrUsknAzU5hfpyUyn1c4Y8u9UGJg95OFwkrQYAB9paKQF851DD
	zFuwuOXNIfTn0xG6DKXBwSsmt6Az6gI5z7qZ94Y/PfbEMM5M1gwJpPZSKaFAlzHWlBAA
	56Ixu31LOdb42qrNyqExA3hQ9EHacGULNlRbeWDhGN6X1ysfwVNfnCv+6ze8nnnMKaer
	Peh3wDfFgHnp3Lz3h7HS8hS3YUBvIn5qzzMU1CHZO6xSetm0t1nXEFFrpW8QggV5w7Yy
	uGz+76dSimlG0nGmRFM46JWrboxzjkzspawXHiYNVlOPb0VaKh94MyRW7ZGfQphA5bWA
	hfFg==
X-Gm-Message-State: AKGB3mJotEtcRmZMWZYgSDGwhLN8QZ4f7BelM5riCIKLZ4vQkL3CijW2
	qgqE+7EXxB6y3Kg4f7otVnUc1DCuPSmmsXXcKsXwRQ==
X-Google-Smtp-Source: ACJfBouh6kZQ2k89Zpqpbjvve2VzU4QBhn6OfGbePo8sB0TxucJEVGeFvbCyh0zMLmYnSFzuLwVenl+2grSkQ1OQfCQ=
X-Received: by 10.202.214.203 with SMTP id n194mr3673230oig.195.1513106609705; 
	Tue, 12 Dec 2017 11:23:29 -0800 (PST)
MIME-Version: 1.0
References: <20171212175536.29775-1-carlo@caione.org>
In-Reply-To: <20171212175536.29775-1-carlo@caione.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 12 Dec 2017 19:23:19 +0000
Message-ID: <CAEaD8JMVKR2jvp5=aEQiSFpgfdMB3eeABaaOOHk7ZsavEtcpfg@mail.gmail.com>
Subject: Re: [PATCH] grub-core/commands/probe.c: Add bootable parameter
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Carlo Caione <carlo@endlessm.com>, linux@endlessm.com
Content-Type: multipart/alternative; boundary="001a113d20aefa9f5a0560299515"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::242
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
X-List-Received-Date: Tue, 12 Dec 2017 19:23:34 -0000

--001a113d20aefa9f5a0560299515
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 12, 2017, 09:56 Carlo Caione <carlo@caione.org> wrote:

> From: Carlo Caione <carlo@endlessm.com>
>
> Sometimes we are interested in checking whether an msdos partition has
> the boot flag set. Introduce a new parameter to the probe command to
> check this.
>
> Signed-off-by: Carlo Caione <carlo@endlessm.com>
> ---
>  grub-core/commands/probe.c | 18 ++++++++++++++++++
>  grub-core/partmap/msdos.c  |  1 +
>  include/grub/partition.h   |  3 +++
>  3 files changed, 22 insertions(+)
>
> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> index cf2793e1d..22d1c5660 100644
> --- a/grub-core/commands/probe.c
> +++ b/grub-core/commands/probe.c
> @@ -31,6 +31,7 @@
>  #include <grub/env.h>
>  #include <grub/extcmd.h>
>  #include <grub/i18n.h>
> +#include <grub/msdos_partition.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."),
> 0, 0},
>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
> +    {"bootable",       'b', 0, N_("Determine if bootable / active flag is
> set."), 0, 0},
>      {0, 0, 0, 0, 0, 0}
>    };
>
> @@ -154,6 +156,22 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc,
> char **args)
>        grub_device_close (dev);
>        return GRUB_ERR_NONE;
>      }
> +  if (state[6].set)
> +    {
> +      const char *val = "none";
> +      if (dev->disk &&
> +          dev->disk->partition &&
> +          dev->disk->partition->msdostype !=
> GRUB_PC_PARTITION_TYPE_GPT_DISK &&
> +          grub_strcmp (dev->disk->partition->partmap->name, "msdos") == 0)
> +      if (dev->disk->partition->flag & 0x80)
> +        val = "bootable";
> +      if (state[0].set)
> +        grub_env_set (state[0].arg, val);
> +      else
> +        grub_printf ("%s", val);
> +      grub_device_close (dev);
> +      return GRUB_ERR_NONE;
> +    }
>    grub_device_close (dev);
>    return grub_error (GRUB_ERR_BAD_ARGUMENT, "unrecognised target");
>  }
> diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c
> index 6d4b455a1..6c13c6b8b 100644
> --- a/grub-core/partmap/msdos.c
> +++ b/grub-core/partmap/msdos.c
> @@ -180,6 +180,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,
>           p.len = grub_le_to_cpu32 (e->length)
>             << (disk->log_sector_size - GRUB_DISK_SECTOR_BITS);
>           p.msdostype = e->type;
> +         p.flag = e->flag;
>
part_msdos is too size-sensitive. Please don't add anything there. Just
reread the sector with MBR or EBR in probing.

>
>           grub_dprintf ("partition",
>                         "partition %d: flag 0x%x, type 0x%x, start 0x%llx,
> len 0x%llx\n",
> diff --git a/include/grub/partition.h b/include/grub/partition.h
> index 7adb7ec6e..d450415e0 100644
> --- a/include/grub/partition.h
> +++ b/include/grub/partition.h
> @@ -87,6 +87,9 @@ struct grub_partition
>    /* The type of partition whne it's on MSDOS.
>       Used for embedding detection.  */
>    grub_uint8_t msdostype;
> +
> +  /* Partition flag */
> +  grub_uint8_t flag;
>  };
>
>  grub_partition_t EXPORT_FUNC(grub_partition_probe) (struct grub_disk
> *disk,
> --
> 2.14.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a113d20aefa9f5a0560299515
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Dec 12, 2017, 0=
9:56 Carlo Caione &lt;<a href=3D"mailto:carlo@caione.org">carlo@caione.org<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Carlo Caione &=
lt;<a href=3D"mailto:carlo@endlessm.com" target=3D"_blank">carlo@endlessm.c=
om</a>&gt;<br>
<br>
Sometimes we are interested in checking whether an msdos partition has<br>
the boot flag set. Introduce a new parameter to the probe command to<br>
check this.<br>
<br>
Signed-off-by: Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com" targe=
t=3D"_blank">carlo@endlessm.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/probe.c | 18 ++++++++++++++++++<br>
=C2=A0grub-core/partmap/msdos.c=C2=A0 |=C2=A0 1 +<br>
=C2=A0include/grub/partition.h=C2=A0 =C2=A0|=C2=A0 3 +++<br>
=C2=A03 files changed, 22 insertions(+)<br>
<br>
diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c<br>
index cf2793e1d..22d1c5660 100644<br>
--- a/grub-core/commands/probe.c<br>
+++ b/grub-core/commands/probe.c<br>
@@ -31,6 +31,7 @@<br>
=C2=A0#include &lt;grub/env.h&gt;<br>
=C2=A0#include &lt;grub/extcmd.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/msdos_partition.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =3D<br>
=C2=A0 =C2=A0 =C2=A0{&quot;fs&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0&#39;f&#39;, 0, N_(&quot;Determine filesystem type.&quot;), 0, 0}=
,<br>
=C2=A0 =C2=A0 =C2=A0{&quot;fs-uuid&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 &#39;u&#39;, 0, N_(&quot;Determine filesystem UUID.&q=
uot;), 0, 0},<br>
=C2=A0 =C2=A0 =C2=A0{&quot;label&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &=
#39;l&#39;, 0, N_(&quot;Determine filesystem label.&quot;), 0, 0},<br>
+=C2=A0 =C2=A0 {&quot;bootable&quot;,=C2=A0 =C2=A0 =C2=A0 =C2=A0&#39;b&#39;=
, 0, N_(&quot;Determine if bootable / active flag is set.&quot;), 0, 0},<br=
>
=C2=A0 =C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br>
=C2=A0 =C2=A0};<br>
<br>
@@ -154,6 +156,22 @@ grub_cmd_probe (grub_extcmd_context_t ctxt, int argc, =
char **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_device_close (dev);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0return GRUB_ERR_NONE;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
+=C2=A0 if (state[6].set)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 const char *val =3D &quot;none&quot;;<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition &amp;&amp;<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dev-&gt;disk-&gt;partition-&gt;msdostyp=
e !=3D GRUB_PC_PARTITION_TYPE_GPT_DISK &amp;&amp;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_strcmp (dev-&gt;disk-&gt;partition=
-&gt;partmap-&gt;name, &quot;msdos&quot;) =3D=3D 0)<br>
+=C2=A0 =C2=A0 =C2=A0 if (dev-&gt;disk-&gt;partition-&gt;flag &amp; 0x80)<b=
r>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 val =3D &quot;bootable&quot;;<br>
+=C2=A0 =C2=A0 =C2=A0 if (state[0].set)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_env_set (state[0].arg, val);<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;%s&quot;, val);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_device_close (dev);<br>
+=C2=A0 =C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
+=C2=A0 =C2=A0 }<br>
=C2=A0 =C2=A0grub_device_close (dev);<br>
=C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, &quot;unrecognised t=
arget&quot;);<br>
=C2=A0}<br>
diff --git a/grub-core/partmap/msdos.c b/grub-core/partmap/msdos.c<br>
index 6d4b455a1..6c13c6b8b 100644<br>
--- a/grub-core/partmap/msdos.c<br>
+++ b/grub-core/partmap/msdos.c<br>
@@ -180,6 +180,7 @@ grub_partition_msdos_iterate (grub_disk_t disk,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p.len =3D grub_le_to_cpu32 (e-&gt;length=
)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;&lt; (disk-&gt;log_sector_siz=
e - GRUB_DISK_SECTOR_BITS);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p.msdostype =3D e-&gt;type;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0p.flag =3D e-&gt;flag;<br></blockquote><=
/div><div>part_msdos is too size-sensitive. Please don&#39;t add anything t=
here. Just reread the sector with MBR or EBR in probing.</div><div class=3D=
"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex">
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_dprintf (&quot;partition&quot;,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 &quot;partition %d: flag 0x%x, type 0x%x, start 0x%llx, len 0x%l=
lx\n&quot;,<br>
diff --git a/include/grub/partition.h b/include/grub/partition.h<br>
index 7adb7ec6e..d450415e0 100644<br>
--- a/include/grub/partition.h<br>
+++ b/include/grub/partition.h<br>
@@ -87,6 +87,9 @@ struct grub_partition<br>
=C2=A0 =C2=A0/* The type of partition whne it&#39;s on MSDOS.<br>
=C2=A0 =C2=A0 =C2=A0 Used for embedding detection.=C2=A0 */<br>
=C2=A0 =C2=A0grub_uint8_t msdostype;<br>
+<br>
+=C2=A0 /* Partition flag */<br>
+=C2=A0 grub_uint8_t flag;<br>
=C2=A0};<br>
<br>
=C2=A0grub_partition_t EXPORT_FUNC(grub_partition_probe) (struct grub_disk =
*disk,<br>
--<br>
2.14.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a113d20aefa9f5a0560299515--

