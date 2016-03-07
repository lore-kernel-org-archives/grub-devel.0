Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ad3K1-0003kc-N4
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 17:08:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42408)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad3Jy-0003jd-Pe
	for grub-devel@gnu.org; Mon, 07 Mar 2016 17:08:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad3Jx-0007G2-AE
	for grub-devel@gnu.org; Mon, 07 Mar 2016 17:08:10 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:35640)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad3Jw-0007Fx-WA
	for grub-devel@gnu.org; Mon, 07 Mar 2016 17:08:09 -0500
Received: by mail-wm0-x235.google.com with SMTP id l68so106312290wml.0
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 14:08:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=gPUvcXjHSgBFuJ2n+8H2e2yjfeLVcxhKmBByS6k1clg=;
	b=xbeYnZJ1aibUuWSqY36e6Js1h3hIzpslHghmj5l2gIz7Hobu53OMEKW/n5IWuDtIOT
	UoSYEWAv3F156mWWd+zN58EIxyoC79nIUglsq8YhBXrQtK7zkv7tEW4Hc9waGHsoCjhG
	NcaBps0MoIQ6ufI0OK0tbghprg3FqBZ5Qa5IMcnTy3gndKN+Mormwa8H8VkkIXq1v4jr
	CaYa1k/R8Kcp5EIR9q2lhy++ArmR390kfDw5k50/w57CxSLUBLqJf0TNF7uXV83gj/qy
	9mtOtiV2xBQ6dMW3BKc1Mke5LXaUR9ScjevcKC4vcfFbIY7QqSi4Qg0FKWAKqYdsBANg
	XaMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=gPUvcXjHSgBFuJ2n+8H2e2yjfeLVcxhKmBByS6k1clg=;
	b=ZGCdgnqjZdR0YZArcS8Oa3scvOEUFIemQ9vPN+tbrxZU5pSzp/eu8c1nRwPvQUbQBE
	p3z3anxa0ickhJLPpkkPIZYKuYVeoDp4BAoGwT6EDO59s2z6s5k0uOuEmExVfjsp53c5
	LJr3D4Pctcq+hc8AxjsOoaothg5j4X032OoVOCE/8+HQHfoSQ8Hx9KRGlhhHaeeJwEbU
	B6KQRu9Y9JhncijYqFWSS2iImusEiTbjrwLU5BKtTyNR02GwBMqadb9BqpJ2LF8oHcJ6
	J2zxq7iwBEHgOANIp9+bc1rDqrzIU4xe2H/sby0yAD/Wjlb3byGU368FJ1RMSSktjxHW
	Cwiw==
X-Gm-Message-State: AD7BkJILC3pLJ5yMY1NQOYIpLfQyuXm8ZV11R3PLAbTaPYynSzal7DEdcHyJbUXBWIdUnUAcqWAgFrVYm05xlA==
X-Received: by 10.28.95.86 with SMTP id t83mr14699452wmb.86.1457388488417;
	Mon, 07 Mar 2016 14:08:08 -0800 (PST)
MIME-Version: 1.0
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<56DDE5B0.6080002@gmail.com>
	<CAEaD8JPuZq1Qqh43ZxOQa-gsY3fQkd_vpU4N_cDCU4BEBLPbHg@mail.gmail.com>
	<56DDEB3D.4010505@gmail.com> <20160307211958.GF13163@redhat.com>
	<56DDF2AA.3010504@gmail.com> <20160307220132.GI13163@redhat.com>
In-Reply-To: <20160307220132.GI13163@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Mar 2016 22:07:58 +0000
Message-ID: <CAEaD8JPUyEoS7oPXzafWgrr4V-z8-6bL1gAZAOX=M6XMULFZCw@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
To: Peter Jones <pjones@redhat.com>, Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: multipart/alternative; boundary=001a1148dfbe26e8ac052d7cb3fe
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
Cc: Matt Fleming <matt@codeblueprint.co.uk>,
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
X-List-Received-Date: Mon, 07 Mar 2016 22:08:12 -0000

--001a1148dfbe26e8ac052d7cb3fe
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le lun. 7 mars 2016 23:01, Peter Jones <pjones@redhat.com> a =C3=A9crit :

