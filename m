Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ad333-0004JZ-PU
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 16:50:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38088)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad330-0004Ht-1j
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:50:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad32x-0002pD-W1
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:50:37 -0500
Received: from mail-wm0-x231.google.com ([2a00:1450:400c:c09::231]:38484)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad32x-0002p9-M2
	for grub-devel@gnu.org; Mon, 07 Mar 2016 16:50:35 -0500
Received: by mail-wm0-x231.google.com with SMTP id l68so3516009wml.1
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 13:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=pOCpdOYLa00Ya7lQcZT0JzOyBPwArUCSfjyrLamka0E=;
	b=ycfiXgOHyk1jrYFZIEhDTH3RPRrbpNPyoxWwtZ6l736Tr8D0P8f07wJcRO2mqIRk7V
	hASnLYngFmbG4an28sn6CqzebBtKzpuuwjC843iNfAV5LL77ODkCJAyr2MznHbGqLhoY
	qIIc0lbkFJIkPIEY3rxd3XWaB24dLxJ5fem5EIIYtz0b6upN8zf44+l4TkJ9PBamBjxQ
	OgVGHFLHErbzr/F953YK89EUcqj9wJ/GoqsZtYdUNtpYv26ohYRzOcserzwTHITnStnx
	zfqkXs40pbCPG4wExKyR85BEctQtex6oQv7SUErmTbl4zqm3KMR47bQV9S1919z5PYFV
	ffRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=pOCpdOYLa00Ya7lQcZT0JzOyBPwArUCSfjyrLamka0E=;
	b=cYJH9KG7M4cz/r9e5X9J0VmeNS4TytDQWEmL56DsjZQvVnngwW6pFpR18H4pnubbV8
	tZbS+6cxmUOjY2CgB23qXxgBhPJ9Hs9D/nfmpGQQ5XFZh4/ymAfIAkhYByZ5xgjBUB1a
	/kKc4sra8MjG4UYFVeUlLbXj1a6UDwuyEoc9IWKK2EBaxK+LSG9skhUC4plXkvh27Vpc
	q7xijqFdzynijHc+JQOEj2U/urIORKIm6Vlh2zEwB/Vnu4cqrWZoC5Z7r1+1qo4uXp6W
	foi2H1T2CZSD8nwKyfkB8pQOfLtp+K40TUnodXbYmsegqSO2kj0xIYqfWi3V141JDc9C
	UBhg==
X-Gm-Message-State: AD7BkJKLxaqtf1AKyggtPkbtzS8r9qdBKTpXXFprHqx1W0V619EEj7srurYT3IX5GNqKP4NY/GpFsLt1gziOOQ==
X-Received: by 10.194.121.136 with SMTP id lk8mr28008336wjb.92.1457387434973; 
	Mon, 07 Mar 2016 13:50:34 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<56DDE5B0.6080002@gmail.com>
	<CAEaD8JPuZq1Qqh43ZxOQa-gsY3fQkd_vpU4N_cDCU4BEBLPbHg@mail.gmail.com>
	<20160307211431.GE13163@redhat.com>
In-Reply-To: <20160307211431.GE13163@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Mar 2016 21:50:25 +0000
Message-ID: <CAEaD8JMA-1o0k68AVCQU9baAoi9ChytKv7eoJyvJh0ak92mA1g@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Peter Jones <pjones@redhat.com>
Content-Type: multipart/alternative; boundary=089e01227f425ca1c9052d7c74ec
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::231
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
X-List-Received-Date: Mon, 07 Mar 2016 21:50:39 -0000

--089e01227f425ca1c9052d7c74ec
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le lun. 7 mars 2016 22:14, Peter Jones <pjones@redhat.com> a =C3=A9crit :

