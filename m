Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iQ9Cj-0001vc-J2
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2019 08:05:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54181)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iQ9Cf-0001oT-Vj
 for grub-devel@gnu.org; Thu, 31 Oct 2019 08:05:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iQ9Ce-000384-BP
 for grub-devel@gnu.org; Thu, 31 Oct 2019 08:05:25 -0400
Received: from mail-ed1-x544.google.com ([2a00:1450:4864:20::544]:44375)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iQ9Ce-000373-3o
 for grub-devel@gnu.org; Thu, 31 Oct 2019 08:05:24 -0400
Received: by mail-ed1-x544.google.com with SMTP id b18so4541479edr.11
 for <grub-devel@gnu.org>; Thu, 31 Oct 2019 05:05:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=d3VVu2NQvHDWjKCOVaCQa607d1lHe+52S++zuXWxcbc=;
 b=jznCgI+2/eYBx9PfMSBXGaGMcM+hiZhfiPR6uOdDEre53uu1X6bPXvbaCmuLWJwcOY
 fCfmAqbZsBfh+OQ0utMhUR0E+3X8A1yK9AzJtguMsK7wzb2pv7VcSjPRhSkFvH2krkud
 Z+kuRNJfmCtIWWi5IkQHKxvHL5o2AKY1fdSp26bXfqHKE9ahFY9CUQOBb14KBKxx2Qb6
 A2KmWgwDR07n80BU5XBdmF0V1PjBL6eyTDu1HFBsBKK0XNBJnanpuWSbuxRIlpGMXmmE
 5hyWEQMR5YDHFmVUxY0082jH241/vji5X6QoM1wkVXYj5NQtUuH9CXwBiqGIFBUeTTlH
 QGmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=d3VVu2NQvHDWjKCOVaCQa607d1lHe+52S++zuXWxcbc=;
 b=G3qC3cbFbcCQwcHy3SSDdVOdHt5nt622z9eYJqt5I4iaGY7r48I9LgZWyd9jz7QQRH
 1vhJFvpPNBi3IEQlLNdsDoWpZVaOdjEw34VWBeNmTi1zMzGWZy6niTCEEeKGngeMikSE
 w9AvlJBrHfF2UhVHBw36b50rKkySYzTGykN7D3s3cqFOV17op/E/tXIneCLwi4uDUR7i
 t3KPGP5NNr3hVJAVFYU6fa7Un0SMLJacbzxRwrOJ4wP3RgMXQvzE93I8QEb+KPmhnr1Z
 pmCcl2Ps8g8s+kQCpn4Mf7PCrI0bU8lqyTqTfsCg3b+uhOqrSzfgBmxNtvkwQG7+Fcji
 JMEA==
X-Gm-Message-State: APjAAAXWfqpenvPlq8OLZ6wLyQTd1wKRV8s7gpfX9szK77bxj/r/ULtH
 BBwvEM5zJsEmitl2KXnIZd7RsbyeO3375vtpdarYw+szb1I=
X-Google-Smtp-Source: APXvYqwdme/cfhnFDP3Faeqvq9EI+GHDVnvI2lWOOmFEWwQGzGNcSKb5rM4OI6BjlMGF8ZPf5SwhSSVVfHo8YNQgQ5Y=
X-Received: by 2002:a17:906:6083:: with SMTP id
 t3mr3527945ejj.145.1572523521951; 
 Thu, 31 Oct 2019 05:05:21 -0700 (PDT)
MIME-Version: 1.0
References: <20191031103339.2682-1-javierm@redhat.com>
In-Reply-To: <20191031103339.2682-1-javierm@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 31 Oct 2019 13:05:09 +0100
Message-ID: <CAEaD8JNmgKcfUK0dRiLBy7sy+-C+-e2WZ_4_=9rr0EEgsdreWQ@mail.gmail.com>
Subject: Re: [PATCH] tftp: Normalize slashes in tftp paths
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000ed4a69059633a9f9"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::544
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 31 Oct 2019 12:05:27 -0000

--000000000000ed4a69059633a9f9
Content-Type: text/plain; charset="UTF-8"

Having // at the beginning of the path may have special meaning according
to posix. I don't know if it applies in particular case and if the special
meaning is useful for grub to begin with, just something to check

On Thu, 31 Oct 2019, 11:37 Javier Martinez Canillas, <javierm@redhat.com>
wrote:

