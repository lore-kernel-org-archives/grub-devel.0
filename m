Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b6uJa-0000tb-8G
	for mharc-grub-devel@gnu.org; Sun, 29 May 2016 02:35:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38258)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1b6uJW-0000p2-5U
	for grub-devel@gnu.org; Sun, 29 May 2016 02:35:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1b6uJT-0003Ys-8B
	for grub-devel@gnu.org; Sun, 29 May 2016 02:35:05 -0400
Received: from mail-wm0-x234.google.com ([2a00:1450:400c:c09::234]:37864)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1b6uJS-0003Wr-SB
	for grub-devel@gnu.org; Sun, 29 May 2016 02:35:03 -0400
Received: by mail-wm0-x234.google.com with SMTP id z87so36073411wmh.0
	for <grub-devel@gnu.org>; Sat, 28 May 2016 23:35:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=UALegYiWm5tJpn4hdwHEGWsWIgOx8P3GtwHsQDK3Rdk=;
	b=xfSH8fspyew+4mvmYTgmmxFdrSi2vue+v69GrJl56LWuPnIQ7fyh6mC1wZ2jGbC161
	f10xWEb0zNbKyx/DSK0MGwhqJclIPw/eGLsdfoHBbQV05o4MULdTA9oeEHiT6Pb2erz0
	PY0OgJ4Ms/VIlZE6WVxccWHNvZUBODuOrq4x5rxMuzSVBYbTloNCnBTBPRaR6nauFuUY
	FX37rHq19Qw/ynvYQvyteDQt/z954tN/iyNez3vtMBuLo2nU9AI8ixLaqy3pKy6pkPvT
	r2GnkzpAP9enyEFpr3kLISpPyT9uIKbwoXJjNW426s1DL82itiyPrBfVsc3dRNAlW882
	E51Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=UALegYiWm5tJpn4hdwHEGWsWIgOx8P3GtwHsQDK3Rdk=;
	b=Bl44ZgGU2gO7CqmRaDb09XpTGi9dT2uRap+n3cjk335bEG5pTNAyhN2aSagBLA3nR2
	lVlyk8Qk2dSgOWK8RtEYk+FrHNrSY6gbZYD4CPgADqIgePDKvrTqdY+Pm2HkiVk3h7Pv
	kZpGZLzlLz89GMgZcstUOiRMPyKtvlElHumY2morXnnpZxG3I4GwOGFT7RYGcluyscJW
	0k0OhTju0nqDc9VsLIw/5JmR97t3l50e+jOe3Ei6wzY30oLAf+9ve7UcJp9LC60iDRud
	rB426pwR83SZfeJab+UwSdkLCvINYBLkj8M97AaQMFj72U/sgS24iBL101+Og3S1cEEY
	OTfA==
X-Gm-Message-State: ALyK8tL01CwVhs7GabzHkk9S8CEwV9pTeRSybvrd6+85p/tgxEFS149uVwSUxOVszqSTnURTt9JTvUEmIfnjeg==
X-Received: by 10.194.95.66 with SMTP id di2mr9564353wjb.12.1464503700883;
	Sat, 28 May 2016 23:35:00 -0700 (PDT)
MIME-Version: 1.0
References: <574a17a0.c534620a.9ba76.2890@mx.google.com>
In-Reply-To: <574a17a0.c534620a.9ba76.2890@mx.google.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 29 May 2016 06:34:51 +0000
Message-ID: <CAEaD8JN=g8R9FOedrT6U4G3xUomYmVad09RPmX4LAS1Z=GHdVA@mail.gmail.com>
Subject: Re: [PATCH 2/2] Add --debug to set -x for a few grub commands
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bb0498edd0e760533f55622
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::234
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
X-List-Received-Date: Sun, 29 May 2016 06:35:08 -0000

--047d7bb0498edd0e760533f55622
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

What is advantage compared with running scripts with bash -x script name ?

Le dim. 29 mai 2016 07:54, Andrew Worsley <amworsley@gmail.com> a =C3=A9cri=
t :

