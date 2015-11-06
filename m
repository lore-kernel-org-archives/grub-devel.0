Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zum2g-00078M-Db
	for mharc-grub-devel@gnu.org; Fri, 06 Nov 2015 13:47:18 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56137)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zum2d-00075Q-Mk
	for grub-devel@gnu.org; Fri, 06 Nov 2015 13:47:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zum2c-0003fE-8p
	for grub-devel@gnu.org; Fri, 06 Nov 2015 13:47:15 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:36731)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Zum2b-0003et-Ux
	for grub-devel@gnu.org; Fri, 06 Nov 2015 13:47:14 -0500
Received: by wmww144 with SMTP id w144so36629839wmw.1
	for <grub-devel@gnu.org>; Fri, 06 Nov 2015 10:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=+sWDBcE245oHLcmFIT6kjJ7mrHyabGCCruELXg5wld8=;
	b=Pv6/siHO7wf3Itsd9e0pdpmexHNgnCIpK9gsSYiWOuwJmH17QdUUP2ZDq3tV8Yed1G
	rlL04rmU4CEpjmc/sOmVpS3gfX/AL60C3b7e0wqiyhHWyCi87B27RhVi8Ct302QR0hWX
	F3e29x4+mz5uEoxCEtyMlZ0g4nns1wDoTShrlNVakcPlwTeLpmauRps71WUsnt9Axyyl
	kinACRbrsDjgpC96SGjzKCSISjUbuVMb6Xnus5331VmVFzTkM9Ep1rptfnInMG9pejfu
	ZB5rSewwmPsaXD/IPhRl+luqvwXRpFpEJKHQ4o/syyjX6NuCmGM5rpu0W60v5H3ZHZJ0
	1yQA==
MIME-Version: 1.0
X-Received: by 10.28.9.204 with SMTP id 195mr12701461wmj.88.1446835633402;
	Fri, 06 Nov 2015 10:47:13 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Fri, 6 Nov 2015 10:47:13 -0800 (PST)
Received: by 10.27.75.146 with HTTP; Fri, 6 Nov 2015 10:47:13 -0800 (PST)
In-Reply-To: <563CF4AF.2010508@gmail.com>
References: <1446751432-2184661-1-git-send-email-jbacik@fb.com>
	<CAEaD8JP-usrQQhcSc0bqazg4T_WNdKkN4XBr3GF4MkEhU9Q_jg@mail.gmail.com>
	<563BC763.1080002@fb.com>
	<CAEaD8JMV3wrnEPFqgVKJQpNgoMhAZERQ3TU8VHGqx4Tgdxejwg@mail.gmail.com>
	<563CF4AF.2010508@gmail.com>
Date: Fri, 6 Nov 2015 19:47:13 +0100
Message-ID: <CAEaD8JPp8ZLyY68s8qCHE129viRR1J744-0Z4_kij-jh1v3nfA@mail.gmail.com>
Subject: Re: [PATCH] efinet: add efinet_multicast_filter command
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a114428b0fa37360523e3ab0d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Fri, 06 Nov 2015 18:47:17 -0000

--001a114428b0fa37360523e3ab0d
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le 6 nov. 2015 7:43 PM, "Andrei Borzenkov" <arvidjaar@gmail.com> a =C3=A9cr=
it :
>
> 06.11.2015 02:47, Vladimir 'phcoder' Serbinenko =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>
>> If we can't figure out which ones we need to filter out, then it's
>> unrealistic to expect our users to be able to configure. We need to go
with
>> multicast filter per default and switch to promiscuous only when we
>> actually need it: when we override mac address. You can add function to
go
>> to promiscuous mode to network interface structure
>
>
> I'm afraid if we cannot trust firmware the only solution is to simply use
promiscuous mode. This is not as bad as it sounds, as with moder switches
we won't get significantly more traffic anyway unless someone floods
network with video broadcast, in which case grub is probably not the right
place to fix it.
>
> Also firmware is free to implement filter using promiscuous mode, so it
may well be what we end up doing anyway.
>
> And i386 did it all the time. I do not know how wide testing it received,
but nobody complained about problems due to promiscuous.
>
Josef's firmware apparently doesn't work with promiscuous. Or do you mean
some kind of hybrid mode when we set both promiscuous and filters?
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--001a114428b0fa37360523e3ab0d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
Le=C2=A06 nov. 2015 7:43 PM, &quot;Andrei Borzenkov&quot; &lt;<a href=3D"ma=
ilto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<b=
r>
&gt;<br>
&gt; 06.11.2015 02:47, Vladimir &#39;phcoder&#39; Serbinenko =D0=BF=D0=B8=
=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt;&gt; If we can&#39;t figure out which ones we need to filter out, then =
it&#39;s<br>
&gt;&gt; unrealistic to expect our users to be able to configure. We need t=
o go with<br>
&gt;&gt; multicast filter per default and switch to promiscuous only when w=
e<br>
&gt;&gt; actually need it: when we override mac address. You can add functi=
on to go<br>
&gt;&gt; to promiscuous mode to network interface structure<br>
&gt;<br>
&gt;<br>
&gt; I&#39;m afraid if we cannot trust firmware the only solution is to sim=
ply use promiscuous mode. This is not as bad as it sounds, as with moder sw=
itches we won&#39;t get significantly more traffic anyway unless someone fl=
oods network with video broadcast, in which case grub is probably not the r=
ight place to fix it.<br>
&gt;<br>
&gt; Also firmware is free to implement filter using promiscuous mode, so i=
t may well be what we end up doing anyway.<br>
&gt;<br>
&gt; And i386 did it all the time. I do not know how wide testing it receiv=
ed, but nobody complained about problems due to promiscuous.<br>
&gt;<br>
Josef&#39;s firmware apparently doesn&#39;t work with promiscuous. Or do yo=
u mean some kind of hybrid mode when we set both promiscuous and filters?<b=
r>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</p>

--001a114428b0fa37360523e3ab0d--

