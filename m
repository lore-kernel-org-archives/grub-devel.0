Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vlv8q-0005QW-Lf
	for mharc-grub-devel@gnu.org; Thu, 28 Nov 2013 01:32:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38635)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlv8n-0005Oy-0O
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:31:58 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlv8l-0000X8-Db
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:31:56 -0500
Received: from mail-we0-x232.google.com ([2a00:1450:400c:c03::232]:44811)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Vlv8l-0000Ww-2b
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:31:55 -0500
Received: by mail-we0-f178.google.com with SMTP id u57so2037632wes.23
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 22:31:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=rVuz2kR7GMVfdWpfLCDMig6eQNTDgoDmdUwLy5qYmfc=;
	b=Yt76+QDRC65XXMBRJDs/dhBcbGFVgjtj+8h6zXZ2p5D+poB/4FSXBQKpD/GbTWCRmB
	TnwLy+qulDivPjmhQU0/pWyuKWh4VikWFJ9LMQ6SlfVR7R9uQ9pxQJ1k48neCHs+BQKL
	UyHnhh2GdSUL9nzQvUZsvQEuVt5CKcZ8T+P7jElOlYH1fDIJk0qma8XcFipb6/0AQlv+
	UXzL6RMiegbppVHnZsajQZM61i7biE3NmmIB/ThuEuzNwtpIwe28hHT/zXFtMlzpfa2s
	JA0TU3J9Y6a73jG+M0Q6hgzlddJydHm7gorVQnc4jZmD3wIzWtQBtcpvYdmVDM2QqYc2
	lIhw==
MIME-Version: 1.0
X-Received: by 10.180.36.80 with SMTP id o16mr920068wij.1.1385620314216; Wed,
	27 Nov 2013 22:31:54 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:31:54 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:31:54 -0800 (PST)
In-Reply-To: <20131127224154.7e2eb2a1@opensuse.site>
References: <518F74AA.6090907@gmail.com> <518F7544.5020202@gmail.com>
	<51975749.6030501@gmail.com> <51AB5B37.5050707@gmail.com>
	<20131127224154.7e2eb2a1@opensuse.site>
Date: Thu, 28 Nov 2013 07:31:54 +0100
Message-ID: <CAEaD8JPUUKooY2H2E1Z3YzEiAyJsQHHF8L9qZmb2dsD65+B5Mg@mail.gmail.com>
Subject: Re: [PATCH 2/2] ls core command: handle listing of the root directory
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=e89a8f50350e9f5f4f04ec36de62
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::232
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
X-List-Received-Date: Thu, 28 Nov 2013 06:31:58 -0000

--e89a8f50350e9f5f4f04ec36de62
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

