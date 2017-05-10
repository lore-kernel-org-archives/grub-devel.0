Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d8aJU-0007js-7V
	for mharc-grub-devel@gnu.org; Wed, 10 May 2017 18:42:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55500)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8aJR-0007jl-65
	for grub-devel@gnu.org; Wed, 10 May 2017 18:42:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d8aJP-00046H-P2
	for grub-devel@gnu.org; Wed, 10 May 2017 18:42:29 -0400
Received: from mail-yb0-x234.google.com ([2607:f8b0:4002:c09::234]:36314)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d8aJP-000464-Ja
	for grub-devel@gnu.org; Wed, 10 May 2017 18:42:27 -0400
Received: by mail-yb0-x234.google.com with SMTP id s22so2480175ybe.3
	for <grub-devel@gnu.org>; Wed, 10 May 2017 15:42:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=0jAUiayuuQnvYa+2TWCbWZZkwt9KpfVYnUdX8CtQLSw=;
	b=pJCRPzBYAt8Eyknm8Ne09M1pXQQD7PQwCk6a+QMMXeLGA0HZRVxLafCXszFoI8+TRn
	Le9aobupqJ9Qn/pUJ9BLYkOxcFYcbkEqUNx61p/H1+/Jc5UTtgEUgNIj0qsw1Ntammvt
	jJESClVW3HrBygFDT3OOYlxjlug8fMYnPAF3qSLDUuUDbRz83kLXsxiFz0OYtqvWBQnH
	j5CmpsDJKZxtBydoh71X/PNsv5z1vDW8gDQmBE2EbqfJHhvRwaZL6xzT/kbvkUXN3O4j
	HYVybhrQJd6YVP/YBGmVIy4L+eiwLH9T+cOp25d3WPOytsCDEcQequGLTflfh23NJU/R
	JhWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=0jAUiayuuQnvYa+2TWCbWZZkwt9KpfVYnUdX8CtQLSw=;
	b=Aqp7oESyRftkN8O0LmhvxCdBEoOt7RWsSafe8PPWMRDAXhLdHfrziyLRANJvz2gteC
	ayiDz5GOo1PUScWOhQJdo5cy+7X+qHFORP7kdxAc/shRi8gVCTIk0MUv7t9SEJzlV4+M
	VnrQOc8iql8BMmla1nNxGVbnCOikSa/RM8ZIgBpEQyLtiFBpHHVciTxFPZ7OwA1RBqQA
	YgpiXpTxIPrDRedt3RS3ifFrVYXElk9wVFoMW6nSZxjVd0meoZJ4GPyt9byVp8YI+myr
	2FkXJk7+WHWVpY1u4ChOrC7V9n1ap6SMl3sIrF6ope7CBlnQhZM6b38XcYovYFwSjktV
	GOQw==
X-Gm-Message-State: AODbwcBjrITHP2tJQb6RxKfTw9QduzgFQWpoRVlnGYcnNG9CHD7Tjl/S
	j/5gJjyEQcuYBDzsDPGrzitqcRDBxg==
X-Received: by 10.37.196.69 with SMTP id u66mr7152493ybf.11.1494456146915;
	Wed, 10 May 2017 15:42:26 -0700 (PDT)
MIME-Version: 1.0
References: <cover.1467232724.git.eric.snowberg@oracle.com>
	<96643090207a64ea6be92fe09f17db96e2a8fff9.1467232724.git.eric.snowberg@oracle.com>
In-Reply-To: <96643090207a64ea6be92fe09f17db96e2a8fff9.1467232724.git.eric.snowberg@oracle.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 10 May 2017 22:42:16 +0000
Message-ID: <CAEaD8JPYuiPA4DJzpd=Ab2T=ZsApX6oXQ+bEPhqzg+TnWBV7PA@mail.gmail.com>
Subject: Re: [PATCH 02/15] sparc64: Add blocklist GPT support for SPARC
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Eric Snowberg <eric.snowberg@oracle.com>
Content-Type: multipart/alternative; boundary=94eb2c054ae4c4f788054f332f8b
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::234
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
X-List-Received-Date: Wed, 10 May 2017 22:42:31 -0000

--94eb2c054ae4c4f788054f332f8b
Content-Type: text/plain; charset=UTF-8

