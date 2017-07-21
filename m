Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dYZ5t-0002iO-TI
	for mharc-grub-devel@gnu.org; Fri, 21 Jul 2017 10:39:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37656)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dYZ5r-0002iD-RI
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:39:53 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dYZ5q-0006hH-HM
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:39:51 -0400
Received: from mail-yw0-x22b.google.com ([2607:f8b0:4002:c05::22b]:34716)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dYZ5q-0006gP-9Q
	for grub-devel@gnu.org; Fri, 21 Jul 2017 10:39:50 -0400
Received: by mail-yw0-x22b.google.com with SMTP id x6so18279127ywd.1
	for <grub-devel@gnu.org>; Fri, 21 Jul 2017 07:39:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=WNqCDf4ibgNqLyqbWe9RSV21YlcGkY5UQ3DhMZ7O8ZY=;
	b=cgABzfNjrYChJXPYeS3F2zfhZ15WezFxXzii50CLfmMB1ZBGVZwHKTQagBg37r+IF5
	zjb3JHN3/oP6yPwqfipWpxVdcWpQzVrGu6WvGha2NxfCE5g33l/QNDPzUEnRewp0C7g2
	S/P2zejvof9Cd7DsbsGkB2TuC0jLf/BDoncZlW7OB2WUF8x8F7KS0be/2feQvMEkxy6d
	aP0TVV7PyJuaFcNXKwtaAi1N9NPrFnneBiw50iz5VvE9HVqk/4heFniVSyrpwhRnsLAb
	NkR6EyYA3HhxpZrq3sq3u+DzWX/Yea3BgBkVqpCLI+wx/juG2kA0nhNqMmzEHbnZTftu
	I9bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=WNqCDf4ibgNqLyqbWe9RSV21YlcGkY5UQ3DhMZ7O8ZY=;
	b=kMFKHxbZD+m6bp2tcdq2U/8xaaV1sf+zs7OWkJJJn5rxoN0upsDPmsk4sCIEbJ2/0E
	rUuMqkZ21bwXZJTSFvX8XPUhRHYMZTkK4qsyGm1AGJEVUA/O1ZDPUuysK9aYY3NW50gR
	C3upl9z4IbtSy+1wiQNIvMgDKwjk+qSA6mH0whNSrWG0M8UFtsYm+ndpjfMw2dLrjX6s
	Lgcl+lDl28Fv4AXY/8COvSMpyhY6V4TH8igpxMFWY9fQub1aeH+ML0rlGuc0A8NOhAOh
	t/BiimUK6H1iIJ6Dhw1Wa976A5ArNthlEos1by/95sJfbdrTtywFSjcHsNZbeMy3JHg4
	UfZA==
X-Gm-Message-State: AIVw111lE+4l9GDGQpIFva2dlBZL+Fvnboj/Nk849JiF1Uwwq3TLG1aG
	FduZBBugWtt5W58ofOgmBOXAU4P2nCDC
X-Received: by 10.129.146.15 with SMTP id j15mr6073303ywg.283.1500647987594;
	Fri, 21 Jul 2017 07:39:47 -0700 (PDT)
MIME-Version: 1.0
References: <20170705211957.116885-1-mjg59@google.com>
	<20170705211957.116885-2-mjg59@google.com>
In-Reply-To: <20170705211957.116885-2-mjg59@google.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 21 Jul 2017 14:39:36 +0000
Message-ID: <CAEaD8JN7B-1WJ-OUaWvVR5jJ0Ng-UxOdid1zt6hHj1y+ZyAf=w@mail.gmail.com>
Subject: Re: [PATCH 1/2] Verify commands executed by grub
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Matthew Garrett <mjg59@google.com>
Content-Type: multipart/alternative; boundary="94eb2c0942163bf0980554d4d6c5"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22b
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
X-List-Received-Date: Fri, 21 Jul 2017 14:39:53 -0000

--94eb2c0942163bf0980554d4d6c5
Content-Type: text/plain; charset="UTF-8"

On Wed, Jul 5, 2017, 23:26 Matthew Garrett <mjg59@google.com> wrote:

