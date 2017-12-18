Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eR47m-0000i9-Bz
	for mharc-grub-devel@gnu.org; Mon, 18 Dec 2017 17:43:06 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58366)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1eR47j-0000fV-8x
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:43:04 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1eR47h-0006DS-LQ
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:43:03 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:36651)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1eR47h-0006Cz-ER
	for grub-devel@gnu.org; Mon, 18 Dec 2017 17:43:01 -0500
Received: by mail-ot0-x244.google.com with SMTP id d5so14774475oti.3
	for <grub-devel@gnu.org>; Mon, 18 Dec 2017 14:43:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=ejQtJ0CJCmETLRHqNplqhfxJV9swX4bLA0sEk9px0J4=;
	b=uDV56uhZd/5VBpKhXnpSGpaCBQ6Jxcn6fkTwYUY7JjxpNnchXdJ9fsVWc0StYHQ4al
	m0JqaRiXujAinZgLyR4HRrgW833QLUye5rGNydrQsX57ezxiItwxHV/W3aruqZK9D091
	j0scEFbTyAXor5/HyWOUB2EWLIS9GGXIFbGQpbgYGBwQtgFUDQPn61qoy9wscNBywZzb
	2VddqhIyAClMNna24fm/s0viBiCBquuIrZ7rYyhiLC0+xGysU7PTncxIaOqFV879qiHM
	9Pl8fQ3vnNCb7UpLMJ4twm6nCEUAL/EzyF3aINOnXfUz6t7yOI4Bs4bl9ovYAmTflygy
	3csA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=ejQtJ0CJCmETLRHqNplqhfxJV9swX4bLA0sEk9px0J4=;
	b=ieIhEJa9lzfRId32mlf4d1m1SNsfYmKdmT3BsIeGP/WV9oDsIPXDBlquGyTzpj5mDV
	asgJwrdexxmy9LwUc+Sxu/m3UOOnBvhsyfShVOrqXDrakGlhIi+LgdjWihaPwcs4SFeV
	5uhd82AaRntobXXDkoPgFol3eX9O+xAveGY8HmOpDxorkeXTdCeuj+Q+Hx+SeCeDv8O/
	FpTbtLM3a8gNsWMl/85hUvH0oDpwS3MFEpHzUZtkcp5x4YhXSFeirEvr8YNQGCxPkVkH
	/GMFsWfGgWIiGDkiQzmKy1VwCosxVB6BFTXUQpG6DLs4hXIodqBTzcG9mGw+2BqNbeJn
	q7Gg==
X-Gm-Message-State: AKGB3mKnYYwHaWOruyHPxyN/5fndaOE+8TyiE/v96vf9yHOa/yayQGRn
	5D1FZ1ebQ3AuQCTZZB7vCq17gwdHikoKh9crv+9vZw==
X-Google-Smtp-Source: ACJfBouDgVvblZdtQBDK82FkIkZ4i4xStJBFlgiey0G9e5SBT2SYFqC59bYzzFjsatQVV2FO9p4fE1FnAMatzogw16s=
X-Received: by 10.157.74.54 with SMTP id h51mr938394otf.321.1513636979962;
	Mon, 18 Dec 2017 14:42:59 -0800 (PST)
MIME-Version: 1.0
References: <20171214115908.11207-1-carlo@caione.org>
In-Reply-To: <20171214115908.11207-1-carlo@caione.org>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 18 Dec 2017 22:42:49 +0000
Message-ID: <CAEaD8JNSACyw=7i0KAWST7Uv21dcV2F2cUan=sEJg43-GJ1Hxw@mail.gmail.com>
Subject: Re: [PATCH] hexdump: Add parameter to save output to variable
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Carlo Caione <carlo@endlessm.com>, linux@endlessm.com
Content-Type: multipart/alternative; boundary="001a114f34c682766f0560a512f1"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::244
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
X-List-Received-Date: Mon, 18 Dec 2017 22:43:05 -0000

--001a114f34c682766f0560a512f1
Content-Type: text/plain; charset="UTF-8"

On Thu, Dec 14, 2017, 07:00 Carlo Caione <carlo@caione.org> wrote:

> From: Carlo Caione <carlo@endlessm.com>
>
> In endless we are using hexdump to read into the hiberfil.sys windows
> file to detect if windows is hybernated or not.
>
> With this patch we introduce a new parameter to hexdump to enable the
> possibility to save the output to a variable.
>
Why not use the hibercheck command for this?