> On Mon, Mar 07, 2016 at 08:40:58PM +0000, Vladimir 'phcoder' Serbinenko
> wrote:
> > Le lun. 7 mars 2016 21:33, Andrei Borzenkov <arvidjaar@gmail.com> a
> =C3=A9crit :
> >
> > > 07.03.2016 22:57, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=
=B5=D1=82:
> > > >>
> > > >>>>> I would also appreciate if distros would tell which patches the=
y
> > > would
> > > >>>>> carry if 2.02 was released as it is now. If some patches are in
> more
> > > >> than 1
> > > >>>>> distro we probably need to look into including them.
> > > >>>>
> > > >>>> Well, I have a bunch of patches that need to be clean up (or eve=
n
> > > >>>> re-examined), and I've also got the secure-boot branch here:
> > > >>>>
> > > >>>> https://github.com/vathpela/grub2-fedora/tree/sb
> > > >>>>
> > > >>>> Which is all the patches distros should be carrying to work with
> > > Secure
> > > >>>> Boot correctly.  This branch is also recently rebased against
> master,
> > > >>>> though I'm not sure what the current thinking is regarding their
> path
> > > >>>> upstream.
> > > >>>>
> > > >>>
> > > >>> Personally I'd rather include support for it. I'm tired of linux
> vs.
> > > >>> linuxefi nightmare, and patches have been in the wild long enough=
.
> > > >>
> > > >> So what's the path forward, then?  Just make all efi use linuxefi,
> like
> > > >> linux vs linux16?  That's pretty close to what I've got already,
> except
> > > >> on arm where it's just "linux" in EFI mode as well.  But we could
> make
> > > >> those aliases for the same thing on that platform easily enough.
> Or do
> > > >> you have something else in mind?
> > > >
> > > > RedHat/Fedora config is too platform-dependent and platform is
> detected
> > > at
> > > > mkconfig time rather than at runtime. This is a problem as runtime
> and
> > > > mkconfig can be different. Case that I see often is coreboot failin=
g
> due
> > > to
> > > > use of Linux16 (which is a valid protocol for coreboot and is used
> for
> > > > memtest but Linux crashes with it) but other cases exist, like
> enabling
> > > or
> > > > disabling of SCM or moving disk to another computer. Can we fix thi=
s
> by
> > > > introducing some helper to detect it on runtime? It can either be a
> > > > function or a real command
> > > >
> > >
> > > Yes, of course, that was what I actually mean - get rid of special
> > > linuxefi and just fold processing into standard linux command. We can
> > > simply always call shim protocol if available on EFI; it should retur=
n
> > > success if secure boot is disabled so should be transparent.
> > >
> > Can you point to some patch to estimate code size of this change? What =
if
> > shim is not available? How big part of it is related to secure boot? Ju=
st
> > changing Linux boot protocol doesn't need FSF involvement. Accepting
> secure
> > boot might. I'd rather make verification framework and make secure boot
> > just one client, so module for it can be easily carried by whoever
> chooses
> > to implement it. But this is probably 2.03 material
>
> John Sullivan has, in the past, expressed that grub calling out to shim
> for secure boot validation is a reasonable method; I'm not sure why we'd
> need more involvement, but if you feel we must, okay.  I'd rather see
> support for the only strong validation system we have in the real world,
> than arbitrary frameworks.  But I agree, we're probably talking about
> something after 2.02.
>
Framework is just an elaborate word for separating verification code from
support around it like retention of the file in memory or determining files
to check. I know of several users for this and would like to avoid code
duplication

>
> --
>   Peter
>

--089e01227f425ca1c9052d7c74ec
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le lun. 7 mars 2016 22:=
14, Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com">pjones@redhat.com<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon,=
 Mar 07, 2016 at 08:40:58PM +0000, Vladimir &#39;phcoder&#39; Serbinenko wr=
ote:<br>
&gt; Le lun. 7 mars 2016 21:33, Andrei Borzenkov &lt;<a href=3D"mailto:arvi=
djaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=
 :<br>
