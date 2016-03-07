Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ad2OW-0001ZZ-Ew
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49203)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad2OT-0001ZD-MZ
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad2OS-0006os-7v
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:45 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:33020)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad2OR-0006ob-UJ
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:08:44 -0500
Received: by mail-wm0-x22c.google.com with SMTP id l68so125146391wml.0
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 13:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=27p3nabL/VnZMsrhiyuJLXSn4khrccy6eoo+hSnDzL4=;
	b=hk+yo21tFCU6LIVZhhgvQ36+gXU1jHH5zIGdgroV2AwXazcXv7+VsViNF3gu+USh3e
	Mtd8hqpiKIbM9fLas3H5hypNLVUimJSsGTmM4CM4v6Sstrl2NkV67l9esA3ttQEnGrgd
	E8XRThCLBYNdmdpPreHKr0nQHJLHMTKcS2NZvFMNqkIzLeJZJUEf8nNAhrfBAeDrzTn4
	kRer83Um9XaZiXCvUCJv7av7ivKgXUYepz4qe5STRdzHqGP60QaKq2TEmlnnMVzy7ThN
	jTorJibjiTaNnOU5LoNoIYzRUsQSEkBNbL3s1v/kqYMv476HppDHDqx/nsDbyfuobrfi
	nfVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=27p3nabL/VnZMsrhiyuJLXSn4khrccy6eoo+hSnDzL4=;
	b=hY39FaMBpH3Gy+qXqBj/GNEAU/hd1oPrDpUwcKi+IVxrIGAdIzubHMMxV/ESPVkxmC
	dD18T54pO1JLzYa7RBMwt+bLAO86O2+HtoNj5+BoXR5M8RgqRGJEMeXF6t8Lc2Jgl3Jr
	S0pdUQgizVVITjla293j9Vkuj0iNFmguRbhBoue0d9wQvrFq3a3UfsN60asWitC4tqGd
	WrFvbFCS8dBQ18hrDL192hnXuvhQUASD4ljBYllMV/fRU7WjUUPsVtAf9a1MEjlApi2G
	sMEaJsOYcAqKAkV+rjc67sm5I1doFMiRp0jSwg40G+b2pQnyzGr4d6rkR7FCWOnzkKVZ
	TVVA==
X-Gm-Message-State: AD7BkJJkAkkV6xKO667UM2DVLkByp+TZBXExS6M7crdo1mvIPwGASzXCNdLgeep7q1EeQ3KesaVUriq2w8B9Mg==
X-Received: by 10.194.249.42 with SMTP id yr10mr25297848wjc.12.1457384923310; 
	Mon, 07 Mar 2016 13:08:43 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<20160307210331.GC13163@redhat.com>
In-Reply-To: <20160307210331.GC13163@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Mar 2016 21:08:33 +0000
Message-ID: <CAEaD8JM38EG67xP66Pi2oWtzVHxrxOdoPU5zZDVN6RAiBmZJWg@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Peter Jones <pjones@redhat.com>
Content-Type: multipart/alternative; boundary=001a11c28706a7b75b052d7bdec1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
Cc: Andrei Borzenkov <arvidjaar@gmail.com>,
	The development of GRUB 2 <grub-devel@gnu.org>,
	Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Mon, 07 Mar 2016 21:08:47 -0000

--001a11c28706a7b75b052d7bdec1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le lun. 7 mars 2016 22:03, Peter Jones <pjones@redhat.com> a =C3=A9crit :

> On Mon, Mar 07, 2016 at 07:57:21PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > > > > Well, I have a bunch of patches that need to be clean up (or even
> > > > > re-examined), and I've also got the secure-boot branch here:
> > > > >
> > > > > https://github.com/vathpela/grub2-fedora/tree/sb
> > > > >
> > > > > Which is all the patches distros should be carrying to work with
> Secure
> > > > > Boot correctly.  This branch is also recently rebased against
> master,
> > > > > though I'm not sure what the current thinking is regarding their
> path
> > > > > upstream.
> > > > >
> > > >
> > > > Personally I'd rather include support for it. I'm tired of linux vs=
.
> > > > linuxefi nightmare, and patches have been in the wild long enough.
> > >
> > > So what's the path forward, then?  Just make all efi use linuxefi, li=
ke
> > > linux vs linux16?  That's pretty close to what I've got already, exce=
pt
> > > on arm where it's just "linux" in EFI mode as well.  But we could mak=
e
> > > those aliases for the same thing on that platform easily enough.  Or =
do
> > > you have something else in mind?
> >
> > RedHat/Fedora config is too platform-dependent and platform is detected
> at
> > mkconfig time rather than at runtime. This is a problem as runtime and
> > mkconfig can be different. Case that I see often is coreboot failing du=
e
> to
> > use of Linux16 (which is a valid protocol for coreboot and is used for
> > memtest but Linux crashes with it) but other cases exist, like enabling
> or
> > disabling of SCM or moving disk to another computer. Can we fix this by
> > introducing some helper to detect it on runtime? It can either be a
> > function or a real command
>
> Yeah, we can do something in the config file based on a platform
> variable, and then setting the actual commands that way.
>
> I'm curious as to why you think "linux16" doesn't work for Linux,
> though.  We use it 100% of the time in Fedora and RHEL, and upstream x86
> kernel maintainers have expressed a preference for it.  Using "linux"
> instead seems to break much more, for example EDD often does not ever
> get exposed to the kernel when it's used.
>
I'm not against using it for i386-pc but it's broken on every other
platform, including i386-coreboot. Ideally we should be able to pass this
info on i386-pc as well when using 32-bit protocol but unfortunately there
are no fields for this

