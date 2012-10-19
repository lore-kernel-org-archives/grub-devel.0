Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TPHXX-00034r-NB
	for mharc-grub-devel@gnu.org; Fri, 19 Oct 2012 14:43:23 -0400
Received: from eggs.gnu.org ([208.118.235.92]:47709)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPHXU-00031w-I9
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:43:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPHXT-0005O5-6o
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:43:20 -0400
Received: from mail-lb0-f169.google.com ([209.85.217.169]:36413)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adam.hunston@gmail.com>) id 1TPHXS-0005Ne-VT
	for grub-devel@gnu.org; Fri, 19 Oct 2012 14:43:19 -0400
Received: by mail-lb0-f169.google.com with SMTP id k6so618448lbo.0
	for <grub-devel@gnu.org>; Fri, 19 Oct 2012 11:43:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=VQNIUfeoD/bf8eGOGUVpMr8chm/kI7OndTqlp9LILRw=;
	b=I+It2lOKmWteo1FQ1fs4xmhNXXz/YAAEW5a7jBd07pB2Ig2FkAjCxBaazATLg6njSs
	hzHzvAyb6I2iOzY3+qC4VjoL5W55/kro5aIGrq1IUhOU0E1MeS7IMf0b69i25CClUPWG
	IARjQTcm+AxlMQzCJOY7/O6Rt7afAhvGA8V3IAEYve+Iy4QgBiaKL5xfuDMVRwd1Ofo7
	KLu+nTUoHleD/js2aMu0gTMPmexz2fGdbYUixWI1n2K2D7V1aVgnMuuSgZw4RDEW9TcM
	sqVIoVxJRIbrkEKg1Jc7OvnD1gNOAMFP+B6AKWM903MX7xsaSUQ/KUQOS9H1ksQTmzWp
	QFzA==
MIME-Version: 1.0
Received: by 10.112.17.40 with SMTP id l8mr924303lbd.58.1350672197824; Fri, 19
	Oct 2012 11:43:17 -0700 (PDT)
Received: by 10.114.37.170 with HTTP; Fri, 19 Oct 2012 11:43:17 -0700 (PDT)
In-Reply-To: <20121019184034.GG18610@csclub.uwaterloo.ca>
References: <CAH+uV=y8NFiJKgb15JQw3OWQPWGYOavzpRGA3kTb9ftonCWutA@mail.gmail.com>
	<20121019184034.GG18610@csclub.uwaterloo.ca>
Date: Fri, 19 Oct 2012 19:43:17 +0100
Message-ID: <CAH+uV=y7ivQfBxnhPhLXy_7_oZoAd7=Tk-_bZim7FVp-zK24_w@mail.gmail.com>
Subject: Re: GRUB for ARM based devices
From: Adam Hunston <adam.hunston@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d0401fb658f318f04cc6de06e
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.217.169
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
X-List-Received-Date: Fri, 19 Oct 2012 18:43:21 -0000

--f46d0401fb658f318f04cc6de06e
Content-Type: text/plain; charset=ISO-8859-1

Actually I had not thought of that, and I believe the firmware is expected
to be loaded by something like uboot...

On Fri, Oct 19, 2012 at 7:40 PM, Lennart Sorensen <
lsorense@csclub.uwaterloo.ca> wrote:

> On Fri, Oct 19, 2012 at 07:33:26PM +0100, Adam Hunston wrote:
> > Hello fellow developers,
> >
> > Am looking to compile a version of grub to work on ARM based devices,
> e.g.
> > the tablet world, is anybody interested in joining me on this, or have
> any
> > ideas for starting..? I am thinking probably looking at the legacy
> > bootloaders is probably a good start...
> >
> > Kind regards, Adam
>
> Does the arm device you have in mind have firmware seperate from the
> boot loader?  For most devices (The Loongson MIPS devices being one
> of the few exceptions) grub expects the firmware to provide hardware
> initialization and device enumeration.
>
> uboot and redboot on the other hand tend to handle all the hardware
> initialization and device detection and are both the firmware and the
> boot loader in one.
>
> grub on some of those Loongson devices is also the firmware though.
> grub is mainly a boot loader only though.
>
> --
> Len Sorensen
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d0401fb658f318f04cc6de06e
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Actually I had not thought of that, and I believe the firmware is expected =
to be loaded by something like uboot...<br><br><div class=3D"gmail_quote">O=
n Fri, Oct 19, 2012 at 7:40 PM, Lennart Sorensen <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:lsorense@csclub.uwaterloo.ca" target=3D"_blank">lsorense@cscl=
ub.uwaterloo.ca</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">On Fri, Oct 19, 2012 at 07:33:26PM +0100, Ad=
am Hunston wrote:<br>
&gt; Hello fellow developers,<br>
&gt;<br>
&gt; Am looking to compile a version of grub to work on ARM based devices, =
e.g.<br>
&gt; the tablet world, is anybody interested in joining me on this, or have=
 any<br>
&gt; ideas for starting..? I am thinking probably looking at the legacy<br>
&gt; bootloaders is probably a good start...<br>
&gt;<br>
&gt; Kind regards, Adam<br>
<br>
Does the arm device you have in mind have firmware seperate from the<br>
boot loader? =A0For most devices (The Loongson MIPS devices being one<br>
of the few exceptions) grub expects the firmware to provide hardware<br>
initialization and device enumeration.<br>
<br>
uboot and redboot on the other hand tend to handle all the hardware<br>
initialization and device detection and are both the firmware and the<br>
boot loader in one.<br>
<br>
grub on some of those Loongson devices is also the firmware though.<br>
grub is mainly a boot loader only though.<br>
<span class=3D"HOEnZb"><font color=3D"#888888"><br>
--<br>
Len Sorensen<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</font></span></blockquote></div><br>

--f46d0401fb658f318f04cc6de06e--

