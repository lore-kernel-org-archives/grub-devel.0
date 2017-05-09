Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d7z4W-00085O-Kw
	for mharc-grub-devel@gnu.org; Tue, 09 May 2017 02:56:36 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54353)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7z4T-00084z-OU
	for grub-devel@gnu.org; Tue, 09 May 2017 02:56:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d7z4S-0003kt-PU
	for grub-devel@gnu.org; Tue, 09 May 2017 02:56:33 -0400
Received: from mail-yw0-x243.google.com ([2607:f8b0:4002:c05::243]:34319)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d7z4S-0003ki-In
	for grub-devel@gnu.org; Tue, 09 May 2017 02:56:32 -0400
Received: by mail-yw0-x243.google.com with SMTP id 17so6715014ywk.1
	for <grub-devel@gnu.org>; Mon, 08 May 2017 23:56:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=9c9Hn2JcqHej6XMNuhEWMoCbwNOXBSKOKSQgG1362KE=;
	b=b7vMns4WO9f5RwaKai2ViU0/RgZWWdaRFYnV0RMFl4VnyIwkVqvtPmx4bstPEJ9r3v
	OveCbhzZvIRwsclbDuyUVIJrLgp/1dRJ8gDSj0Y4uR7iBLMwMQxHiiC615klJfnTGuG4
	Zk9BFsVI1MnIDwILa2jbMux5VYoKNM0OliAKzeJpuT3VCcPf6lV/ezNr57dBrUpHwg8n
	nRrF9fVf0NePIeZvGLWWHcvI3GVKUZSdMPUizK5inlZ+14ka3h6pc+WzUYQGIaNT20ge
	SZdUPCP2X8zfBwVFDUXiRBfkf8k1IKj/dtUgsi2RjYlW251iaHdABcy930fg9LiDPpZ6
	2ZvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=9c9Hn2JcqHej6XMNuhEWMoCbwNOXBSKOKSQgG1362KE=;
	b=K341G/pLlsEI9wrspDJ/crq5r2yBgRl6R/YaAtL/ZCu4wXKRsW6VEkCM3ZkpEeXQg8
	e43iaktv667I2bVgYrH4JXX5atzhGodxanE7r6QJjvbTi0Umm+mv5udvkH0HYpYJt28q
	p/Q6/CnFlsQcHA6l9JDBR19MrRvfgJjeV3gAvwueu5vSGaiCUcOHKhOBpJ5fExdG/qBc
	K1H9wvE5aCbUnpTieSQxIwdRUFQiq45xb8gx5NydL6S9au+qF+sjieYjIEEJd/bodvby
	378iZSiVIzCXDzrfVSa5kIX6KU+C39qFHbudOZZfqZrehOZ9ws55dB73k//97w9/5KG0
	iFxQ==
X-Gm-Message-State: AODbwcBaZaC8/4xZzhIUJVSXOaSh3mDGCJQVchauHO1vZdcVc7jHCXY0
	UYDqy+OYaCY9B1WaeGWBSXF93iUGyg==
X-Received: by 10.129.160.207 with SMTP id x198mr14183824ywg.253.1494312991765;
	Mon, 08 May 2017 23:56:31 -0700 (PDT)
MIME-Version: 1.0
References: <20170502070627.11389-1-fu.wei@linaro.org>
	<20170502070627.11389-2-fu.wei@linaro.org>
In-Reply-To: <20170502070627.11389-2-fu.wei@linaro.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 09 May 2017 06:56:20 +0000
Message-ID: <CAEaD8JN8cSOKSNqpjWFhgVu5f0c6efi0nqjsW7hyy65GiuH8Hg@mail.gmail.com>
Subject: Re: [PATCH v7 1/3] arm64: add "--nounzip" option support in
	xen_module command
To: fu.wei@linaro.org, dkiper@net-space.pl, grub-devel@gnu.org, 
	arvidjaar@gmail.com
Cc: linaro-uefi@lists.linaro.org, Ian.Campbell@citrix.com, 
	julien.grall@arm.com, xen-devel@lists.xensource.com, jcm@redhat.com, 
	leif.lindholm@linaro.org, sstabellini@kernel.org
Content-Type: multipart/alternative; boundary=94eb2c07f6680eb9f7054f11db91
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::243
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
X-List-Received-Date: Tue, 09 May 2017 06:56:35 -0000

--94eb2c07f6680eb9f7054f11db91
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le Tue, May 2, 2017 =C3=A0 9:06 AM, <fu.wei@linaro.org> a =C3=A9crit :

> From: Fu Wei <fu.wei@linaro.org>
>
> This patch adds "--nounzip" option support in order to
> be compatible with the module command of multiboot on other architecture,
> by this way we can simplify grub-mkconfig support code.
>
> This patch also allow us to use zip compressed module(like Linux kernel
> "vmlinuz*" for Dom0).
>
> Signed-off-by: Fu Wei <fu.wei@linaro.org>
> ---
>  grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
>
> diff --git a/grub-core/loader/arm64/xen_boot.c
> b/grub-core/loader/arm64/xen_boot.c
> index a914eb8..0878364 100644
> --- a/grub-core/loader/arm64/xen_boot.c
> +++ b/grub-core/loader/arm64/xen_boot.c
> @@ -20,6 +20,7 @@
>  #include <grub/charset.h>
>  #include <grub/command.h>
>  #include <grub/err.h>
> +#include <grub/env.h>
>
This looks like spurious hunk.

