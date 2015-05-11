Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrk5R-0004sa-3I
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 05:33:21 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42918)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrk5M-0004sP-Ck
	for grub-devel@gnu.org; Mon, 11 May 2015 05:33:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrk5K-0002TI-GU
	for grub-devel@gnu.org; Mon, 11 May 2015 05:33:16 -0400
Received: from mail-wi0-x22d.google.com ([2a00:1450:400c:c05::22d]:36317)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrk5K-0002RI-5v
	for grub-devel@gnu.org; Mon, 11 May 2015 05:33:14 -0400
Received: by wizk4 with SMTP id k4so97829623wiz.1
	for <grub-devel@gnu.org>; Mon, 11 May 2015 02:33:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=kxDOVyguk5xtNbBtFBRLkv3P8OuWvekmHcjRb2eD53U=;
	b=M5sxEBM8pZoWMzomy0Xtzg2gFjSsBaI5Wl4NeUd8P8V8kEYHDUCx1eJvMkORlPbe+Z
	rIHprk4fKT7TOlVvt8ISvvE2GstEKGUb6HDEZG4zTorTbs0FIzYCA7tZmJHZdPXGjhij
	tSVXuUeHdKL1bgV3Qq56ZFPb2L60Xs+2mTIgF3idj/DeDB+tyOYVlxnR4uJgOYLmuGi/
	f0jp6snFg05I0Skz5T4dVayFKbAlpVdO/gY7awYb9wBiR/0RRbdgl4b3RZNcpsHdnCG6
	QmFWcnuM92BxtwFdt5Xvvzv9xpZp3pgcqAvt+bkMybihSAqqt3Ll8NMgsgCVT3QgKtZY
	XjLA==
MIME-Version: 1.0
X-Received: by 10.180.74.102 with SMTP id s6mr18228797wiv.37.1431336792754;
	Mon, 11 May 2015 02:33:12 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 02:33:12 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 02:33:12 -0700 (PDT)
In-Reply-To: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
Date: Mon, 11 May 2015 11:33:12 +0200
Message-ID: <CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043be270160e930515cb1150
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 11 May 2015 09:33:18 -0000

--f46d043be270160e930515cb1150
Content-Type: text/plain; charset=UTF-8

As said previously, allowing setting arbitrary variables from command line
will not be an accepted behavior. Also the code should be generic enough to
allow handling of other platforms if need be but surely without including
any unnecessary code for platforms that don't need it. Until there is an
agreement on how to handle the arguments, the only patch I would accept is
to remove the parser in ieee1275 code
On May 11, 2015 11:28 AM, "Olaf Hering" <olaf@aepfle.de> wrote:

> If grub is used as the kernel in a Xen PV guest there is no way to pass
> information into grub. This includes info like which disk should be used
> first when searching for files.
>
> Up to now the workaround for the host admin is to rebuild grub-xen every
> time with grub-mkimage and include a custom script. Such step should be
> avoided if possible, the distro provided grub-xen binary should be used.
>
> With this change the command line (extra= in domU.cfg) will be evaluated
> by grub. Each 'name=val' pair will be exported as shell variable, other
> strings will be ignored. This makes it possible to provide a generic
> grub-xen binary for PV guests. It is now up to the scripts in such
> binary to interpret the variables as they see fit.
>
> It should be noted that some variables may be set by grub itself,
> overriding anything provided in the cmdline. This depends on the way
> grub-xen is built, which modules are included.
>
> Signed-off-by: Olaf Hering <olaf@aepfle.de>
> ---
>  grub-core/kern/xen/init.c | 73
> +++++++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 73 insertions(+)
>
> diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c
> index 0559c03..1dbc01f 100644
> --- a/grub-core/kern/xen/init.c
> +++ b/grub-core/kern/xen/init.c
> @@ -524,6 +524,77 @@ map_all_pages (void)
>    grub_mm_init_region ((void *) heap_start, heap_end - heap_start);
>  }
>
> +/*
> + * Find all name=val pairs in the provided cmd_line and export them
> + * so that scripts can evaluate the variables for their own purpose.
> + */
> +static void
> +parse_cmdline (void)
> +{
> +  grub_size_t i;
> +  char *p, *name, *val;
> +  int found;
> +
> +  p = grub_malloc (MAX_GUEST_CMDLINE + 1);
> +  if (!p)
> +    return;
> +
> +  grub_memcpy (p, grub_xen_start_page_addr->cmd_line, MAX_GUEST_CMDLINE);
> +  p[MAX_GUEST_CMDLINE] = '\0';
> +
> +  for (i = 0; i < MAX_GUEST_CMDLINE && p[i]; i++)
> +    {
> +      if (grub_isspace (p[i]))
> +        continue;
> +
> +      name = &p[i];
> +      found = 0;
> +      do
> +        {
> +          if (grub_isspace (p[i]))
> +            break;
> +          if (p[i] == '=')
> +            {
> +              p[i] = '\0';
> +              found = 1;
> +              break;
> +            }
> +          if (!p[i + 1])
> +            break;
> +          i++;
> +        }
> +      while (i < MAX_GUEST_CMDLINE);
> +
> +      if (!found)
> +        continue;
> +
> +      i++;
> +      val = &p[i];
> +      found = 0;
> +      do
> +        {
> +          if (grub_isspace (p[i]))
> +            {
> +              p[i] = '\0';
> +              found = 1;
> +            }
> +          if (!p[i + 1])
> +            found = 1;
> +          if (found)
> +              break;
> +          i++;
> +        }
> +      while (i < MAX_GUEST_CMDLINE);
> +
> +      if (!found)
> +        continue;
> +
> +      grub_env_set (name, val);
> +      grub_env_export (name);
> +    }
> +    grub_free (p);
> +}
> +
>  extern char _end[];
>
>  void
> @@ -539,6 +610,8 @@ grub_machine_init (void)
>
>    map_all_pages ();
>
> +  parse_cmdline ();
> +
>    grub_console_init ();
>
>    grub_tsc_init ();
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d043be270160e930515cb1150
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">As said previously, allowing setting arbitrary variables fro=
m command line will not be an accepted behavior. Also the code should be ge=
neric enough to allow handling of other platforms if need be but surely wit=
hout including any unnecessary code for platforms that don&#39;t need it. U=
ntil there is an agreement on how to handle the arguments, the only patch I=
 would accept is to remove the parser in ieee1275 code</p>