> ---
>  util/grub-kbdcomp.in     | 2 ++
>  util/grub-mkconfig.in    | 2 ++
>  util/grub-reboot.in      | 2 ++
>  util/grub-set-default.in | 2 ++
>  4 files changed, 8 insertions(+)
>
> diff --git a/util/grub-kbdcomp.in b/util/grub-kbdcomp.in
> index a15ec24..74a3ffd 100644
> --- a/util/grub-kbdcomp.in
> +++ b/util/grub-kbdcomp.in
> @@ -27,6 +27,7 @@ usage () {
>      print_option_help "-h, --help" "$(gettext "print this message and
> exit")"
>      print_option_help "-V, --version" "$(gettext "print the version
> information and exit")"
>      print_option_help "-o, --output=3D$(gettext FILE)" "$(gettext "save
> output in FILE [required]")"
> +    print_option_help "-d, --debug" "$(gettext "print shell commands as
> they are run")"
>      echo
>      gettext_printf "%s generates a keyboard layout for GRUB using
> ckbcomp\n" "$self"
>      echo
> @@ -61,6 +62,7 @@ do
>         output=3D`argument $option "$@"`; shift ;;
>      --output=3D*)
>         output=3D`echo "$option" | sed 's/--output=3D//'` ;;
> +        -d | --debug) set -x ;;
>      *)
>         ckbcomp_options=3D"$ckbcomp_options $option";;
>      esac
> diff --git a/util/grub-mkconfig.in b/util/grub-mkconfig.in
> index f8496d2..2ce73a5 100644
> --- a/util/grub-mkconfig.in
> +++ b/util/grub-mkconfig.in
> @@ -60,6 +60,7 @@ usage () {
>      print_option_help "-o, --output=3D$(gettext FILE)" "$(gettext "outpu=
t
> generated config to FILE [default=3Dstdout]")"
>      print_option_help "-h, --help" "$(gettext "print this message and
> exit")"
>      print_option_help "-v, --version" "$(gettext "print the version
> information and exit")"
> +    print_option_help "-d, --debug" "$(gettext "print shell commands as
> they are run")"
>      echo
>      gettext "Report bugs to <bug-grub@gnu.org>."; echo
>  }
> @@ -88,6 +89,7 @@ do
>      -V | --version)
>         echo "$self (${PACKAGE_NAME}) ${PACKAGE_VERSION}"
>         exit 0 ;;
> +    -d | --debug) set -x ;;
>      -o | --output)
>         grub_cfg=3D`argument $option "$@"`; shift;;
>      --output=3D*)
> diff --git a/util/grub-reboot.in b/util/grub-reboot.in
> index 4d4f757..c8fa19c 100644
> --- a/util/grub-reboot.in
> +++ b/util/grub-reboot.in
> @@ -48,6 +48,7 @@ usage () {
>      gettext "Set the default boot menu entry for GRUB, for the next boot
> only."; echo
>      print_option_help "-h, --help" "$(gettext "print this message and
> exit")"
>      print_option_help "-V, --version" "$(gettext "print the version
> information and exit")"
> +    print_option_help "-d, --debug" "$(gettext "print shell commands as
> they are run")"
>      dirmsg=3D"$(gettext_printf "expect GRUB images under the directory
> DIR/%s instead of the %s directory" "@grubdirname@" "$grubdir")"
>      print_option_help "--boot-directory=3D$(gettext "DIR")" "$dirmsg"
>      echo
> @@ -84,6 +85,7 @@ do
>      -V | --version)
>         echo "$self (${PACKAGE_NAME}) ${PACKAGE_VERSION}"
>         exit 0 ;;
> +    -d | --debug) set -x ;;
>
>  # Accept for compatibility
>      --root-directory)
> diff --git a/util/grub-set-default.in b/util/grub-set-default.in
> index 6036f81..ebc3ae9 100644
> --- a/util/grub-set-default.in
> +++ b/util/grub-set-default.in
> @@ -50,6 +50,7 @@ usage () {
>      echo
>      print_option_help "-h, --help" "$(gettext "print this message and
> exit")"
>      print_option_help "-V, --version" "$(gettext "print the version
> information and exit")"
> +    print_option_help "-d, --debug" "$(gettext "print shell commands as
> they are run")"
>      dirmsg=3D"$(gettext_printf "expect GRUB images under the directory
> DIR/%s instead of the %s directory" "@grubdirname@" "$grubdir")"
>      print_option_help "--boot-directory=3D$(gettext "DIR")" "$dirmsg"
>      echo
> @@ -82,6 +83,7 @@ do
>      -V | --version)
>         echo "$self (${PACKAGE_NAME}) ${PACKAGE_VERSION}"
>         exit 0 ;;
> +    -d | --debug) set -x ;;
>
>  # Accept for compatibility
>      --root-directory)
> --
> 2.1.4
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bb0498edd0e760533f55622
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

