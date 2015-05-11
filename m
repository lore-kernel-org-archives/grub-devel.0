Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrnFG-0007SG-Vz
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 08:55:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58934)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnFC-0007IT-3k
	for grub-devel@gnu.org; Mon, 11 May 2015 08:55:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnF9-0005ON-Dt
	for grub-devel@gnu.org; Mon, 11 May 2015 08:55:38 -0400
Received: from mail-wg0-x235.google.com ([2a00:1450:400c:c00::235]:36309)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrnF9-0005OF-3b
	for grub-devel@gnu.org; Mon, 11 May 2015 08:55:35 -0400
Received: by wgiu9 with SMTP id u9so127259573wgi.3
	for <grub-devel@gnu.org>; Mon, 11 May 2015 05:55:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=1XMz64cg8o6E0Oly+EV6GZ19PpVIkf8sSA7Eb0ORV7g=;
	b=uZkwR356D+QSqxZGv4eHzyOi1sB7bOOoHII3xlSzPY+JkLa94DZRdp8Q6afkkf2VXp
	5aYh53UlYSQjvfwwZfcROWl4fKQ3VndxTqLAeq9bZmG8ictSb6d3QDa/Hp9XB6pcynHe
	iAwRnMzN+W5czUqppJnl9rJl4zl4mqMs+4ci1GyQij+mPwGEbT9h88fYaYHyhpZ/hO9i
	pKYQH/yu0j0YiQPm08W5a401/uL5GYp2xEyMiiH0fXii7M+CsKYuvjpQUH0J0WGbnNVP
	K2DINfjfmh8R7PQ4zUgLl5G0q9KTIoQRI4uHO7cn/DPZgGrErFKX/PmOcu9R55g2VrWo
	KUWg==
MIME-Version: 1.0
X-Received: by 10.180.81.104 with SMTP id z8mr20242323wix.5.1431348934314;
	Mon, 11 May 2015 05:55:34 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 05:55:34 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 05:55:34 -0700 (PDT)
In-Reply-To: <20150511150339.3f303f6a@opensuse.site>
References: <1431336508-17290-1-git-send-email-olaf@aepfle.de>
	<CAEaD8JP8iC__2k8Ed2n6oSb0mmwoamomuQEAKFsw+XCR9vw3aA@mail.gmail.com>
	<20150511094320.GB17438@aepfle.de>
	<CAA91j0V4EDT5VjaBVm3mcXYf5w4HOfmuGaAL8A-DijKDrxfNvQ@mail.gmail.com>
	<20150511104130.GA29233@aepfle.de>
	<CAEaD8JOW_MRFGP1iqD9zV9WhpraLk_wo0mXMrfOV+g=oJhgegQ@mail.gmail.com>
	<20150511110143.GA3595@aepfle.de>
	<CAEaD8JNe4eoeOYDRNE6p4t=JWrf6_f0EN117GJKtRnxdQg3yew@mail.gmail.com>
	<20150511115148.GA18883@aepfle.de>
	<20150511150339.3f303f6a@opensuse.site>
Date: Mon, 11 May 2015 14:55:34 +0200
Message-ID: <CAEaD8JMa+HvxgNkauHsCFe5-8shZOf+reXPd1C5sOcpeOJpszw@mail.gmail.com>
Subject: Re: [PATCH] Parse commandline in grub-xen
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d04426b64c791b00515cde45b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c00::235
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
X-List-Received-Date: Mon, 11 May 2015 12:55:40 -0000

