Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WnTXT-0001Kj-Em
	for mharc-grub-devel@gnu.org; Thu, 22 May 2014 10:00:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35261)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1WnTXN-0001BN-3R
	for grub-devel@gnu.org; Thu, 22 May 2014 10:00:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1WnTXL-00081j-ER
	for grub-devel@gnu.org; Thu, 22 May 2014 10:00:01 -0400
Received: from mail-ob0-x234.google.com ([2607:f8b0:4003:c01::234]:42141)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <michel.hermier@gmail.com>) id 1WnTXL-00081N-8N
	for grub-devel@gnu.org; Thu, 22 May 2014 09:59:59 -0400
Received: by mail-ob0-f180.google.com with SMTP id va2so3844901obc.11
	for <grub-devel@gnu.org>; Thu, 22 May 2014 06:59:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=wk3q5AgUwmn+NVk4LorjyLtmDJMtYLwyRvx6fpX8hCk=;
	b=brdNN6CGimHLK/NgGyKlBmw5COOPm0FPYt9xoTFNsKrDddOJMxNruo+gq4wR6AZuZj
	QnboLX+wkxd5krGDlcew742keK0D+9jLNXzzzS8Q/H4Fhk1zievKdakPvBgpq2r/khWm
	rpOXWa9CIeD3EY+W0mE0/qInmZK59c6uDPLiFfCdZdJqek+0xWYhkkQn2/N17WXy/feQ
	9rxM5gb7ZuU/rpVtIBRosB21UlQ84Bia1pF/CeK2/yZHkNJgSU30snfUzUP9zSMbdJ41
	BcILGAT2kMHH7RXaXJtOxSuB8gpfI5/+0+33xOXwtoo5yXnBnNfe2ubJLRFTY8JNhgUH
	UabQ==
MIME-Version: 1.0
X-Received: by 10.182.22.227 with SMTP id h3mr59644892obf.36.1400767198282;
	Thu, 22 May 2014 06:59:58 -0700 (PDT)
Received: by 10.76.183.105 with HTTP; Thu, 22 May 2014 06:59:58 -0700 (PDT)
Received: by 10.76.183.105 with HTTP; Thu, 22 May 2014 06:59:58 -0700 (PDT)
In-Reply-To: <20140522014556.56fb3df7@crass-Ideapad-Z570>
References: <20140522014412.1919b6b3@crass-Ideapad-Z570>
	<20140522014556.56fb3df7@crass-Ideapad-Z570>
Date: Thu, 22 May 2014 15:59:58 +0200
Message-ID: <CAAZ5spCL2e73g1psb=Cf23ysyaOFBKBT2JPP=n4-gDmkfChh3g@mail.gmail.com>
Subject: Re: [PATCH 2/2] Allow user-defined functions to override builtins.
	[take 2]
From: Michel Hermier <michel.hermier@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c2fd6c4458b104f9fd8716
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::234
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
X-List-Received-Date: Thu, 22 May 2014 14:00:05 -0000

--001a11c2fd6c4458b104f9fd8716
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I don't know the code much, but i think your change looks like a hack.
I fell missing an internal command registration in main.c, a small function
to handle the command, and an extra parameter in
grub_script_execute_cmdline to allow/exclude user defined commands so that
it can be called from builtin, and a change in the documentation to
advertise about builtin command.
Cheers
Le 22 mai 2014 08:46, "Glenn Washburn" <development@efficientek.com> a
=C3=A9crit :