>
> --
>   Peter
>

--001a11c28706a7b75b052d7bdec1
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le lun. 7 mars 2016 22:=
03, Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com">pjones@redhat.com<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon,=
 Mar 07, 2016 at 07:57:21PM +0000, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; &gt; &gt; &gt; Well, I have a bunch of patches that need to be clean u=
p (or even<br>
&gt; &gt; &gt; &gt; re-examined), and I&#39;ve also got the secure-boot bra=
nch here:<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; <a href=3D"https://github.com/vathpela/grub2-fedora/tre=
e/sb" rel=3D"noreferrer" target=3D"_blank">https://github.com/vathpela/grub=
2-fedora/tree/sb</a><br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt; &gt; Which is all the patches distros should be carrying to =
work with Secure<br>
&gt; &gt; &gt; &gt; Boot correctly.=C2=A0 This branch is also recently reba=
sed against master,<br>
&gt; &gt; &gt; &gt; though I&#39;m not sure what the current thinking is re=
garding their path<br>
&gt; &gt; &gt; &gt; upstream.<br>
&gt; &gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; Personally I&#39;d rather include support for it. I&#39;m ti=
red of linux vs.<br>
&gt; &gt; &gt; linuxefi nightmare, and patches have been in the wild long e=
nough.<br>
&gt; &gt;<br>
&gt; &gt; So what&#39;s the path forward, then?=C2=A0 Just make all efi use=
 linuxefi, like<br>
&gt; &gt; linux vs linux16?=C2=A0 That&#39;s pretty close to what I&#39;ve =
got already, except<br>
&gt; &gt; on arm where it&#39;s just &quot;linux&quot; in EFI mode as well.=
=C2=A0 But we could make<br>
&gt; &gt; those aliases for the same thing on that platform easily enough.=
=C2=A0 Or do<br>
&gt; &gt; you have something else in mind?<br>
&gt;<br>
&gt; RedHat/Fedora config is too platform-dependent and platform is detecte=
d at<br>
&gt; mkconfig time rather than at runtime. This is a problem as runtime and=
<br>
&gt; mkconfig can be different. Case that I see often is coreboot failing d=
ue to<br>
&gt; use of Linux16 (which is a valid protocol for coreboot and is used for=
<br>
&gt; memtest but Linux crashes with it) but other cases exist, like enablin=
g or<br>
&gt; disabling of SCM or moving disk to another computer. Can we fix this b=
y<br>
&gt; introducing some helper to detect it on runtime? It can either be a<br=
>
&gt; function or a real command<br>
<br>
Yeah, we can do something in the config file based on a platform<br>
variable, and then setting the actual commands that way.<br>
<br>
I&#39;m curious as to why you think &quot;linux16&quot; doesn&#39;t work fo=
r Linux,<br>
though.=C2=A0 We use it 100% of the time in Fedora and RHEL, and upstream x=
86<br>
kernel maintainers have expressed a preference for it.=C2=A0 Using &quot;li=
nux&quot;<br>
instead seems to break much more, for example EDD often does not ever<br>
get exposed to the kernel when it&#39;s used.<br></blockquote></div><div>I&=
#39;m not against using it for i386-pc but it&#39;s broken on every other p=
latform, including i386-coreboot. Ideally we should be able to pass this in=
fo on i386-pc as well when using 32-bit protocol but unfortunately there ar=
e no fields for this</div><div class=3D"gmail_quote"><blockquote class=3D"g=
mail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-l=
eft:1ex">
<br>
--<br>
=C2=A0 Peter<br>
</blockquote></div>

--001a11c28706a7b75b052d7bdec1--

