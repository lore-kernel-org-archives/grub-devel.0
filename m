Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PLTrz-0003yc-8V
	for mharc-grub-devel@gnu.org; Wed, 24 Nov 2010 23:55:43 -0500
Received: from [140.186.70.92] (port=44267 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PLTrw-0003yP-So
	for grub-devel@gnu.org; Wed, 24 Nov 2010 23:55:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PLTrv-0004kW-Gv
	for grub-devel@gnu.org; Wed, 24 Nov 2010 23:55:40 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:56091)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PLTrv-0004kI-CZ
	for grub-devel@gnu.org; Wed, 24 Nov 2010 23:55:39 -0500
Received: by wyb42 with SMTP id 42so2987833wyb.0
	for <grub-devel@gnu.org>; Wed, 24 Nov 2010 20:55:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=pu5UXOSFEIs57OVM8zIzonKTzIf38QLCxqcBgkppUc8=;
	b=RlVGbEC70eSHswesG1DrTqM8drRUQS/EdLwgKxQCs5dAMRwaznh5PGPps3KzqUm6IZ
	hUTDSwZBJFZk5ebFuj42D/mVQGrcYbivkQvsFZRZxzRTUcY6NAcEB63NHgST17mvuko8
	OkcpzDv3I9wDlO9lBqmUV4t2O6WHX+vLiFIkc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=etM3ptEwl2o9zowHhzBUOSPezswWH3eQGfhYw+ThOTEoRtVQ0eiGip9AvCurCV6z07
	xUmfwXPQHilzqqw9WooLOfqkQOVdKzaA6qB+f6IcGPTOG2AmY77PMr+zdjwv1ZzVYE2b
	VG5+aAgjG6JVoviiqEyS/G7FAxwQvUXu/GC74=
Received: by 10.216.179.81 with SMTP id g59mr3456087wem.35.1290660938226; Wed,
	24 Nov 2010 20:55:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.216.178.78 with HTTP; Wed, 24 Nov 2010 20:55:17 -0800 (PST)
In-Reply-To: <20101124101413.GH21862@riva.ucam.org>
References: <AANLkTi=dO6dkWZKPKiMw5vkWm1CHB5rEa8LdLncX43Kt@mail.gmail.com>
	<20101124101413.GH21862@riva.ucam.org>
From: Gnanasekar Loganathan <l.gnanasekar@gmail.com>
Date: Thu, 25 Nov 2010 10:25:17 +0530
Message-ID: <AANLkTi=7vK=fY1DCs6up_Eg8KxTK4O-HVxZ1ffvDKXU6@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016364162a9bf9b2a0495d96ab5
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grubenv file format
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 25 Nov 2010 04:55:41 -0000

--0016364162a9bf9b2a0495d96ab5
Content-Type: text/plain; charset=UTF-8

Thanks again Colin!

-Gnana


On Wed, Nov 24, 2010 at 3:44 PM, Colin Watson <cjwatson@ubuntu.com> wrote:

> On Wed, Nov 24, 2010 at 10:44:31AM +0530, Gnanasekar Loganathan wrote:
> >    What is the grubenv format?
>
> Currently, it is a 1024-byte file beginning with "# GRUB Environment
> Block\n".  Entries are written as "NAME=VALUE\n".  The file is
> fixed-size, and free space up to the end of the file is filled with '#'
> characters.
>
> However, the format is not documented, and so if you write any code
> outside GRUB to edit these files it is subject to breaking with future
> versions of GRUB.  Use the grub-editenv utility instead.
>
> >    I'm try to saving an environment variable in file, i'm getting
> "invalid
> >    environment variable" or "environment block too small".
> >
> >    grubenv file contains:
> >
> >    # GRUB Environment block
> >    ############################# --> continues.....
>
> If that's exactly as written, then the signature is incorrect ("block"
> instead of "Block").
>
> --
> Colin Watson                                       [cjwatson@ubuntu.com]
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0016364162a9bf9b2a0495d96ab5
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks again Colin!<br><br clear=3D"all">
-Gnana<br><br><br><div class=3D"gmail_quote">On Wed, Nov 24, 2010 at 3:44 P=
M, Colin Watson <span dir=3D"ltr">&lt;<a href=3D"mailto:cjwatson@ubuntu.com=
">cjwatson@ubuntu.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_q=
uote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1e=
x;">

<div class=3D"im">On Wed, Nov 24, 2010 at 10:44:31AM +0530, Gnanasekar Loga=
nathan wrote:<br>
&gt; =C2=A0 =C2=A0What is the grubenv format?<br>
<br>
</div>Currently, it is a 1024-byte file beginning with &quot;# GRUB Environ=
ment<br>
Block\n&quot;. =C2=A0Entries are written as &quot;NAME=3DVALUE\n&quot;. =C2=
=A0The file is<br>
fixed-size, and free space up to the end of the file is filled with &#39;#&=
#39;<br>
characters.<br>
<br>
However, the format is not documented, and so if you write any code<br>
outside GRUB to edit these files it is subject to breaking with future<br>
versions of GRUB. =C2=A0Use the grub-editenv utility instead.<br>
<div class=3D"im"><br>
&gt; =C2=A0 =C2=A0I&#39;m try to saving an environment variable in file, i&=
#39;m getting &quot;invalid<br>
&gt; =C2=A0 =C2=A0environment variable&quot; or &quot;environment block too=
 small&quot;.<br>
&gt;<br>
&gt; =C2=A0 =C2=A0grubenv file contains:<br>
&gt;<br>
&gt; =C2=A0 =C2=A0# GRUB Environment block<br>
&gt; =C2=A0 =C2=A0############################# --&gt; continues.....<br>
<br>
</div>If that&#39;s exactly as written, then the signature is incorrect (&q=
uot;block&quot;<br>
instead of &quot;Block&quot;).<br>
<font color=3D"#888888"><br>
--<br>
Colin Watson =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 [<a =
href=3D"mailto:cjwatson@ubuntu.com">cjwatson@ubuntu.com</a>]<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></blockquote></div><br></div>

--0016364162a9bf9b2a0495d96ab5--