What is advantage compared with running scripts with bash -x script name ?<=
br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le dim. 29 mai 2016 07:5=
4, Andrew Worsley &lt;<a href=3D"mailto:amworsley@gmail.com">amworsley@gmai=
l.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">-=
--<br>
=C2=A0util/<a href=3D"http://grub-kbdcomp.in" rel=3D"noreferrer" target=3D"=
_blank">grub-kbdcomp.in</a>=C2=A0 =C2=A0 =C2=A0| 2 ++<br>
=C2=A0util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" target=3D=
"_blank">grub-mkconfig.in</a>=C2=A0 =C2=A0 | 2 ++<br>
=C2=A0util/<a href=3D"http://grub-reboot.in" rel=3D"noreferrer" target=3D"_=
blank">grub-reboot.in</a>=C2=A0 =C2=A0 =C2=A0 | 2 ++<br>
=C2=A0util/<a href=3D"http://grub-set-default.in" rel=3D"noreferrer" target=
=3D"_blank">grub-set-default.in</a> | 2 ++<br>
=C2=A04 files changed, 8 insertions(+)<br>
<br>
diff --git a/util/<a href=3D"http://grub-kbdcomp.in" rel=3D"noreferrer" tar=
get=3D"_blank">grub-kbdcomp.in</a> b/util/<a href=3D"http://grub-kbdcomp.in=
" rel=3D"noreferrer" target=3D"_blank">grub-kbdcomp.in</a><br>
index a15ec24..74a3ffd 100644<br>
--- a/util/<a href=3D"http://grub-kbdcomp.in" rel=3D"noreferrer" target=3D"=
_blank">grub-kbdcomp.in</a><br>
+++ b/util/<a href=3D"http://grub-kbdcomp.in" rel=3D"noreferrer" target=3D"=
_blank">grub-kbdcomp.in</a><br>
@@ -27,6 +27,7 @@ usage () {<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-h, --help&quot; &quot;$(gettex=
t &quot;print this message and exit&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-V, --version&quot; &quot;$(get=
text &quot;print the version information and exit&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-o, --output=3D$(gettext FILE)&=
quot; &quot;$(gettext &quot;save output in FILE [required]&quot;)&quot;<br>
+=C2=A0 =C2=A0 print_option_help &quot;-d, --debug&quot; &quot;$(gettext &q=
uot;print shell commands as they are run&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
=C2=A0 =C2=A0 =C2=A0gettext_printf &quot;%s generates a keyboard layout for=
 GRUB using ckbcomp\n&quot; &quot;$self&quot;<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
@@ -61,6 +62,7 @@ do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 output=3D`argument $option &quot;$@&quot;`; shi=
ft ;;<br>
=C2=A0 =C2=A0 =C2=A0--output=3D*)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 output=3D`echo &quot;$option&quot; | sed &#39;s=
/--output=3D//&#39;` ;;<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 -d | --debug) set -x ;;<br>
=C2=A0 =C2=A0 =C2=A0*)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 ckbcomp_options=3D&quot;$ckbcomp_options $optio=
n&quot;;;<br>
=C2=A0 =C2=A0 =C2=A0esac<br>
diff --git a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" ta=
rget=3D"_blank">grub-mkconfig.in</a> b/util/<a href=3D"http://grub-mkconfig=
.in" rel=3D"noreferrer" target=3D"_blank">grub-mkconfig.in</a><br>
index f8496d2..2ce73a5 100644<br>
--- a/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" target=3D=
"_blank">grub-mkconfig.in</a><br>
+++ b/util/<a href=3D"http://grub-mkconfig.in" rel=3D"noreferrer" target=3D=
"_blank">grub-mkconfig.in</a><br>
@@ -60,6 +60,7 @@ usage () {<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-o, --output=3D$(gettext FILE)&=
quot; &quot;$(gettext &quot;output generated config to FILE [default=3Dstdo=
ut]&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-h, --help&quot; &quot;$(gettex=
t &quot;print this message and exit&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-v, --version&quot; &quot;$(get=
text &quot;print the version information and exit&quot;)&quot;<br>
+=C2=A0 =C2=A0 print_option_help &quot;-d, --debug&quot; &quot;$(gettext &q=
uot;print shell commands as they are run&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
=C2=A0 =C2=A0 =C2=A0gettext &quot;Report bugs to &lt;<a href=3D"mailto:bug-=
grub@gnu.org" target=3D"_blank">bug-grub@gnu.org</a>&gt;.&quot;; echo<br>
=C2=A0}<br>
@@ -88,6 +89,7 @@ do<br>
=C2=A0 =C2=A0 =C2=A0-V | --version)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;$self (${PACKAGE_NAME}) ${PACKAGE_VE=
RSION}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 0 ;;<br>
+=C2=A0 =C2=A0 -d | --debug) set -x ;;<br>
=C2=A0 =C2=A0 =C2=A0-o | --output)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_cfg=3D`argument $option &quot;$@&quot;`; s=
hift;;<br>
=C2=A0 =C2=A0 =C2=A0--output=3D*)<br>
diff --git a/util/<a href=3D"http://grub-reboot.in" rel=3D"noreferrer" targ=
et=3D"_blank">grub-reboot.in</a> b/util/<a href=3D"http://grub-reboot.in" r=
el=3D"noreferrer" target=3D"_blank">grub-reboot.in</a><br>
index 4d4f757..c8fa19c 100644<br>
--- a/util/<a href=3D"http://grub-reboot.in" rel=3D"noreferrer" target=3D"_=
blank">grub-reboot.in</a><br>
+++ b/util/<a href=3D"http://grub-reboot.in" rel=3D"noreferrer" target=3D"_=
blank">grub-reboot.in</a><br>
@@ -48,6 +48,7 @@ usage () {<br>
=C2=A0 =C2=A0 =C2=A0gettext &quot;Set the default boot menu entry for GRUB,=
 for the next boot only.&quot;; echo<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-h, --help&quot; &quot;$(gettex=
t &quot;print this message and exit&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-V, --version&quot; &quot;$(get=
text &quot;print the version information and exit&quot;)&quot;<br>
+=C2=A0 =C2=A0 print_option_help &quot;-d, --debug&quot; &quot;$(gettext &q=
uot;print shell commands as they are run&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0dirmsg=3D&quot;$(gettext_printf &quot;expect GRUB image=
s under the directory DIR/%s instead of the %s directory&quot; &quot;@grubd=
irname@&quot; &quot;$grubdir&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;--boot-directory=3D$(gettext &q=
uot;DIR&quot;)&quot; &quot;$dirmsg&quot;<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
@@ -84,6 +85,7 @@ do<br>
=C2=A0 =C2=A0 =C2=A0-V | --version)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;$self (${PACKAGE_NAME}) ${PACKAGE_VE=
RSION}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 0 ;;<br>
+=C2=A0 =C2=A0 -d | --debug) set -x ;;<br>
<br>
=C2=A0# Accept for compatibility<br>
=C2=A0 =C2=A0 =C2=A0--root-directory)<br>
diff --git a/util/<a href=3D"http://grub-set-default.in" rel=3D"noreferrer"=
 target=3D"_blank">grub-set-default.in</a> b/util/<a href=3D"http://grub-se=
t-default.in" rel=3D"noreferrer" target=3D"_blank">grub-set-default.in</a><=
br>
index 6036f81..ebc3ae9 100644<br>
--- a/util/<a href=3D"http://grub-set-default.in" rel=3D"noreferrer" target=
=3D"_blank">grub-set-default.in</a><br>
+++ b/util/<a href=3D"http://grub-set-default.in" rel=3D"noreferrer" target=
=3D"_blank">grub-set-default.in</a><br>
@@ -50,6 +50,7 @@ usage () {<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-h, --help&quot; &quot;$(gettex=
t &quot;print this message and exit&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;-V, --version&quot; &quot;$(get=
text &quot;print the version information and exit&quot;)&quot;<br>
+=C2=A0 =C2=A0 print_option_help &quot;-d, --debug&quot; &quot;$(gettext &q=
uot;print shell commands as they are run&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0dirmsg=3D&quot;$(gettext_printf &quot;expect GRUB image=
s under the directory DIR/%s instead of the %s directory&quot; &quot;@grubd=
irname@&quot; &quot;$grubdir&quot;)&quot;<br>
=C2=A0 =C2=A0 =C2=A0print_option_help &quot;--boot-directory=3D$(gettext &q=
uot;DIR&quot;)&quot; &quot;$dirmsg&quot;<br>
=C2=A0 =C2=A0 =C2=A0echo<br>
@@ -82,6 +83,7 @@ do<br>
=C2=A0 =C2=A0 =C2=A0-V | --version)<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 echo &quot;$self (${PACKAGE_NAME}) ${PACKAGE_VE=
RSION}&quot;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 exit 0 ;;<br>
+=C2=A0 =C2=A0 -d | --debug) set -x ;;<br>
<br>
=C2=A0# Accept for compatibility<br>
=C2=A0 =C2=A0 =C2=A0--root-directory)<br>
--<br>
2.1.4<br>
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

--047d7bb0498edd0e760533f55622--