> Pass commands to the verification code. We want to be able to log these
> in the TPM verification case.
> ---
>  grub-core/script/execute.c | 27 ++++++++++++++++++++++++---
>  include/grub/verify.h      |  1 +
>  2 files changed, 25 insertions(+), 3 deletions(-)
>
> diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
> index a8502d907..ee299fd0e 100644
> --- a/grub-core/script/execute.c
> +++ b/grub-core/script/execute.c
> @@ -27,6 +27,7 @@
>  #include <grub/normal.h>
>  #include <grub/extcmd.h>
>  #include <grub/i18n.h>
> +#include <grub/verify.h>
>
>  /* Max digits for a char is 3 (0xFF is 255), similarly for an int it
>     is sizeof (int) * 3, and one extra for a possible -ve sign.  */
> @@ -929,8 +930,9 @@ grub_script_execute_cmdline (struct grub_script_cmd
> *cmd)
>    grub_err_t ret = 0;
>    grub_script_function_t func = 0;
>    char errnobuf[18];
> -  char *cmdname;
> -  int argc;
> +  char *cmdname, *cmdstring;
> +  int argc, offset = 0, cmdlen = 0;
> +  unsigned int i;
>    char **args;
>    int invert;
>    struct grub_script_argv argv = { 0, 0, 0 };
> @@ -939,6 +941,26 @@ grub_script_execute_cmdline (struct grub_script_cmd
> *cmd)
>    if (grub_script_arglist_to_argv (cmdline->arglist, &argv) || !
> argv.args[0])
>      return grub_errno;
>
> +  for (i = 0; i < argv.argc; i++)
> +    {
> +      cmdlen += grub_strlen (argv.args[i]) + 1;
> +    }
> +
> +  cmdstring = grub_malloc (cmdlen);
> +  if (!cmdstring)
> +    {
> +      return grub_error (GRUB_ERR_OUT_OF_MEMORY,
> +                        N_("cannot allocate command buffer"));
> +    }
> +
> +  for (i = 0; i < argv.argc; i++)
> +    {
> +      offset += grub_snprintf (cmdstring + offset, cmdlen - offset, "%s ",
> +                              argv.args[i]);
> +    }
>
This omits all separators. So it considers e.g. ab and a b to be the same.
Can we have a better array serialization? I.a. following 3 need to be
distinguished:
ab
a b
"a b"