this very confusing with 2 opposite patches in same mail. I don't have my
keys here. Feel free to commit documentation patch. If you commit on
Francesco's behalf don't forget --author
On Nov 27, 2013 7:42 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> What about this patch? Looks correct to me and reflects actual behavior.
>
>
> =D0=92 Sun, 02 Jun 2013 16:48:23 +0200
> Francesco Lavra <francescolavra.fl@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:
>
> > On 05/18/2013 12:26 PM, Francesco Lavra wrote:
> > > On 05/12/2013 12:56 PM, Francesco Lavra wrote:
> > >> Currently, listing of the root directory of a device with the comman=
d:
> > >> ls (device_name)
> > >> requires the underlying filesystem driver to handle an empty path
> > >> string as if it was the root directory path "/". This introduces
> > >> duplicated code across the different filesystem drivers. If a given
> > >> filesystem driver does not implement special handling of the empty
> > >> path string, the above command gives "error: invalid file name `'."
> > >> This error happens for instance with the ext4 filesystem.
> > >> The best place to handle correctly the empty path string and transfo=
rm
> > >> it in "/" is the function grub_core_cmd_ls(), so that handling from
> > >> each filesystem driver is not required anymore.
> > >
> > > After revision 5010, issuing the ls command with a device name as
> > > parameter gives a response such as:
> > > (device_name): Filesystem is <filesystem name>.
> > > But grub.texi says:
> > > "
> > > @deffn Command ls [arg @dots{}]
> > > List devices or files.
> > >
> > > With no arguments, print all devices known to GRUB.
> > >
> > > If the argument is a device name enclosed in parentheses (@pxref{Devi=
ce
> > > syntax}), then list all files at the root directory of that device.
> > >
> > > If the argument is a directory given as an absolute file name
> (@pxref{File
> > > name syntax}), then list the contents of that directory.
> > > @end deffn
> > > "
> > >
> > > Which is the correct behavior?
> >
> > Depending on the answer to the above question, you might want to
> > consider applying one of the two patches below, as you see fit.
> >
> > Regards,
> > Francesco
> >
> > 2013-06-02  Francesco Lavra  <francescolavra.fl@gmail.com>
> >
> >       * docs/grub.texi (ls): Fix command description in case of a devic=
e
> name
> >       passed as argument.
> >
> > =3D=3D=3D modified file 'docs/grub.texi'
> > --- docs/grub.texi    2013-05-11 05:23:26 +0000
> > +++ docs/grub.texi    2013-06-02 14:35:24 +0000
> > @@ -4049,7 +4049,7 @@
> >  With no arguments, print all devices known to GRUB.
> >
> >  If the argument is a device name enclosed in parentheses (@pxref{Devic=
e
> > -syntax}), then list all files at the root directory of that device.
> > +syntax}), then print the name of the filesystem of that device.
> >
> >  If the argument is a directory given as an absolute file name
> (@pxref{File
> >  name syntax}), then list the contents of that directory.
> >
> >
> > 2013-06-02  Francesco Lavra  <francescolavra.fl@gmail.com>
> >
> >       * grub-core/kern/corecmd.c (grub_core_cmd_ls): Fix listing of roo=
t
> >       directory contents.
> >
> > =3D=3D=3D modified file 'grub-core/kern/corecmd.c'
> > --- grub-core/kern/corecmd.c  2013-06-02 14:23:14 +0000
> > +++ grub-core/kern/corecmd.c  2013-06-02 14:28:24 +0000
> > @@ -147,13 +147,11 @@
> >
> >        if (! *path)
> >       {
> > -       if (grub_errno =3D=3D GRUB_ERR_UNKNOWN_FS)
> > -         grub_errno =3D GRUB_ERR_NONE;
> > -
> > -       grub_printf ("(%s): Filesystem is %s.\n",
> > -                    device_name, fs ? fs->name : "unknown");
> > +       /* The argument is a device name: list all files at the root
> directory
> > +          of the device. */
> > +       path =3D (char *) "/";
> >       }
> > -      else if (fs)
> > +      if (fs)
> >       {
> >         (fs->dir) (dev, path, grub_mini_print_files, NULL);
> >         grub_xputs ("\n");
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--e89a8f50350e9f5f4f04ec36de62
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p>this very confusing with 2 opposite patches in same mail. I don&#39;t ha=
ve my keys here. Feel free to commit documentation patch. If you commit on =
Francesco&#39;s behalf don&#39;t forget --author</p>
<div class=3D"gmail_quote">On Nov 27, 2013 7:42 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
What about this patch? Looks correct to me and reflects actual behavior.<br=
>
<br>
<br>
=D0=92 Sun, 02 Jun 2013 16:48:23 +0200<br>
Francesco Lavra &lt;<a href=3D"mailto:francescolavra.fl@gmail.com">francesc=
olavra.fl@gmail.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<br>
&gt; On 05/18/2013 12:26 PM, Francesco Lavra wrote:<br>
&gt; &gt; On 05/12/2013 12:56 PM, Francesco Lavra wrote:<br>
&gt; &gt;&gt; Currently, listing of the root directory of a device with the=
 command:<br>
&gt; &gt;&gt; ls (device_name)<br>
&gt; &gt;&gt; requires the underlying filesystem driver to handle an empty =
path<br>
&gt; &gt;&gt; string as if it was the root directory path &quot;/&quot;. Th=
is introduces<br>
&gt; &gt;&gt; duplicated code across the different filesystem drivers. If a=
 given<br>
&gt; &gt;&gt; filesystem driver does not implement special handling of the =
empty<br>
&gt; &gt;&gt; path string, the above command gives &quot;error: invalid fil=
e name `&#39;.&quot;<br>
&gt; &gt;&gt; This error happens for instance with the ext4 filesystem.<br>
&gt; &gt;&gt; The best place to handle correctly the empty path string and =
transform<br>
&gt; &gt;&gt; it in &quot;/&quot; is the function grub_core_cmd_ls(), so th=
at handling from<br>
&gt; &gt;&gt; each filesystem driver is not required anymore.<br>
&gt; &gt;<br>
&gt; &gt; After revision 5010, issuing the ls command with a device name as=
<br>
&gt; &gt; parameter gives a response such as:<br>
&gt; &gt; (device_name): Filesystem is &lt;filesystem name&gt;.<br>
&gt; &gt; But grub.texi says:<br>
&gt; &gt; &quot;<br>
&gt; &gt; @deffn Command ls [arg @dots{}]<br>
&gt; &gt; List devices or files.<br>
&gt; &gt;<br>
&gt; &gt; With no arguments, print all devices known to GRUB.<br>
&gt; &gt;<br>
&gt; &gt; If the argument is a device name enclosed in parentheses (@pxref{=
Device<br>
&gt; &gt; syntax}), then list all files at the root directory of that devic=
e.<br>
&gt; &gt;<br>
&gt; &gt; If the argument is a directory given as an absolute file name (@p=
xref{File<br>
&gt; &gt; name syntax}), then list the contents of that directory.<br>
&gt; &gt; @end deffn<br>
&gt; &gt; &quot;<br>
&gt; &gt;<br>
&gt; &gt; Which is the correct behavior?<br>
&gt;<br>
&gt; Depending on the answer to the above question, you might want to<br>
&gt; consider applying one of the two patches below, as you see fit.<br>
&gt;<br>
&gt; Regards,<br>
&gt; Francesco<br>
&gt;<br>
&gt; 2013-06-02 =C2=A0Francesco Lavra =C2=A0&lt;<a href=3D"mailto:francesco=
lavra.fl@gmail.com">francescolavra.fl@gmail.com</a>&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 * docs/grub.texi (ls): Fix command description in=
 case of a device name<br>
&gt; =C2=A0 =C2=A0 =C2=A0 passed as argument.<br>
&gt;<br>
&gt; =3D=3D=3D modified file &#39;docs/grub.texi&#39;<br>
&gt; --- docs/grub.texi =C2=A0 =C2=A02013-05-11 05:23:26 +0000<br>
&gt; +++ docs/grub.texi =C2=A0 =C2=A02013-06-02 14:35:24 +0000<br>
&gt; @@ -4049,7 +4049,7 @@<br>
&gt; =C2=A0With no arguments, print all devices known to GRUB.<br>
&gt;<br>
&gt; =C2=A0If the argument is a device name enclosed in parentheses (@pxref=
{Device<br>
&gt; -syntax}), then list all files at the root directory of that device.<b=
r>
&gt; +syntax}), then print the name of the filesystem of that device.<br>
&gt;<br>
&gt; =C2=A0If the argument is a directory given as an absolute file name (@=
pxref{File<br>
&gt; =C2=A0name syntax}), then list the contents of that directory.<br>
&gt;<br>
&gt;<br>
&gt; 2013-06-02 =C2=A0Francesco Lavra =C2=A0&lt;<a href=3D"mailto:francesco=
lavra.fl@gmail.com">francescolavra.fl@gmail.com</a>&gt;<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 * grub-core/kern/corecmd.c (grub_core_cmd_ls): Fi=
x listing of root<br>
&gt; =C2=A0 =C2=A0 =C2=A0 directory contents.<br>
&gt;<br>
&gt; =3D=3D=3D modified file &#39;grub-core/kern/corecmd.c&#39;<br>
&gt; --- grub-core/kern/corecmd.c =C2=A02013-06-02 14:23:14 +0000<br>
&gt; +++ grub-core/kern/corecmd.c =C2=A02013-06-02 14:28:24 +0000<br>
&gt; @@ -147,13 +147,11 @@<br>
&gt;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0if (! *path)<br>
&gt; =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; - =C2=A0 =C2=A0 =C2=A0 if (grub_errno =3D=3D GRUB_ERR_UNKNOWN_FS)<br>
&gt; - =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_errno =3D GRUB_ERR_NONE;<br>
&gt; -<br>
&gt; - =C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;(%s): Filesystem is %s.\n&qu=
ot;,<br>
&gt; - =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0device_name, fs ? fs-&gt;name : &quot;unknown&quot;);<br>
&gt; + =C2=A0 =C2=A0 =C2=A0 /* The argument is a device name: list all file=
s at the root directory<br>
&gt; + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0of the device. */<br>
&gt; + =C2=A0 =C2=A0 =C2=A0 path =3D (char *) &quot;/&quot;;<br>
&gt; =C2=A0 =C2=A0 =C2=A0 }<br>
&gt; - =C2=A0 =C2=A0 =C2=A0else if (fs)<br>
&gt; + =C2=A0 =C2=A0 =C2=A0if (fs)<br>
&gt; =C2=A0 =C2=A0 =C2=A0 {<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 (fs-&gt;dir) (dev, path, grub_mini_print_f=
iles, NULL);<br>
&gt; =C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_xputs (&quot;\n&quot;);<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--e89a8f50350e9f5f4f04ec36de62--