> On Tue, Mar 08, 2016 at 12:29:14AM +0300, Andrei Borzenkov wrote:
> > 08.03.2016 00:20, Peter Jones =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > > On Mon, Mar 07, 2016 at 11:57:33PM +0300, Andrei Borzenkov wrote:
> > >>
> > >>> How big part of it is related to secure boot? Just
> > >>> changing Linux boot protocol doesn't need FSF involvement. Acceptin=
g
> secure
> > >>
> > >> Patches currently use EFI stub to launch kernel but I think this is
> done
> > >> simply to make code easier. We can continue to use the same load
> > >> protocol as before, just add image verification.
> > >
> > > No, they're doing it because that is the supported entry point for EF=
I
> > > in Linux.  We do not want EFI machines using other entry points.  It
> > > worked out terribly when we used to do this, and we don't want to sta=
rt
> > > again.  I've Cc'd Matt Fleming, the upstream kernel EFI maintainer,
> > > because I'm sure he's going to agree with me.
> >
> > So you mean that linux loader is currently broken on EFI?
>
> None of the 3 OSes we produce ever uses it.  I don't know about what
> other distros ship, but a lot of them are using the secure boot code by
> default in all cases, so they're also going through the EFI stub.
>
> My expectation is that on many systems it does work, but there are a lot
> of corner cases where things are not quite right.  In those cases you'll
> see problems like:
>
> - less total memory available than expected due to e820 vs efi memory
>   map issues
> - the very real issue recently where grub set the type incorrectly on
>   some memory map entries, resulting in NVDIMMs winding up being marked
>   as normal allocatable memory.
> - 64-bit kernel on 32-bit platform like Baytrail can't work
> - some machines we won't get the virtual address map right and e.g. UEFI
>   variables just won't work
>
Most of it sounds like just moving code around and not fixing the real
issues. E.g. nvdimm issue can bite on a different way if GRUB itself
mistreated nvdimm or passes bad info to another OS. Switching to linuxefi
is not a reason not to fix real issues

>
> It goes on like this.
>
> --
>   Peter
>

--001a1148dfbe26e8ac052d7cb3fe
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le lun. 7 mars 2016 23:=
01, Peter Jones &lt;<a href=3D"mailto:pjones@redhat.com">pjones@redhat.com<=
/a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">On Tue,=
 Mar 08, 2016 at 12:29:14AM +0300, Andrei Borzenkov wrote:<br>
&gt; 08.03.2016 00:20, Peter Jones =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; &gt; On Mon, Mar 07, 2016 at 11:57:33PM +0300, Andrei Borzenkov wrote:=
<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;&gt; How big part of it is related to secure boot? Just<br>
&gt; &gt;&gt;&gt; changing Linux boot protocol doesn&#39;t need FSF involve=
ment. Accepting secure<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Patches currently use EFI stub to launch kernel but I think t=
his is done<br>
&gt; &gt;&gt; simply to make code easier. We can continue to use the same l=
oad<br>
&gt; &gt;&gt; protocol as before, just add image verification.<br>
&gt; &gt;<br>
&gt; &gt; No, they&#39;re doing it because that is the supported entry poin=
t for EFI<br>
&gt; &gt; in Linux.=C2=A0 We do not want EFI machines using other entry poi=
nts.=C2=A0 It<br>
&gt; &gt; worked out terribly when we used to do this, and we don&#39;t wan=
t to start<br>
&gt; &gt; again.=C2=A0 I&#39;ve Cc&#39;d Matt Fleming, the upstream kernel =
EFI maintainer,<br>
&gt; &gt; because I&#39;m sure he&#39;s going to agree with me.<br>
&gt;<br>
&gt; So you mean that linux loader is currently broken on EFI?<br>
<br>
None of the 3 OSes we produce ever uses it.=C2=A0 I don&#39;t know about wh=
at<br>
other distros ship, but a lot of them are using the secure boot code by<br>
default in all cases, so they&#39;re also going through the EFI stub.<br>
<br>
My expectation is that on many systems it does work, but there are a lot<br=
>
of corner cases where things are not quite right.=C2=A0 In those cases you&=
#39;ll<br>
see problems like:<br>
<br>
- less total memory available than expected due to e820 vs efi memory<br>
=C2=A0 map issues<br>
- the very real issue recently where grub set the type incorrectly on<br>
=C2=A0 some memory map entries, resulting in NVDIMMs winding up being marke=
d<br>
=C2=A0 as normal allocatable memory.<br>
- 64-bit kernel on 32-bit platform like Baytrail can&#39;t work<br>
- some machines we won&#39;t get the virtual address map right and e.g. UEF=
I<br>
=C2=A0 variables just won&#39;t work<br></blockquote></div><div>Most of it =
sounds like just moving code around and not fixing the real issues. E.g. nv=
dimm issue can bite on a different way if GRUB itself mistreated nvdimm or =
passes bad info to another OS. Switching to linuxefi is not a reason not to=
 fix real issues</div><div class=3D"gmail_quote"><blockquote class=3D"gmail=
_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:=
1ex">
<br>
It goes on like this.<br>
<br>
--<br>
=C2=A0 Peter<br>
</blockquote></div>

--001a1148dfbe26e8ac052d7cb3fe--