> +  cmdstring[cmdlen - 1] = '\0';
> +  grub_verify_string (cmdstring, GRUB_VERIFY_COMMAND);
> +  grub_free (cmdstring);
>    invert = 0;
>    argc = argv.argc - 1;
>    args = argv.args + 1;
> @@ -1163,4 +1185,3 @@ grub_script_execute (struct grub_script *script)
>
>    return grub_script_execute_cmd (script->cmd);
>  }
> -
> diff --git a/include/grub/verify.h b/include/grub/verify.h
> index acab4f437..517d386d0 100644
> --- a/include/grub/verify.h
> +++ b/include/grub/verify.h
> @@ -11,6 +11,7 @@ enum grub_verify_string_type
>    {
>      GRUB_VERIFY_KERNEL_CMDLINE,
>      GRUB_VERIFY_MODULE_CMDLINE,
> +    GRUB_VERIFY_COMMAND,
>    };
>
>  struct grub_file_verifier
> --
> 2.13.2.725.g09c95d1e9-goog
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0942163bf0980554d4d6c5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Wed, Jul 5, 2017, 23=
:26 Matthew Garrett &lt;<a href=3D"mailto:mjg59@google.com">mjg59@google.co=
m</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin=
:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Pass commands to t=
he verification code. We want to be able to log these<br>
in the TPM verification case.<br>
---<br>
=C2=A0grub-core/script/execute.c | 27 ++++++++++++++++++++++++---<br>
=C2=A0include/grub/verify.h=C2=A0 =C2=A0 =C2=A0 |=C2=A0 1 +<br>
=C2=A02 files changed, 25 insertions(+), 3 deletions(-)<br>
<br>
diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c<br>
index a8502d907..ee299fd0e 100644<br>
--- a/grub-core/script/execute.c<br>
+++ b/grub-core/script/execute.c<br>
@@ -27,6 +27,7 @@<br>
=C2=A0#include &lt;grub/normal.h&gt;<br>
=C2=A0#include &lt;grub/extcmd.h&gt;<br>
=C2=A0#include &lt;grub/i18n.h&gt;<br>
+#include &lt;grub/verify.h&gt;<br>
<br>
=C2=A0/* Max digits for a char is 3 (0xFF is 255), similarly for an int it<=
br>
=C2=A0 =C2=A0 is sizeof (int) * 3, and one extra for a possible -ve sign.=
=C2=A0 */<br>
@@ -929,8 +930,9 @@ grub_script_execute_cmdline (struct grub_script_cmd *cm=
d)<br>
=C2=A0 =C2=A0grub_err_t ret =3D 0;<br>
=C2=A0 =C2=A0grub_script_function_t func =3D 0;<br>
=C2=A0 =C2=A0char errnobuf[18];<br>
-=C2=A0 char *cmdname;<br>
-=C2=A0 int argc;<br>
+=C2=A0 char *cmdname, *cmdstring;<br>
+=C2=A0 int argc, offset =3D 0, cmdlen =3D 0;<br>
+=C2=A0 unsigned int i;<br>
=C2=A0 =C2=A0char **args;<br>
=C2=A0 =C2=A0int invert;<br>
=C2=A0 =C2=A0struct grub_script_argv argv =3D { 0, 0, 0 };<br>
@@ -939,6 +941,26 @@ grub_script_execute_cmdline (struct grub_script_cmd *c=
md)<br>
=C2=A0 =C2=A0if (grub_script_arglist_to_argv (cmdline-&gt;arglist, &amp;arg=
v) || ! argv.args[0])<br>
=C2=A0 =C2=A0 =C2=A0return grub_errno;<br>
<br>
+=C2=A0 for (i =3D 0; i &lt; argv.argc; i++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 cmdlen +=3D grub_strlen (argv.args[i]) + 1;<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 cmdstring =3D grub_malloc (cmdlen);<br>
+=C2=A0 if (!cmdstring)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_OUT_OF_MEMORY,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 N_(&quot;cannot allocate command buffer&quot;));<br>
+=C2=A0 =C2=A0 }<br>
+<br>
+=C2=A0 for (i =3D 0; i &lt; argv.argc; i++)<br>
+=C2=A0 =C2=A0 {<br>
+=C2=A0 =C2=A0 =C2=A0 offset +=3D grub_snprintf (cmdstring + offset, cmdlen=
 - offset, &quot;%s &quot;,<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 argv.args[i]);<br>
+=C2=A0 =C2=A0 }<br></blockquote></div><div>This omits all separators. So i=
t considers e.g. ab and a b to be the same. Can we have a better array seri=
alization? I.a. following 3 need to be distinguished:</div><div>ab</div><di=
v>a b</div><div>&quot;a b&quot;</div><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">
+=C2=A0 cmdstring[cmdlen - 1] =3D &#39;\0&#39;;<br>
+=C2=A0 grub_verify_string (cmdstring, GRUB_VERIFY_COMMAND);<br>
+=C2=A0 grub_free (cmdstring);<br>
=C2=A0 =C2=A0invert =3D 0;<br>
=C2=A0 =C2=A0argc =3D argv.argc - 1;<br>
=C2=A0 =C2=A0args =3D argv.args + 1;<br>
@@ -1163,4 +1185,3 @@ grub_script_execute (struct grub_script *script)<br>
<br>
=C2=A0 =C2=A0return grub_script_execute_cmd (script-&gt;cmd);<br>
=C2=A0}<br>
-<br>
diff --git a/include/grub/verify.h b/include/grub/verify.h<br>
index acab4f437..517d386d0 100644<br>
--- a/include/grub/verify.h<br>
+++ b/include/grub/verify.h<br>
@@ -11,6 +11,7 @@ enum grub_verify_string_type<br>
=C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0GRUB_VERIFY_KERNEL_CMDLINE,<br>
=C2=A0 =C2=A0 =C2=A0GRUB_VERIFY_MODULE_CMDLINE,<br>
+=C2=A0 =C2=A0 GRUB_VERIFY_COMMAND,<br>
=C2=A0 =C2=A0};<br>
<br>
=C2=A0struct grub_file_verifier<br>
--<br>
2.13.2.725.g09c95d1e9-goog<br>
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

--94eb2c0942163bf0980554d4d6c5--