--f46d04426b64c791b00515cde45b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On May 11, 2015 2:04 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> wrote:
>
> =D0=92 Mon, 11 May 2015 13:51:48 +0200
> Olaf Hering <olaf@aepfle.de> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> >
> > >
> > > On May 11, 2015 1:23 PM, "Olaf Hering" <olaf@aepfle.de> wrote:
> > > >
> > > > On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
> > > >
> > > > > Do you really own all those installs to be able to speak on
behalf of all
> > > of
> > > > > them?
> > > >
> > > > Since there is zero upstream support for anything regarding grub xe=
n
> > > > distros are forced to provide their own grub-xen binary for dom0.
This
> > > > includes at least some script to do something useful within the ver=
y
> > > > first grub-xen. So in this sense its up to whoever creates such dom=
0
> > > > binary to handle variables as needed, and document the implemented
> > > > features.
> > > >
> > > And your point is?
> >
> > That this patch gets in as is?
> >
> > How do you envison a way to select a boot device, or set debug=3Dall or
> > whatever a script may interpret?
>
> Either by allowing ${grub.arg.XXX} (not sure if current grammar accepts
> it) or by adding getarg command, something like
>
I prefer the former. But probably fwarg. Would be a better prefix. This way
one can do:
extra=3D"grub.root=3Dxvda1"
And then get it as fwarg.grub.root whereas root for Linux would be
fwarg.root and thus avoiding any conflict
> getarg --name debug --set debug
>
> You do not control what arguments grub gets - end use (admin) controls
> it. You cannot force end user to actually strictly comply with what you
> expect. As example, grub.cfg you recently submitted has
>
> if [ -n "hddev" ]
>
> without initializing it first. So administrator setting this variable
> will unintentionally change behavior of script.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--f46d04426b64c791b00515cde45b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On May 11, 2015 2:04 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"mailto=
:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; wrote:<br>
&gt;<br>
&gt; =D0=92 Mon, 11 May 2015 13:51:48 +0200<br>
&gt; Olaf Hering &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&g=
t; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt; &gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; On May 11, 2015 1:23 PM, &quot;Olaf Hering&quot; &lt;<a href=
=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; On Mon, May 11, Vladimir &#39;phcoder&#39; Serbinenko w=
rote:<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; &gt; Do you really own all those installs to be able to=
 speak on behalf of all<br>
&gt; &gt; &gt; of<br>
&gt; &gt; &gt; &gt; &gt; them?<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Since there is zero upstream support for anything regar=
ding grub xen<br>
&gt; &gt; &gt; &gt; distros are forced to provide their own grub-xen binary=
 for dom0. This<br>
&gt; &gt; &gt; &gt; includes at least some script to do something useful wi=
thin the very<br>
&gt; &gt; &gt; &gt; first grub-xen. So in this sense its up to whoever crea=
tes such dom0<br>
&gt; &gt; &gt; &gt; binary to handle variables as needed, and document the =
implemented<br>
&gt; &gt; &gt; &gt; features.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; And your point is?<br>
&gt; &gt;<br>
&gt; &gt; That this patch gets in as is?<br>
&gt; &gt;<br>
&gt; &gt; How do you envison a way to select a boot device, or set debug=3D=
all or<br>
&gt; &gt; whatever a script may interpret?<br>
&gt;<br>
&gt; Either by allowing ${grub.arg.XXX} (not sure if current grammar accept=
s<br>
&gt; it) or by adding getarg command, something like<br>
&gt;<br>
I prefer the former. But probably fwarg. Would be a better prefix. This way=
 one can do:<br>
extra=3D&quot;grub.root=3Dxvda1&quot;<br>
And then get it as fwarg.grub.root whereas root for Linux would be fwarg.ro=
ot and thus avoiding any conflict<br>
&gt; getarg --name debug --set debug<br>
&gt;<br>
&gt; You do not control what arguments grub gets - end use (admin) controls=
<br>
&gt; it. You cannot force end user to actually strictly comply with what yo=
u<br>
&gt; expect. As example, grub.cfg you recently submitted has<br>
&gt;<br>
&gt; if [ -n &quot;hddev&quot; ]<br>
&gt;<br>
&gt; without initializing it first. So administrator setting this variable<=
br>
&gt; will unintentionally change behavior of script.<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--f46d04426b64c791b00515cde45b--

