Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlvHz-0007xd-BQ
	for mharc-grub-devel@gnu.org; Thu, 28 Nov 2013 01:41:27 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41600)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvHx-0007x7-5m
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:41:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvHv-0003j8-Mq
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:41:25 -0500
Received: from mail-we0-x231.google.com ([2a00:1450:400c:c03::231]:58814)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvHv-0003iz-Dc
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:41:23 -0500
Received: by mail-we0-f177.google.com with SMTP id p61so7648182wes.22
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 22:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=qxYN6Jo4DxfpC1dIjzhVI24cVdzKJcnN6vrV2SmbGTM=;
	b=brucSoBZqDYD0PY/06/r8gVW6hiL+8UiFExq5Q8kxbxn2ZIdXZfkPeWR5gG/6yY3EB
	yp2cNFsHstsRUybWN5ZzGzePWOWouF2cMrutmQLAT8miPinqQCYFQRRbmTflWzbFJ0cW
	I+tvTV6vOYb12kD4aQ2gFVD82yhDOm6xBQUTmqPUvDZpRn5J3FrI/r3XHYfhjZmvF2Nq
	mz113WJPi/zoeqpCAmATkpTJWcG/eAmevav5/Nrn0GXlfYgdf1IzLKrXA5sZeg+legEo
	sHGueK/jps7PZPJrD6HRWYL72bc2Hv3m4G1CknW9N6yGnJMSmunv4PcdoVlp+EhlIGqw
	SvmQ==
MIME-Version: 1.0
X-Received: by 10.180.13.142 with SMTP id h14mr951093wic.3.1385620882542; Wed,
	27 Nov 2013 22:41:22 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:41:22 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:41:22 -0800 (PST)
In-Reply-To: <1385423208-18212-1-git-send-email-jonmccune@google.com>
References: <1385423208-18212-1-git-send-email-jonmccune@google.com>
Date: Thu, 28 Nov 2013 07:41:22 +0100
Message-ID: <CAEaD8JNccEC4fcYv-VftqsNt4eVc-vpkeKsBYZDHasCbpYjjHQ@mail.gmail.com>
Subject: Re: [PATCH v0] Require human interaction to go to normal shell if
	grub.cfg has a problem
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c23dc27f56a004ec3700b9
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::231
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
X-List-Received-Date: Thu, 28 Nov 2013 06:41:26 -0000

--001a11c23dc27f56a004ec3700b9
Content-Type: text/plain; charset=ISO-8859-1

Just a wild idea perhaps we should embed osdetect.cfg in normal.mod in some
form. It would be pretty much the easy solution for many cases.
On Nov 26, 2013 12:47 AM, "Jon McCune" <jonmccune@google.com> wrote:

> The rescue prompt is very useful for human operators, but not so
> useful in unattended environments.  Add a facility for rebooting
> after a delay, so that, e.g., the system can still PXE boot if
> there is no console attached.
>
> Signed-off-by: Jon McCune <jonmccune@google.com>
> ---
>  grub-core/normal/main.c | 25 +++++++++++++++++++++++++
>  1 file changed, 25 insertions(+)
>
> diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c
> index ad36273..f8953d5 100644
> --- a/grub-core/normal/main.c
> +++ b/grub-core/normal/main.c
> @@ -32,6 +32,7 @@
>  #include <grub/i18n.h>
>  #include <grub/charset.h>
>  #include <grub/script_sh.h>
> +#include <grub/time.h>
>
>  GRUB_MOD_LICENSE ("GPLv3+");
>
> @@ -333,6 +334,21 @@ grub_normal_execute (const char *config, int nested,
> int batch)
>      }
>  }
>
> +/* Copied from grub-core/commands/sleep.c. */
> +static int
> +grub_interruptible_millisleep (grub_uint32_t ms)
> +{
> +  grub_uint64_t start;
> +
> +  start = grub_get_time_ms ();
> +
> +  while (grub_get_time_ms () - start < ms)
> +    if (grub_getkey_noblock () == GRUB_TERM_ESC)
> +      return 1;
> +
> +  return 0;
> +}
> +
>  /* This starts the normal mode.  */
>  void
>  grub_enter_normal_mode (const char *config)
> @@ -340,6 +356,15 @@ grub_enter_normal_mode (const char *config)
>    grub_boot_time ("Entering normal mode");
>    nested_level++;
>    grub_normal_execute (config, 0, 0);
> +  /* Control only returns from grub_normal_execute() if there is some
> kind of
> +   * problem with grub.cfg, like it does not exist.  Reboot by default
> unless
> +   * ESC is pressed within 5 seconds. */
> +  grub_printf ("Press ESC in 5 seconds for a rescue shell.\n");
> +  if (!grub_interruptible_millisleep (5000))
> +    {
> +      grub_printf ("Rebooting instead of going to rescue shell.\n");
> +      grub_reboot ();
> +    }
>    grub_boot_time ("Entering shell");
>    grub_cmdline_run (0);
>    nested_level--;
> --
> 1.8.4.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c23dc27f56a004ec3700b9
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>Just a wild idea perhaps we should embed osdetect.cfg in normal.mod in s=
ome form. It would be pretty much the easy solution for many cases. </p>
<div class=3D"gmail_quote">On Nov 26, 2013 12:47 AM, &quot;Jon McCune&quot;=
 &lt;<a href=3D"mailto:jonmccune@google.com">jonmccune@google.com</a>&gt; w=