On Wed, Jun 29, 2016, 23:47 Eric Snowberg <eric.snowberg@oracle.com> wrote:

> Add block-list GPT support for SPARC.  The OBP "load" and "boot" methods
> are partition aware and neither command can see the partition table. Also
> neither command can address the entire physical disk. When the install
> happens,
> grub generates the block-list entries based on the beginning of the
> physical
> disk, not the beginning of the parition. This patch fixes the block-list
> entries so they match what OBP expects during boot for a GPT disk.
>
> T5 and above now supports GPT as well as VTOC.
>
> This patch has been tested on T5-2 and newer SPARC systems.
>
> Signed-off-by: Eric Snowberg <eric.snowberg@oracle.com>
> ---
>  grub-core/osdep/linux/blocklist.c |    5 +++++
>  util/setup.c                      |   12 +++++++++---
>  2 files changed, 14 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/osdep/linux/blocklist.c
> b/grub-core/osdep/linux/blocklist.c
> index c77d608..caf8d4e 100644
> --- a/grub-core/osdep/linux/blocklist.c
> +++ b/grub-core/osdep/linux/blocklist.c
> @@ -58,6 +58,11 @@ grub_install_get_blocklist (grub_device_t root_dev,
>    struct fiemap fie1;
>    int fd;
>
> +#ifdef __sparc__
> +  if (grub_strstr (container->partmap->name, "gpt"))
> +    container_start = 0;
> +#endif
> +
>
This makes ifdef conditional on platform of the tool, not of the binaries
and they can be different. Also there are several implementations of
blocklist retrieving for different platform. This condition needs to be
detected and adjusted for in the caller (setup)

>    /* Write the first two sectors of the core image onto the disk.  */
>    grub_util_info ("opening the core image `%s'", core_path);
>    fd = open (core_path, O_RDONLY);
> diff --git a/util/setup.c b/util/setup.c
> index 8aa5a39..5908498 100644
> --- a/util/setup.c
> +++ b/util/setup.c
> @@ -721,15 +721,21 @@ unable_to_embed:
>    {
>      char *buf, *ptr = core_img;
>      size_t len = core_size;
> -    grub_uint64_t blk;
> +    grub_uint64_t blk, offset = 0;
>      grub_partition_t container = core_dev->disk->partition;
>      grub_err_t err;
>
>      core_dev->disk->partition = 0;
> +#ifdef GRUB_SETUP_SPARC64
> +    {
> +      if (grub_strstr (container->partmap->name, "gpt"))
> +        offset = grub_partition_get_start (container);
> +    }
> +#endif
>
>      buf = xmalloc (core_size);
>      blk = bl.first_sector;
> -    err = grub_disk_read (core_dev->disk, blk, 0, GRUB_DISK_SECTOR_SIZE,
> buf);
> +    err = grub_disk_read (core_dev->disk, blk + offset, 0,
> GRUB_DISK_SECTOR_SIZE, buf);
>      if (err)
>        grub_util_error (_("cannot read `%s': %s"), core_dev->disk->name,
>                        grub_errmsg);
> @@ -748,7 +754,7 @@ unable_to_embed:
>         if (cur > len)
>           cur = len;
>
> -       err = grub_disk_read (core_dev->disk, blk, 0, cur, buf);
> +       err = grub_disk_read (core_dev->disk, blk + offset, 0, cur, buf);
>         if (err)
>           grub_util_error (_("cannot read `%s': %s"), core_dev->disk->name,
>                            grub_errmsg);
> --
> 1.7.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c054ae4c4f788054f332f8b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Jun 29, 2016, 2=
3:47 Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.com">eric.sno=
wberg@oracle.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" =
style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Add=
 block-list GPT support for SPARC.=C2=A0 The OBP &quot;load&quot; and &quot=
;boot&quot; methods<br>
are partition aware and neither command can see the partition table. Also<b=
r>
neither command can address the entire physical disk. When the install happ=
ens,<br>
grub generates the block-list entries based on the beginning of the physica=
l<br>
disk, not the beginning of the parition. This patch fixes the block-list<br=
>
entries so they match what OBP expects during boot for a GPT disk.<br>
<br>
T5 and above now supports GPT as well as VTOC.<br>
<br>
This patch has been tested on T5-2 and newer SPARC systems.<br>
<br>
Signed-off-by: Eric Snowberg &lt;<a href=3D"mailto:eric.snowberg@oracle.com=
" target=3D"_blank">eric.snowberg@oracle.com</a>&gt;<br>
---<br>
=C2=A0grub-core/osdep/linux/blocklist.c |=C2=A0 =C2=A0 5 +++++<br>
=C2=A0util/setup.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 |=C2=A0 =C2=A012 +++++++++---<br>
=C2=A02 files changed, 14 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/osdep/linux/blocklist.c b/grub-core/osdep/linux/bloc=
klist.c<br>
index c77d608..caf8d4e 100644<br>
--- a/grub-core/osdep/linux/blocklist.c<br>
+++ b/grub-core/osdep/linux/blocklist.c<br>
@@ -58,6 +58,11 @@ grub_install_get_blocklist (grub_device_t root_dev,<br>
=C2=A0 =C2=A0struct fiemap fie1;<br>
=C2=A0 =C2=A0int fd;<br>
<br>
+#ifdef __sparc__<br>
+=C2=A0 if (grub_strstr (container-&gt;partmap-&gt;name, &quot;gpt&quot;))<=
br>
+=C2=A0 =C2=A0 container_start =3D 0;<br>
+#endif<br>
+<br></blockquote></div><div>This makes ifdef conditional on platform of th=
e tool, not of the binaries and they can be different. Also there are sever=
al implementations of blocklist retrieving for different platform. This con=
dition needs to be detected and adjusted for in the caller (setup)</div><di=
v class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0 =C2=A0/* Write the first two sectors of the core image onto the disk=
.=C2=A0 */<br>
=C2=A0 =C2=A0grub_util_info (&quot;opening the core image `%s&#39;&quot;, c=
ore_path);<br>
=C2=A0 =C2=A0fd =3D open (core_path, O_RDONLY);<br>
diff --git a/util/setup.c b/util/setup.c<br>
index 8aa5a39..5908498 100644<br>
--- a/util/setup.c<br>
+++ b/util/setup.c<br>
@@ -721,15 +721,21 @@ unable_to_embed:<br>
=C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0char *buf, *ptr =3D core_img;<br>
=C2=A0 =C2=A0 =C2=A0size_t len =3D core_size;<br>
-=C2=A0 =C2=A0 grub_uint64_t blk;<br>
+=C2=A0 =C2=A0 grub_uint64_t blk, offset =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0grub_partition_t container =3D core_dev-&gt;disk-&gt;pa=
rtition;<br>
=C2=A0 =C2=A0 =C2=A0grub_err_t err;<br>
<br>
=C2=A0 =C2=A0 =C2=A0core_dev-&gt;disk-&gt;partition =3D 0;<br>
+#ifdef GRUB_SETUP_SPARC64<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_strstr (container-&gt;partmap-&gt;name, &quo=
t;gpt&quot;))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 offset =3D grub_partition_get_start (container=
);<br>
+=C2=A0 =C2=A0 }<br>
+#endif<br>
<br>
=C2=A0 =C2=A0 =C2=A0buf =3D xmalloc (core_size);<br>
=C2=A0 =C2=A0 =C2=A0blk =3D bl.first_sector;<br>
-=C2=A0 =C2=A0 err =3D grub_disk_read (core_dev-&gt;disk, blk, 0, GRUB_DISK=
_SECTOR_SIZE, buf);<br>
+=C2=A0 =C2=A0 err =3D grub_disk_read (core_dev-&gt;disk, blk + offset, 0, =
GRUB_DISK_SECTOR_SIZE, buf);<br>
=C2=A0 =C2=A0 =C2=A0if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_util_error (_(&quot;cannot read `%s&#39;: %=
s&quot;), core_dev-&gt;disk-&gt;name,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0grub_errmsg);<br>
@@ -748,7 +754,7 @@ unable_to_embed:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (cur &gt; len)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 cur =3D len;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_disk_read (core_dev-&gt;disk, blk,=
 0, cur, buf);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0err =3D grub_disk_read (core_dev-&gt;disk, blk =
+ offset, 0, cur, buf);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 if (err)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_util_error (_(&quot;cannot read `%s=
&#39;: %s&quot;), core_dev-&gt;disk-&gt;name,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0grub_errmsg);<br>
--<br>
1.7.1<br>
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

--94eb2c054ae4c4f788054f332f8b--