&gt;<br>
&gt; &gt; 07.03.2016 22:57, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=
=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt;&gt;&gt;&gt; I would also appreciate if distros would tel=
l which patches they<br>
&gt; &gt; would<br>
&gt; &gt; &gt;&gt;&gt;&gt;&gt; carry if 2.02 was released as it is now. If =
some patches are in more<br>
&gt; &gt; &gt;&gt; than 1<br>
&gt; &gt; &gt;&gt;&gt;&gt;&gt; distro we probably need to look into includi=
ng them.<br>
&gt; &gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt; &gt;&gt;&gt;&gt; Well, I have a bunch of patches that need to be =
clean up (or even<br>
&gt; &gt; &gt;&gt;&gt;&gt; re-examined), and I&#39;ve also got the secure-b=
oot branch here:<br>
&gt; &gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt; &gt;&gt;&gt;&gt; <a href=3D"https://github.com/vathpela/grub2-fed=
ora/tree/sb" rel=3D"noreferrer" target=3D"_blank">https://github.com/vathpe=
la/grub2-fedora/tree/sb</a><br>
&gt; &gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt; &gt;&gt;&gt;&gt; Which is all the patches distros should be carry=
ing to work with<br>
&gt; &gt; Secure<br>
&gt; &gt; &gt;&gt;&gt;&gt; Boot correctly.=C2=A0 This branch is also recent=
ly rebased against master,<br>
&gt; &gt; &gt;&gt;&gt;&gt; though I&#39;m not sure what the current thinkin=
g is regarding their path<br>
&gt; &gt; &gt;&gt;&gt;&gt; upstream.<br>
&gt; &gt; &gt;&gt;&gt;&gt;<br>
&gt; &gt; &gt;&gt;&gt;<br>
&gt; &gt; &gt;&gt;&gt; Personally I&#39;d rather include support for it. I&=
#39;m tired of linux vs.<br>
&gt; &gt; &gt;&gt;&gt; linuxefi nightmare, and patches have been in the wil=
d long enough.<br>
&gt; &gt; &gt;&gt;<br>
&gt; &gt; &gt;&gt; So what&#39;s the path forward, then?=C2=A0 Just make al=
l efi use linuxefi, like<br>
&gt; &gt; &gt;&gt; linux vs linux16?=C2=A0 That&#39;s pretty close to what =
I&#39;ve got already, except<br>
&gt; &gt; &gt;&gt; on arm where it&#39;s just &quot;linux&quot; in EFI mode=
 as well.=C2=A0 But we could make<br>
&gt; &gt; &gt;&gt; those aliases for the same thing on that platform easily=
 enough.=C2=A0 Or do<br>
&gt; &gt; &gt;&gt; you have something else in mind?<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; RedHat/Fedora config is too platform-dependent and platform =
is detected<br>
&gt; &gt; at<br>
&gt; &gt; &gt; mkconfig time rather than at runtime. This is a problem as r=
untime and<br>
&gt; &gt; &gt; mkconfig can be different. Case that I see often is coreboot=
 failing due<br>
&gt; &gt; to<br>
&gt; &gt; &gt; use of Linux16 (which is a valid protocol for coreboot and i=
s used for<br>
&gt; &gt; &gt; memtest but Linux crashes with it) but other cases exist, li=
ke enabling<br>
&gt; &gt; or<br>
&gt; &gt; &gt; disabling of SCM or moving disk to another computer. Can we =
fix this by<br>
&gt; &gt; &gt; introducing some helper to detect it on runtime? It can eith=
er be a<br>
&gt; &gt; &gt; function or a real command<br>
&gt; &gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; Yes, of course, that was what I actually mean - get rid of specia=
l<br>
&gt; &gt; linuxefi and just fold processing into standard linux command. We=
 can<br>
&gt; &gt; simply always call shim protocol if available on EFI; it should r=
eturn<br>
&gt; &gt; success if secure boot is disabled so should be transparent.<br>
&gt; &gt;<br>
&gt; Can you point to some patch to estimate code size of this change? What=
 if<br>
&gt; shim is not available? How big part of it is related to secure boot? J=
ust<br>
&gt; changing Linux boot protocol doesn&#39;t need FSF involvement. Accepti=
ng secure<br>
&gt; boot might. I&#39;d rather make verification framework and make secure=
 boot<br>
&gt; just one client, so module for it can be easily carried by whoever cho=
oses<br>
&gt; to implement it. But this is probably 2.03 material<br>
<br>
John Sullivan has, in the past, expressed that grub calling out to shim<br>
for secure boot validation is a reasonable method; I&#39;m not sure why we&=
#39;d<br>
need more involvement, but if you feel we must, okay.=C2=A0 I&#39;d rather =
see<br>
support for the only strong validation system we have in the real world,<br=
>
than arbitrary frameworks.=C2=A0 But I agree, we&#39;re probably talking ab=
out<br>
something after 2.02.<br></blockquote></div><div>Framework is just an elabo=
rate word for separating verification code from support around it like rete=
ntion of the file in memory or determining files to check. I know of severa=
l users for this and would like to avoid code duplication</div><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
--<br>
=C2=A0 Peter<br>
</blockquote></div>

--089e01227f425ca1c9052d7c74ec--