<div class=3D"gmail_quote">On May 11, 2015 11:28 AM, &quot;Olaf Hering&quot=
; &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br ty=
pe=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">If grub is used as the ke=
rnel in a Xen PV guest there is no way to pass<br>
information into grub. This includes info like which disk should be used<br=
>
first when searching for files.<br>
<br>
Up to now the workaround for the host admin is to rebuild grub-xen every<br=
>
time with grub-mkimage and include a custom script. Such step should be<br>
avoided if possible, the distro provided grub-xen binary should be used.<br=
>
<br>
With this change the command line (extra=3D in domU.cfg) will be evaluated<=
br>
by grub. Each &#39;name=3Dval&#39; pair will be exported as shell variable,=
 other<br>
strings will be ignored. This makes it possible to provide a generic<br>
grub-xen binary for PV guests. It is now up to the scripts in such<br>
binary to interpret the variables as they see fit.<br>
<br>
It should be noted that some variables may be set by grub itself,<br>
overriding anything provided in the cmdline. This depends on the way<br>
grub-xen is built, which modules are included.<br>
<br>
Signed-off-by: Olaf Hering &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfl=
e.de</a>&gt;<br>
---<br>
=C2=A0grub-core/kern/xen/init.c | 73 ++++++++++++++++++++++++++++++++++++++=
+++++++++<br>
=C2=A01 file changed, 73 insertions(+)<br>
<br>
diff --git a/grub-core/kern/xen/init.c b/grub-core/kern/xen/init.c<br>
index 0559c03..1dbc01f 100644<br>
--- a/grub-core/kern/xen/init.c<br>
+++ b/grub-core/kern/xen/init.c<br>
@@ -524,6 +524,77 @@ map_all_pages (void)<br>
=C2=A0 =C2=A0grub_mm_init_region ((void *) heap_start, heap_end - heap_star=
t);<br>
=C2=A0}<br>
<br>
+/*<br>
+ * Find all name=3Dval pairs in the provided cmd_line and export them<br>
+ * so that scripts can evaluate the variables for their own purpose.<br>
+ */<br>
+static void<br>
+parse_cmdline (void)<br>
+{<br>
+=C2=A0 grub_size_t i;<br>
+=C2=A0 char *p, *name, *val;<br>
+=C2=A0 int found;<br>
+<br>
+=C2=A0 p =3D grub_malloc (MAX_GUEST_CMDLINE + 1);<br>
+=C2=A0 if (!p)<br>
+=C2=A0 =C2=A0 return;<br>
+<br>
+=C2=A0 grub_memcpy (p, grub_xen_start_page_addr-&gt;cmd_line, MAX_GUEST_CM=
DLINE);<br>
+=C2=A0 p[MAX_GUEST_CMDLINE] =3D &#39;\0&#39;;<br>
+<br>
+=C2=A0 for (i =3D 0; i &lt; MAX_GUEST_CMDLINE &amp;&amp; p[i]; i++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 if (grub_isspace (p[i]))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 name =3D &amp;p[i];<br>
+=C2=A0 =C2=A0 =C2=A0 found =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_isspace (p[i]))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (p[i] =3D=3D &#39;=3D&#39;)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p[i] =3D &#39;\0&#39;;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 found =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!p[i + 1])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 i++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 while (i &lt; MAX_GUEST_CMDLINE);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (!found)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 i++;<br>
+=C2=A0 =C2=A0 =C2=A0 val =3D &amp;p[i];<br>
+=C2=A0 =C2=A0 =C2=A0 found =3D 0;<br>
+=C2=A0 =C2=A0 =C2=A0 do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (grub_isspace (p[i]))<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 p[i] =3D &#39;\0&#39;;<br=
>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 found =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (!p[i + 1])<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 found =3D 1;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (found)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 break;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 i++;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 =C2=A0 while (i &lt; MAX_GUEST_CMDLINE);<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 if (!found)<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;<br>
+<br>
+=C2=A0 =C2=A0 =C2=A0 grub_env_set (name, val);<br>
+=C2=A0 =C2=A0 =C2=A0 grub_env_export (name);<br>
+=C2=A0 =C2=A0 }<br>
+=C2=A0 =C2=A0 grub_free (p);<br>
+}<br>
+<br>
=C2=A0extern char _end[];<br>
<br>
=C2=A0void<br>
@@ -539,6 +610,8 @@ grub_machine_init (void)<br>
<br>
=C2=A0 =C2=A0map_all_pages ();<br>
<br>
+=C2=A0 parse_cmdline ();<br>
+<br>
=C2=A0 =C2=A0grub_console_init ();<br>
<br>
=C2=A0 =C2=A0grub_tsc_init ();<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--f46d043be270160e930515cb1150--