>
> Signed-off-by: Carlo Caione <carlo@endlessm.com>
> ---
>  grub-core/commands/hexdump.c | 42
> ++++++++++++++++++++++++++++++++++++++++--
>  1 file changed, 40 insertions(+), 2 deletions(-)
>
> diff --git a/grub-core/commands/hexdump.c b/grub-core/commands/hexdump.c
> index 4c884b3a1..e6517ad57 100644
> --- a/grub-core/commands/hexdump.c
> +++ b/grub-core/commands/hexdump.c
> @@ -24,6 +24,7 @@
>  #include <grub/lib/hexdump.h>
>  #include <grub/extcmd.h>
>  #include <grub/i18n.h>
> +#include <grub/env.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -31,6 +32,8 @@ static const struct grub_arg_option options[] = {
>    {"skip", 's', 0, N_("Skip offset bytes from the beginning of file."), 0,
>     ARG_TYPE_INT},
>    {"length", 'n', 0, N_("Read only LENGTH bytes."), 0, ARG_TYPE_INT},
> +  {"set", 't', 0, N_("Set a variable to return value."), N_("VARNAME"),
> +   ARG_TYPE_STRING},
>    {0, 0, 0, 0, 0, 0}
>  };
>
> @@ -42,6 +45,8 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc,
> char **args)
>    grub_ssize_t size, length;
>    grub_disk_addr_t skip;
>    int namelen;
> +  char *var_buf = NULL;
> +  char *var_p = NULL;
>
>    if (argc != 1)
>      return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("filename expected"));
> @@ -50,6 +55,14 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc,
> char **args)
>    skip = (state[0].set) ? grub_strtoull (state[0].arg, 0, 0) : 0;
>    length = (state[1].set) ? grub_strtoul (state[1].arg, 0, 0) : 256;
>
> +  if (state[2].set)
> +    {
> +      var_buf = grub_malloc (length + 1);
> +      if (! var_buf)
> +        return grub_errno;
> +      var_p = var_buf;
> +    }
> +
>    if (!grub_strcmp (args[0], "(mem)"))
>      hexdump (skip, (char *) (grub_addr_t) skip, length);
>    else if ((args[0][0] == '(') && (args[0][namelen - 1] == ')'))
> @@ -76,7 +89,13 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc,
> char **args)
>            if (grub_disk_read (disk, sector, ofs, len, buf))
>              break;
>
> -          hexdump (skip, buf, len);
> +          if (state[2].set)
> +            {
> +              grub_memcpy (var_p, buf, len);
> +              var_p += len;
> +            }
> +          else
> +            hexdump (skip, buf, len);
>
>            ofs = 0;
>            skip += len;
> @@ -101,7 +120,15 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int
> argc, char **args)
>           unsigned long len;
>
>           len = ((length) && (size > length)) ? length : size;
> -         hexdump (skip, buf, len);
> +
> +          if (state[2].set)
> +            {
> +              grub_memcpy (var_p, buf, len);
> +              var_p += len;
> +            }
> +          else
> +            hexdump (skip, buf, len);
> +
>           skip += len;
>           if (length)
>             {
> @@ -114,6 +141,17 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int
> argc, char **args)
>        grub_file_close (file);
>      }
>
> +  if (state[2].set)
> +    {
> +      grub_ssize_t i;
> +
> +      *var_p = 0;
> +      for (i = 0; i < length - 1; i++)
> +        var_buf[i] = ((var_buf[i] >= 32) && (var_buf[i] < 127)) ?
> var_buf[i] : '.';
> +
> +      grub_env_set(state[2].arg, var_buf);
> +    }
> +
>    return 0;
>  }
>
> --
> 2.14.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114f34c682766f0560a512f1
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Thu, Dec 14, 2017, 0=
7:00 Carlo Caione &lt;<a href=3D"mailto:carlo@caione.org">carlo@caione.org<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: Carlo Caione &=
lt;<a href=3D"mailto:carlo@endlessm.com" target=3D"_blank">carlo@endlessm.c=
om</a>&gt;<br>
<br>
In endless we are using hexdump to read into the hiberfil.sys windows<br>
file to detect if windows is hybernated or not.<br>
<br>
With this patch we introduce a new parameter to hexdump to enable the<br>
possibility to save the output to a variable.<br></blockquote></div><div>Wh=
y not use the hibercheck command for this?</div><div class=3D"gmail_quote">=
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
Signed-off-by: Carlo Caione &lt;<a href=3D"mailto:carlo@endlessm.com" targe=
t=3D"_blank">carlo@endlessm.com</a>&gt;<br>
---<br>
=C2=A0grub-core/commands/hexdump.c | 42 +++++++++++++++++++++++++++++++++++=
+++++--<br>
=C2=A01 file changed, 40 insertions(+), 2 deletions(-)<br>
<br>
diff --git a/grub-core/commands/hexdump.c b/grub-core/commands/hexdump.c<br=
>
index 4c884b3a1..e6517ad57 100644<br>
--- a/grub-core/commands/hexdump.c<br>
+++ b/grub-core/commands/hexdump.c<br>
@@ -24,6 +24,7 @@<br>
=C2=A0#include &lt;grub/lib/hexdump.h&gt;<br>
=C2=A0#include &lt;grub/extcmd.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/env.h&gt;<br>
<br>
=C2=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -31,6 +32,8 @@ static const struct grub_arg_option options[] =3D {<br>
=C2=A0 =C2=A0{&quot;skip&quot;, &#39;s&#39;, 0, N_(&quot;Skip offset bytes =
from the beginning of file.&quot;), 0,<br>
=C2=A0 =C2=A0 ARG_TYPE_INT},<br>
=C2=A0 =C2=A0{&quot;length&quot;, &#39;n&#39;, 0, N_(&quot;Read only LENGTH=
 bytes.&quot;), 0, ARG_TYPE_INT},<br>
