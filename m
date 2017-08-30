Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dn2vX-0008Mv-1V
	for mharc-grub-devel@gnu.org; Wed, 30 Aug 2017 09:21:03 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49932)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dn2vU-0008LS-MB
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:21:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dn2vT-0001tw-1z
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:21:00 -0400
Received: from mail-oi0-x243.google.com ([2607:f8b0:4003:c06::243]:38710)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dn2vS-0001sT-Rd
	for grub-devel@gnu.org; Wed, 30 Aug 2017 09:20:58 -0400
Received: by mail-oi0-x243.google.com with SMTP id r203so5500223oih.5
	for <grub-devel@gnu.org>; Wed, 30 Aug 2017 06:20:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=h2vPY892UyNGdBavq9hIX/Q/CGITBwFCwId6EcoXGWY=;
	b=KQJJqY2rVy3sXbVDJegBoVDMIs/L1aeKhWXNQt4TXcJwcfgrAwkCAC8xAA7SOl+dWT
	HDrbfASzwSZyeM0hRi8tMsS3uBFFSKSqo7P4k7gMhws3U4nWFWl4rm0ZQbiT1YvY7J+m
	gbgWgT11lgt84qK8DSVsP1yaI45OSDMFpGj+uBL9SdY2OvtRi4SYvjY9qxL9h7OdHzGt
	LD5KZzpI48k5dJp82JbbdojuL2pbBZx/UvfRtnf5npTAPT33xcDbvmXH7Jq+sZKZ0GEf
	IQl2UISYhmXXHJkGIy7FDcvsVuLGAdNfNW9WCoG3545YQVUIw4qMr91Al2PDrvSCAkmd
	N2mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=h2vPY892UyNGdBavq9hIX/Q/CGITBwFCwId6EcoXGWY=;
	b=AiVmFnu+CiXo5gjZML/grPk1RsVk5bq/O/PYkMPFks1Y/WLXFNyIZeleaIu7OuwVrC
	S5n8HomqgJzfb1lWqM2c5y/erEhpyrIPCFagDP2opM6iFitq4yptOFvTyGWIbKb6Td+7
	MuIdauL3N+fOjH/tAgnxU+umhGTonOKlQNBrL3ZiOE5/AgD7ND2+W4UOl/oGP2NcTSXn
	i4TobsJB0FQOtiJ+Zpv/Ari3e9lvrBGmf1Cdwfj8BXt0S0u6jEawZgFQXsqIBmvw8hnN
	W5d+UOMzXs0xroqALsplitOZoOaaKVVp0cm2429MFQ3Scsx6QjBmrUq7Y/jqmfnkMNKd
	UQ5g==
X-Gm-Message-State: AHYfb5joRhjk5jubsecc13fVkXfq/Ek/osBIvQfSRYA2q6+3BukmERsf
	5ctndpthSEPPqOhX3s2aABcX3+KF5GYt
X-Received: by 10.202.244.78 with SMTP id s75mr1634752oih.207.1504099256596;
	Wed, 30 Aug 2017 06:20:56 -0700 (PDT)
MIME-Version: 1.0
References: <9c10e081472221f2481eba2f627cb778790b6a9b.1503946610.git.ps@pks.im>
In-Reply-To: <9c10e081472221f2481eba2f627cb778790b6a9b.1503946610.git.ps@pks.im>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 30 Aug 2017 13:20:45 +0000
Message-ID: <CAEaD8JPNzQ7SerSzq2qM=OGN6WsVAUMHWnxiz7P+-YZj4GKRQA@mail.gmail.com>
Subject: Re: [PATCH] unix exec: avoid atexit handlers when child exits
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Patrick Steinhardt <ps@pks.im>
Content-Type: multipart/alternative; boundary="001a1134e6ace57e5c0557f86569"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c06::243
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
X-List-Received-Date: Wed, 30 Aug 2017 13:21:02 -0000

--001a1134e6ace57e5c0557f86569
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Comitted, thanks

Le Mon, Aug 28, 2017 =C3=A0 8:58 PM, Patrick Steinhardt <ps@pks.im> a =C3=
=A9crit :