> This is implements the builtin pseudo-command.
>
> ---
>  grub-core/script/execute.c | 25 +++++++++++++++++++++----
>  1 file changed, 21 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c
> index 857f8c6..2dbc17f 100644
> --- a/grub-core/script/execute.c
> +++ b/grub-core/script/execute.c
> @@ -917,6 +917,7 @@ grub_script_execute_cmdline (struct grub_script_cmd
> *cmd) int argc;
>    char **args;
>    int invert;
> +  int builtin;
>    struct grub_script_argv argv =3D { 0, 0, 0 };
>
>    /* Lookup the command.  */
> @@ -924,6 +925,7 @@ grub_script_execute_cmdline (struct grub_script_cmd
> *cmd) return grub_errno;
>
>    invert =3D 0;
> +  builtin =3D 0;
>    argc =3D argv.argc - 1;
>    args =3D argv.args + 1;
>    cmdname =3D argv.args[0];
> @@ -937,12 +939,27 @@ grub_script_execute_cmdline (struct
> grub_script_cmd *cmd) }
>
>        invert =3D 1;
> -      argc =3D argv.argc - 2;
> -      args =3D argv.args + 2;
> -      cmdname =3D argv.args[1];
> +      cmdname =3D args[0];
> +      argc--;
> +      args++;
> +    }
> +  if (grub_strcmp (cmdname, "builtin") =3D=3D 0)
> +    {
> +      if (argv.argc < 2 || ! argv.args[1])
> +       {
> +         grub_script_argv_free (&argv);
> +         return grub_error (GRUB_ERR_BAD_ARGUMENT,
> +                            N_("no command is specified"));
> +       }
> +
> +      builtin =3D 1;
> +      cmdname =3D args[0];
> +      argc--;
> +      args++;
>      }
>    /* Allow user functions to override built in commands. */
> -  func =3D grub_script_function_find (cmdname);
> +  if (! builtin)
> +    func =3D grub_script_function_find (cmdname);
>    if (! func)
>      {
>        grub_errno =3D GRUB_ERR_NONE;
> --
> 1.8.3.2
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c2fd6c4458b104f9fd8716
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">I don&#39;t know the code much, but i think your change look=
s like a hack.<br>
I fell missing an internal command registration in main.c, a small function=
 to handle the command, and an extra parameter in grub_script_execute_cmdli=
ne to allow/exclude user defined commands so that it can be called from bui=
ltin, and a change in the documentation to advertise about builtin command.=
<br>

Cheers</p>
<div class=3D"gmail_quote">Le 22 mai 2014 08:46, &quot;Glenn Washburn&quot;=
 &lt;<a href=3D"mailto:development@efficientek.com">development@efficientek=
.com</a>&gt; a =C3=A9crit :<br type=3D"attribution"><blockquote class=3D"gm=
ail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-le=
ft:1ex">
This is implements the builtin pseudo-command.<br>
<br>
---<br>
=C2=A0grub-core/script/execute.c | 25 +++++++++++++++++++++----<br>
=C2=A01 file changed, 21 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/script/execute.c b/grub-core/script/execute.c<br>
index 857f8c6..2dbc17f 100644<br>
--- a/grub-core/script/execute.c<br>
+++ b/grub-core/script/execute.c<br>
@@ -917,6 +917,7 @@ grub_script_execute_cmdline (struct grub_script_cmd<br>
*cmd) int argc;<br>
=C2=A0 =C2=A0char **args;<br>
=C2=A0 =C2=A0int invert;<br>
+ =C2=A0int builtin;<br>
=C2=A0 =C2=A0struct grub_script_argv argv =3D { 0, 0, 0 };<br>
<br>
=C2=A0 =C2=A0/* Lookup the command. =C2=A0*/<br>
@@ -924,6 +925,7 @@ grub_script_execute_cmdline (struct grub_script_cmd<br>
*cmd) return grub_errno;<br>
<br>
=C2=A0 =C2=A0invert =3D 0;<br>
+ =C2=A0builtin =3D 0;<br>
=C2=A0 =C2=A0argc =3D argv.argc - 1;<br>
=C2=A0 =C2=A0args =3D argv.args + 1;<br>
=C2=A0 =C2=A0cmdname =3D argv.args[0];<br>
@@ -937,12 +939,27 @@ grub_script_execute_cmdline (struct<br>
grub_script_cmd *cmd) }<br>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0invert =3D 1;<br>
- =C2=A0 =C2=A0 =C2=A0argc =3D argv.argc - 2;<br>
- =C2=A0 =C2=A0 =C2=A0args =3D argv.args + 2;<br>
- =C2=A0 =C2=A0 =C2=A0cmdname =3D argv.args[1];<br>
+ =C2=A0 =C2=A0 =C2=A0cmdname =3D args[0];<br>
+ =C2=A0 =C2=A0 =C2=A0argc--;<br>
+ =C2=A0 =C2=A0 =C2=A0args++;<br>
+ =C2=A0 =C2=A0}<br>
+ =C2=A0if (grub_strcmp (cmdname, &quot;builtin&quot;) =3D=3D 0)<br>
+ =C2=A0 =C2=A0{<br>
+ =C2=A0 =C2=A0 =C2=A0if (argv.argc &lt; 2 || ! argv.args[1])<br>
+ =C2=A0 =C2=A0 =C2=A0 {<br>
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_script_argv_free (&amp;argv);<br>
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 return grub_error (GRUB_ERR_BAD_ARGUMENT,<br>
+ =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0N_(&quot;no command is specified&quot;));<br>
+ =C2=A0 =C2=A0 =C2=A0 }<br>
+<br>
+ =C2=A0 =C2=A0 =C2=A0builtin =3D 1;<br>
+ =C2=A0 =C2=A0 =C2=A0cmdname =3D args[0];<br>
+ =C2=A0 =C2=A0 =C2=A0argc--;<br>
+ =C2=A0 =C2=A0 =C2=A0args++;<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0/* Allow user functions to override built in commands. */<br>
- =C2=A0func =3D grub_script_function_find (cmdname);<br>
+ =C2=A0if (! builtin)<br>
+ =C2=A0 =C2=A0func =3D grub_script_function_find (cmdname);<br>
=C2=A0 =C2=A0if (! func)<br>
=C2=A0 =C2=A0 =C2=A0{<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_errno =3D GRUB_ERR_NONE;<br>
--<br>
1.8.3.2<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a11c2fd6c4458b104f9fd8716--

