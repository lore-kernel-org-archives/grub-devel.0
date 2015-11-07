Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zv3nt-0000UT-RG
	for mharc-grub-devel@gnu.org; Sat, 07 Nov 2015 08:45:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59121)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zv3nr-0000Py-A0
	for grub-devel@gnu.org; Sat, 07 Nov 2015 08:45:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zv3np-00089c-QZ
	for grub-devel@gnu.org; Sat, 07 Nov 2015 08:45:11 -0500
Received: from mail-wm0-x233.google.com ([2a00:1450:400c:c09::233]:34015)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zv3np-000897-JB
	for grub-devel@gnu.org; Sat, 07 Nov 2015 08:45:09 -0500
Received: by wmnn186 with SMTP id n186so62854507wmn.1
	for <grub-devel@gnu.org>; Sat, 07 Nov 2015 05:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=6AzbDk0SyacoJiSeqKmQPbTswZ+Q2FeLQKJB22edGpU=;
	b=MACduUH7nk3RqU3vekzevjanAi0QgYcr4Z3zAv1XWjPgfCMxp+Lf2751KzOpu+MItB
	+InKrxMf6DgBu9msvbSgh3nCn/vnIZMC6ozHYciICJirwj34Eib43Al/mvto7tLqdvrx
	ob36K+5zN2eQd/Kkx2HDQaRQiYnUjjroIh+441w783uNdzi/fTL6PCc+x5l8b/LFYNG9
	TiRVtvt2SXvMrDJvpkLIK/9q8a/NrjoqGasXNiZuEwQAPECi+icDfeyX2Hk6NySlx62R
	4giThyBUjdxRgz3T+bRqz3q1dL4mWMuwJQRVTRx4dzIn6APT95essujHMqene/3rM87P
	1VNg==
MIME-Version: 1.0
X-Received: by 10.28.211.143 with SMTP id k137mr16357013wmg.49.1446903909100; 
	Sat, 07 Nov 2015 05:45:09 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sat, 7 Nov 2015 05:45:08 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Sat, 7 Nov 2015 05:45:08 -0800 (PST)
In-Reply-To: <1446891714-10249-1-git-send-email-arvidjaar@gmail.com>
References: <1446891714-10249-1-git-send-email-arvidjaar@gmail.com>
Date: Sat, 7 Nov 2015 14:45:08 +0100
Message-ID: <CAEaD8JOhst_K9Z7cru8KcfqxJ70MnS_AR=caHTDPBq1G8wv4+A@mail.gmail.com>
Subject: Re: [PATCH] doc: document config_directory and config_file variables
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114683d486bd8c0523f391a6
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::233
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
X-List-Received-Date: Sat, 07 Nov 2015 13:45:12 -0000

--001a114683d486bd8c0523f391a6
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Go ahead
Le 7 nov. 2015 11:22 AM, "Andrey Borzenkov" <arvidjaar@gmail.com> a =C3=A9c=
rit :

> People are using this variable and it should be documented.
>
> ---
>  docs/grub.texi | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/docs/grub.texi b/docs/grub.texi
> index b9f41a7..db765a3 100644
> --- a/docs/grub.texi
> +++ b/docs/grub.texi
> @@ -3038,6 +3038,8 @@ These variables have special meaning to GRUB.
>  * cmdpath::
>  * color_highlight::
>  * color_normal::
> +* config_directory::
> +* config_file::
>  * debug::
>  * default::
>  * fallback::
> @@ -3180,6 +3182,22 @@ matching colors of first half.
>  to support whole rgb24 palette but currently there is no compelling reas=
on
>  to go beyond the current 16 colors.
>
> +
> +@node config_directory
> +@subsection config_directory
> +
> +This variable is automatically set by GRUB to the directory part of
> +current configuration file name (@pxref{config_file}).
> +
> +
> +@node config_file
> +@subsection config_file
> +
> +This variable is automatically set by GRUB to the name of configuration
> file that is being
> +processed by commands @command{configfile} (@pxref{configfile}) or
> @command{normal}
> +(@pxref{normal}).  It is restored to the previous value when command
> completes.
> +
> +
>  @node debug
>  @subsection debug
>
> --
> tg: (c1fbc26..) u/config_directory (depends on: master)
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a114683d486bd8c0523f391a6
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">Go ahead</p>
<div class=3D"gmail_quote">Le=C2=A07 nov. 2015 11:22 AM, &quot;Andrey Borze=
nkov&quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</=
a>&gt; a =C3=A9crit=C2=A0:<br type=3D"attribution"><blockquote class=3D"gma=
il_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-lef=
t:1ex">People are using this variable and it should be documented.<br>
<br>
---<br>
=C2=A0docs/grub.texi | 18 ++++++++++++++++++<br>
=C2=A01 file changed, 18 insertions(+)<br>
<br>
diff --git a/docs/grub.texi b/docs/grub.texi<br>
index b9f41a7..db765a3 100644<br>
--- a/docs/grub.texi<br>
+++ b/docs/grub.texi<br>
@@ -3038,6 +3038,8 @@ These variables have special meaning to GRUB.<br>
=C2=A0* cmdpath::<br>
=C2=A0* color_highlight::<br>
=C2=A0* color_normal::<br>
+* config_directory::<br>
+* config_file::<br>
=C2=A0* debug::<br>
=C2=A0* default::<br>
=C2=A0* fallback::<br>
@@ -3180,6 +3182,22 @@ matching colors of first half.<br>
=C2=A0to support whole rgb24 palette but currently there is no compelling r=
eason<br>
=C2=A0to go beyond the current 16 colors.<br>
<br>
+<br>
+@node config_directory<br>
+@subsection config_directory<br>
+<br>
+This variable is automatically set by GRUB to the directory part of<br>
+current configuration file name (@pxref{config_file}).<br>
+<br>
+<br>
+@node config_file<br>
+@subsection config_file<br>
+<br>
+This variable is automatically set by GRUB to the name of configuration fi=
le that is being<br>
+processed by commands @command{configfile} (@pxref{configfile}) or @comman=
d{normal}<br>
+(@pxref{normal}).=C2=A0 It is restored to the previous value when command =
completes.<br>
+<br>
+<br>
=C2=A0@node debug<br>
=C2=A0@subsection debug<br>
<br>
--<br>
tg: (c1fbc26..) u/config_directory (depends on: master)<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--001a114683d486bd8c0523f391a6--