> The `grub_util_exec_redirect_all` helper function can be used to
> spawn an executable and redirect its output to some files. After calling
> `fork()`, the parent will wait for the child to terminate with
> `waitpid()` while the child prepares its file descriptors, environment
> and finally calls `execvp()`. If something in the children's setup
> fails, it will stop by calling `exit(127)`.
>
> Calling `exit()` will cause any function registered via `atexit()` to be
> executed, which is usually the wrong thing to do in a child. And
> actually, one can easily observe faulty behaviour on musl-based systems
> without modprobe(8) installed: executing `grub-install --help` will call
> `grub_util_exec_redirect_all` with "modprobe", which obviously fails if
> modprobe(8) is not installed. Due to the child now exiting and invoking
> the `atexit()` handlers, it will clean up some data structures of the
> parent and cause it to be deadlocked in the `waitpid()` syscall.
>
> The issue can easily be fixed by calling `_exit(127)` instead, which is
> especially designed to be called when the atexit-handlers should not be
> executed.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  grub-core/osdep/unix/exec.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
>
> diff --git a/grub-core/osdep/unix/exec.c b/grub-core/osdep/unix/exec.c
> index 935ff120e..db3259f65 100644
> --- a/grub-core/osdep/unix/exec.c
> +++ b/grub-core/osdep/unix/exec.c
> @@ -99,7 +99,7 @@ grub_util_exec_redirect_all (const char *const *argv,
> const char *stdin_file,
>         {
>           fd =3D open (stdin_file, O_RDONLY);
>           if (fd < 0)
> -           exit (127);
> +           _exit (127);
>           dup2 (fd, STDIN_FILENO);
>           close (fd);
>         }
> @@ -108,7 +108,7 @@ grub_util_exec_redirect_all (const char *const *argv,
> const char *stdin_file,
>         {
>           fd =3D open (stdout_file, O_WRONLY | O_CREAT, 0700);
>           if (fd < 0)
> -           exit (127);
> +           _exit (127);
>           dup2 (fd, STDOUT_FILENO);
>           close (fd);
>         }
> @@ -117,7 +117,7 @@ grub_util_exec_redirect_all (const char *const *argv,
> const char *stdin_file,
>         {
>           fd =3D open (stderr_file, O_WRONLY | O_CREAT, 0700);
>           if (fd < 0)
> -           exit (127);
> +           _exit (127);
>           dup2 (fd, STDERR_FILENO);
>           close (fd);
>         }
> @@ -126,7 +126,7 @@ grub_util_exec_redirect_all (const char *const *argv,
> const char *stdin_file,
>        setenv ("LC_ALL", "C", 1);
>
>        execvp ((char *) argv[0], (char **) argv);
> -      exit (127);
> +      _exit (127);
>      }
>    waitpid (pid, &status, 0);
>    if (!WIFEXITED (status))
> --
> 2.14.1
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a1134e6ace57e5c0557f86569
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Comitted, thanks</div><br><div class=3D"gmail_quote"><div =
dir=3D"ltr">Le=C2=A0Mon, Aug 28, 2017 =C3=A0=C2=A08:58 PM, Patrick Steinhar=
dt &lt;<a href=3D"mailto:ps@pks.im">ps@pks.im</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">The `grub_util_exec_redirect_all` he=
lper function can be used to<br>
spawn an executable and redirect its output to some files. After calling<br=
>
`fork()`, the parent will wait for the child to terminate with<br>
`waitpid()` while the child prepares its file descriptors, environment<br>
and finally calls `execvp()`. If something in the children&#39;s setup<br>
fails, it will stop by calling `exit(127)`.<br>
<br>
Calling `exit()` will cause any function registered via `atexit()` to be<br=
>
executed, which is usually the wrong thing to do in a child. And<br>
actually, one can easily observe faulty behaviour on musl-based systems<br>
without modprobe(8) installed: executing `grub-install --help` will call<br=
>
`grub_util_exec_redirect_all` with &quot;modprobe&quot;, which obviously fa=
ils if<br>
modprobe(8) is not installed. Due to the child now exiting and invoking<br>
the `atexit()` handlers, it will clean up some data structures of the<br>
parent and cause it to be deadlocked in the `waitpid()` syscall.<br>
<br>
The issue can easily be fixed by calling `_exit(127)` instead, which is<br>
especially designed to be called when the atexit-handlers should not be<br>
executed.<br>
<br>
Signed-off-by: Patrick Steinhardt &lt;<a href=3D"mailto:ps@pks.im" target=
=3D"_blank">ps@pks.im</a>&gt;<br>
---<br>
=C2=A0grub-core/osdep/unix/exec.c | 8 ++++----<br>
=C2=A01 file changed, 4 insertions(+), 4 deletions(-)<br>
<br>
diff --git a/grub-core/osdep/unix/exec.c b/grub-core/osdep/unix/exec.c<br>
index 935ff120e..db3259f65 100644<br>
--- a/grub-core/osdep/unix/exec.c<br>
+++ b/grub-core/osdep/unix/exec.c<br>
@@ -99,7 +99,7 @@ grub_util_exec_redirect_all (const char *const *argv, con=
st char *stdin_file,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fd =3D open (stdin_file, O_RDONLY);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (fd &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0exit (127);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0_exit (127);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dup2 (fd, STDIN_FILENO);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 close (fd);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -108,7 +108,7 @@ grub_util_exec_redirect_all (const char *const *argv, c=
onst char *stdin_file,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fd =3D open (stdout_file, O_WRONLY | O_C=
REAT, 0700);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (fd &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0exit (127);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0_exit (127);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dup2 (fd, STDOUT_FILENO);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 close (fd);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -117,7 +117,7 @@ grub_util_exec_redirect_all (const char *const *argv, c=
onst char *stdin_file,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 fd =3D open (stderr_file, O_WRONLY | O_C=
REAT, 0700);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (fd &lt; 0)<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0exit (127);<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0_exit (127);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 dup2 (fd, STDERR_FILENO);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 close (fd);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 }<br>
@@ -126,7 +126,7 @@ grub_util_exec_redirect_all (const char *const *argv, c=
onst char *stdin_file,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0setenv (&quot;LC_ALL&quot;, &quot;C&quot;, 1);<b=
r>
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0execvp ((char *) argv[0], (char **) argv);<br>
-=C2=A0 =C2=A0 =C2=A0 exit (127);<br>
+=C2=A0 =C2=A0 =C2=A0 _exit (127);<br>
=C2=A0 =C2=A0 =C2=A0}<br>
=C2=A0 =C2=A0waitpid (pid, &amp;status, 0);<br>
=C2=A0 =C2=A0if (!WIFEXITED (status))<br>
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

--001a1134e6ace57e5c0557f86569--