> From: Lenny Szubowicz <lszubowi@redhat.com>
>
> Some tftp servers do not handle multiple consecutive slashes correctly;
> this patch avoids sending tftp requests with non-normalized paths.
>
> Signed-off-by: Lenny Szubowicz <lszubowi@redhat.com>
> Signed-off-by: Mark Salter <msalter@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/net/tftp.c | 28 +++++++++++++++++++++++++---
>  1 file changed, 25 insertions(+), 3 deletions(-)
>
> diff --git grub-core/net/tftp.c grub-core/net/tftp.c
> index 7d90bf66e76..6dbb9cdbb7a 100644
> --- grub-core/net/tftp.c
> +++ grub-core/net/tftp.c
> @@ -300,6 +300,25 @@ destroy_pq (tftp_data_t data)
>    grub_priority_queue_destroy (data->pq);
>  }
>
> +/* Create a normalized copy of the filename.
> +   Compress any string of consecutive forward slashes to a single forward
> +   slash. */
> +static void
> +grub_normalize_filename (char *normalized, const char *filename)
> +{
> +  char *dest = normalized;
> +  const char *src = filename;
> +
> +  while (*src != '\0')
> +    {
> +      if (src[0] == '/' && src[1] == '/')
> +        src++;
> +      else
> +        *dest++ = *src++;
> +    }
> +  *dest = '\0';
> +}
> +
>  static grub_err_t
>  tftp_open (struct grub_file *file, const char *filename)
>  {
> @@ -337,9 +356,12 @@ tftp_open (struct grub_file *file, const char
> *filename)
>    rrqlen = 0;
>
>    tftph->opcode = grub_cpu_to_be16_compile_time (TFTP_RRQ);
> -  grub_strcpy (rrq, filename);
> -  rrqlen += grub_strlen (filename) + 1;
> -  rrq += grub_strlen (filename) + 1;
> +
> +  /* Copy and normalize the filename to work-around issues on some tftp
> +     servers when file names are being matched for remapping. */
> +  grub_normalize_filename (rrq, filename);
> +  rrqlen += grub_strlen (rrq) + 1;
> +  rrq += grub_strlen (rrq) + 1;
>
>    grub_strcpy (rrq, "octet");
>    rrqlen += grub_strlen ("octet") + 1;
> --
> 2.21.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000ed4a69059633a9f9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Having // at the beginning of the path may have special m=
eaning according to posix. I don&#39;t know if it applies in particular cas=
e and if the special meaning is useful for grub to begin with, just somethi=
ng to check</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" class=3D"g=
mail_attr">On Thu, 31 Oct 2019, 11:37 Javier Martinez Canillas, &lt;<a href=
=3D"mailto:javierm@redhat.com">javierm@redhat.com</a>&gt; wrote:<br></div><=
blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px=
 #ccc solid;padding-left:1ex">From: Lenny Szubowicz &lt;<a href=3D"mailto:l=
szubowi@redhat.com" target=3D"_blank" rel=3D"noreferrer">lszubowi@redhat.co=
m</a>&gt;<br>
<br>
Some tftp servers do not handle multiple consecutive slashes correctly;<br>
this patch avoids sending tftp requests with non-normalized paths.<br>
<br>
Signed-off-by: Lenny Szubowicz &lt;<a href=3D"mailto:lszubowi@redhat.com" t=
arget=3D"_blank" rel=3D"noreferrer">lszubowi@redhat.com</a>&gt;<br>
Signed-off-by: Mark Salter &lt;<a href=3D"mailto:msalter@redhat.com" target=
=3D"_blank" rel=3D"noreferrer">msalter@redhat.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
---<br>
<br>
=C2=A0grub-core/net/tftp.c | 28 +++++++++++++++++++++++++---<br>
=C2=A01 file changed, 25 insertions(+), 3 deletions(-)<br>
<br>
diff --git grub-core/net/tftp.c grub-core/net/tftp.c<br>
index 7d90bf66e76..6dbb9cdbb7a 100644<br>
--- grub-core/net/tftp.c<br>
+++ grub-core/net/tftp.c<br>
@@ -300,6 +300,25 @@ destroy_pq (tftp_data_t data)<br>
=C2=A0 =C2=A0grub_priority_queue_destroy (data-&gt;pq);<br>
=C2=A0}<br>
<br>
+/* Create a normalized copy of the filename.<br>
+=C2=A0 =C2=A0Compress any string of consecutive forward slashes to a singl=
e forward<br>
+=C2=A0 =C2=A0slash. */<br>
+static void<br>
+grub_normalize_filename (char *normalized, const char *filename)<br>
+{<br>
+=C2=A0 char *dest =3D normalized;<br>
+=C2=A0 const char *src =3D filename;<br>
+<br>
+=C2=A0 while (*src !=3D &#39;\0&#39;)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (src[0] =3D=3D &#39;/&#39; &amp;&amp; src[1] =3D=
=3D &#39;/&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 src++;<br>
+=C2=A0 =C2=A0 =C2=A0 else<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 *dest++ =3D *src++;<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 *dest =3D &#39;\0&#39;;<br>
+}<br>
+<br>
=C2=A0static grub_err_t<br>
=C2=A0tftp_open (struct grub_file *file, const char *filename)<br>
=C2=A0{<br>
@@ -337,9 +356,12 @@ tftp_open (struct grub_file *file, const char *filenam=
e)<br>
=C2=A0 =C2=A0rrqlen =3D 0;<br>
<br>
=C2=A0 =C2=A0tftph-&gt;opcode =3D grub_cpu_to_be16_compile_time (TFTP_RRQ);=
<br>
-=C2=A0 grub_strcpy (rrq, filename);<br>
-=C2=A0 rrqlen +=3D grub_strlen (filename) + 1;<br>
-=C2=A0 rrq +=3D grub_strlen (filename) + 1;<br>
+<br>
+=C2=A0 /* Copy and normalize the filename to work-around issues on some tf=
tp<br>
+=C2=A0 =C2=A0 =C2=A0servers when file names are being matched for remappin=
g. */<br>
+=C2=A0 grub_normalize_filename (rrq, filename);<br>
+=C2=A0 rrqlen +=3D grub_strlen (rrq) + 1;<br>
+=C2=A0 rrq +=3D grub_strlen (rrq) + 1;<br>
<br>
=C2=A0 =C2=A0grub_strcpy (rrq, &quot;octet&quot;);<br>
=C2=A0 =C2=A0rrqlen +=3D grub_strlen (&quot;octet&quot;) + 1;<br>
-- <br>
2.21.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--000000000000ed4a69059633a9f9--