+=C2=A0 {&quot;set&quot;, &#39;t&#39;, 0, N_(&quot;Set a variable to return=
 value.&quot;), N_(&quot;VARNAME&quot;),<br>
+=C2=A0 =C2=A0ARG_TYPE_STRING},<br>
=C2=A0 =C2=A0{0, 0, 0, 0, 0, 0}<br>
=C2=A0};<br>
<br>
@@ -42,6 +45,8 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc, c=
har **args)<br>
=C2=A0 =C2=A0grub_ssize_t size, length;<br>
=C2=A0 =C2=A0grub_disk_addr_t skip;<br>
=C2=A0 =C2=A0int namelen;<br>
+=C2=A0 char *var_buf =3D NULL;<br>
+=C2=A0 char *var_p =3D NULL;<br>
<br>
=C2=A0 =C2=A0if (argc !=3D 1)<br>
=C2=A0 =C2=A0 =C2=A0return grub_error (GRUB_ERR_BAD_ARGUMENT, N_(&quot;file=
name expected&quot;));<br>
@@ -50,6 +55,14 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc, =
char **args)<br>
=C2=A0 =C2=A0skip =3D (state[0].set) ? grub_strtoull (state[0].arg, 0, 0) :=
 0;<br>
=C2=A0 =C2=A0length =3D (state[1].set) ? grub_strtoul (state[1].arg, 0, 0) =
: 256;<br>
<br>
+=C2=A0 if (state[2].set)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 var_buf =3D grub_malloc (length + 1);<br>
+=C2=A0 =C2=A0 =C2=A0 if (! var_buf)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_errno;<br>
+=C2=A0 =C2=A0 =C2=A0 var_p =3D var_buf;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0if (!grub_strcmp (args[0], &quot;(mem)&quot;))<br>
=C2=A0 =C2=A0 =C2=A0hexdump (skip, (char *) (grub_addr_t) skip, length);<br=
>
=C2=A0 =C2=A0else if ((args[0][0] =3D=3D &#39;(&#39;) &amp;&amp; (args[0][n=
amelen - 1] =3D=3D &#39;)&#39;))<br>
@@ -76,7 +89,13 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc, =
char **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (grub_disk_read (disk, sector, =
ofs, len, buf))<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 hexdump (skip, buf, len);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (state[2].set)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy (var_p, buf, =
len);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 var_p +=3D len;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 hexdump (skip, buf, len);<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0ofs =3D 0;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0skip +=3D len;<br>
@@ -101,7 +120,15 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc=
, char **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 unsigned long len;<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 len =3D ((length) &amp;&amp; (size &gt; =
length)) ? length : size;<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0hexdump (skip, buf, len);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (state[2].set)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_memcpy (var_p, buf, =
len);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 var_p +=3D len;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 hexdump (skip, buf, len);<br>
+<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 skip +=3D len;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (length)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
@@ -114,6 +141,17 @@ grub_cmd_hexdump (grub_extcmd_context_t ctxt, int argc=
, char **args)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_file_close (file);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
+=C2=A0 if (state[2].set)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 grub_ssize_t i;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 *var_p =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 for (i =3D 0; i &lt; length - 1; i++)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 var_buf[i] =3D ((var_buf[i] &gt;=3D 32) &amp;&=
amp; (var_buf[i] &lt; 127)) ? var_buf[i] : &#39;.&#39;;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_env_set(state[2].arg, var_buf);<br>
+=C2=A0 =C2=A0 }<br>
+<br>
=C2=A0 =C2=A0return 0;<br>
=C2=A0}<br>
<br>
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

--001a114f34c682766f0560a512f1--