rote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
The rescue prompt is very useful for human operators, but not so<br>
useful in unattended environments. =A0Add a facility for rebooting<br>
after a delay, so that, e.g., the system can still PXE boot if<br>
there is no console attached.<br>
<br>
Signed-off-by: Jon McCune &lt;<a href=3D"mailto:jonmccune@google.com">jonmc=
cune@google.com</a>&gt;<br>
---<br>
=A0grub-core/normal/main.c | 25 +++++++++++++++++++++++++<br>
=A01 file changed, 25 insertions(+)<br>
<br>
diff --git a/grub-core/normal/main.c b/grub-core/normal/main.c<br>
index ad36273..f8953d5 100644<br>
--- a/grub-core/normal/main.c<br>
+++ b/grub-core/normal/main.c<br>
@@ -32,6 +32,7 @@<br>
=A0#include &lt;grub/i18n.h&gt;<br>
=A0#include &lt;grub/charset.h&gt;<br>
=A0#include &lt;grub/script_sh.h&gt;<br>
+#include &lt;grub/time.h&gt;<br>
<br>
=A0GRUB_MOD_LICENSE (&quot;GPLv3+&quot;);<br>
<br>
@@ -333,6 +334,21 @@ grub_normal_execute (const char *config, int nested, i=
nt batch)<br>
=A0 =A0 =A0}<br>
=A0}<br>
<br>
+/* Copied from grub-core/commands/sleep.c. */<br>
+static int<br>
+grub_interruptible_millisleep (grub_uint32_t ms)<br>
+{<br>
+ =A0grub_uint64_t start;<br>
+<br>
+ =A0start =3D grub_get_time_ms ();<br>
+<br>
+ =A0while (grub_get_time_ms () - start &lt; ms)<br>
+ =A0 =A0if (grub_getkey_noblock () =3D=3D GRUB_TERM_ESC)<br>
+ =A0 =A0 =A0return 1;<br>
+<br>
+ =A0return 0;<br>
+}<br>
+<br>
=A0/* This starts the normal mode. =A0*/<br>
=A0void<br>
=A0grub_enter_normal_mode (const char *config)<br>
@@ -340,6 +356,15 @@ grub_enter_normal_mode (const char *config)<br>
=A0 =A0grub_boot_time (&quot;Entering normal mode&quot;);<br>
=A0 =A0nested_level++;<br>
=A0 =A0grub_normal_execute (config, 0, 0);<br>
+ =A0/* Control only returns from grub_normal_execute() if there is some ki=
nd of<br>
+ =A0 * problem with grub.cfg, like it does not exist. =A0Reboot by default=
 unless<br>
+ =A0 * ESC is pressed within 5 seconds. */<br>
+ =A0grub_printf (&quot;Press ESC in 5 seconds for a rescue shell.\n&quot;)=
;<br>
+ =A0if (!grub_interruptible_millisleep (5000))<br>
+ =A0 =A0{<br>
+ =A0 =A0 =A0grub_printf (&quot;Rebooting instead of going to rescue shell.=
\n&quot;);<br>
+ =A0 =A0 =A0grub_reboot ();<br>
+ =A0 =A0}<br>
=A0 =A0grub_boot_time (&quot;Entering shell&quot;);<br>
=A0 =A0grub_cmdline_run (0);<br>
=A0 =A0nested_level--;<br>
--<br>
1.8.4.1<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a11c23dc27f56a004ec3700b9--