>  #include <grub/file.h>
>  #include <grub/fdt.h>
>  #include <grub/list.h>
> @@ -379,6 +380,20 @@ grub_cmd_xen_module (grub_command_t cmd
> __attribute__((unused)),
>
>    struct xen_boot_binary *module =3D NULL;
>    grub_file_t file =3D 0;
> +  int nounzip =3D 0;
> +
> +  if (!argc)
> +    {
> +      grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> +      goto fail;
> +    }
> +
> +  if (grub_strcmp (argv[0], "--nounzip") =3D=3D 0)
> +    {
> +      argv++;
> +      argc--;
> +      nounzip =3D 1;
> +    }
>
>    if (!argc)
>      {
> @@ -403,6 +418,8 @@ grub_cmd_xen_module (grub_command_t cmd
> __attribute__((unused)),
>
>    grub_dprintf ("xen_loader", "Init module and node info\n");
>
> +  if (nounzip)
> +    grub_file_filter_disable_compression ();
>    file =3D grub_file_open (argv[0]);
>    if (!file)
>      goto fail;
> --
> 2.9.3
>
>

--94eb2c07f6680eb9f7054f11db91
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le=C2=
=A0Tue, May 2, 2017 =C3=A0=C2=A09:06 AM, &lt;<a href=3D"mailto:fu.wei@linar=
o.org">fu.wei@linaro.org</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;=
padding-left:1ex">From: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org" tar=
get=3D"_blank">fu.wei@linaro.org</a>&gt;<br>
<br>
This patch adds &quot;--nounzip&quot; option support in order to<br>
be compatible with the module command of multiboot on other architecture,<b=
r>
by this way we can simplify grub-mkconfig support code.<br>
<br>
This patch also allow us to use zip compressed module(like Linux kernel<br>
&quot;vmlinuz*&quot; for Dom0).<br>
<br>
Signed-off-by: Fu Wei &lt;<a href=3D"mailto:fu.wei@linaro.org" target=3D"_b=
lank">fu.wei@linaro.org</a>&gt;<br>
---<br>
=C2=A0grub-core/loader/arm64/xen_boot.c | 17 +++++++++++++++++<br>
=C2=A01 file changed, 17 insertions(+)<br>
<br>
diff --git a/grub-core/loader/arm64/xen_boot.c b/grub-core/loader/arm64/xen=
_boot.c<br>
index a914eb8..0878364 100644<br>
--- a/grub-core/loader/arm64/xen_boot.c<br>
+++ b/grub-core/loader/arm64/xen_boot.c<br>
@@ -20,6 +20,7 @@<br>
=C2=A0#include &lt;grub/charset.h&gt;<br>
=C2=A0#include &lt;grub/command.h&gt;<br>
=C2=A0#include &lt;grub/err.h&gt;<br>
+#include &lt;grub/env.h&gt;<br></blockquote><div>This looks like spurious =
hunk.=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
=C2=A0#include &lt;grub/file.h&gt;<br>
=C2=A0#include &lt;grub/fdt.h&gt;<br>
=C2=A0#include &lt;grub/list.h&gt;<br>
@@ -379,6 +380,20 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__(=
(unused)),<br>
<br>
=C2=A0 =C2=A0struct xen_boot_binary *module =3D NULL;<br>
=C2=A0 =C2=A0grub_file_t file =3D 0;<br>
+=C2=A0 int nounzip =3D 0;<br>
+<br>
+=C2=A0 if (!argc)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;filename =
expected&quot;));<br>
+=C2=A0 =C2=A0 =C2=A0 goto fail;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 if (grub_strcmp (argv[0], &quot;--nounzip&quot;) =3D=3D 0)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 argv++;<br>
+=C2=A0 =C2=A0 =C2=A0 argc--;<br>
+=C2=A0 =C2=A0 =C2=A0 nounzip =3D 1;<br>
+=C2=A0 =C2=A0 }<br>
<br>
=C2=A0 =C2=A0if (!argc)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
@@ -403,6 +418,8 @@ grub_cmd_xen_module (grub_command_t cmd __attribute__((=
unused)),<br>
<br>
=C2=A0 =C2=A0grub_dprintf (&quot;xen_loader&quot;, &quot;Init module and no=
de info\n&quot;);<br>
<br>
+=C2=A0 if (nounzip)<br>
+=C2=A0 =C2=A0 grub_file_filter_disable_compression ();<br>
=C2=A0 =C2=A0file =3D grub_file_open (argv[0]);<br>
=C2=A0 =C2=A0if (!file)<br>
=C2=A0 =C2=A0 =C2=A0goto fail;<br>
--<br>
2.9.3<br>
<br>
</blockquote></div></div>

--94eb2c07f6680eb9f7054f11db91--

