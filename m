Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aePM5-0007RS-K7
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 10:51:57 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39165)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePM2-0007Ny-Ud
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:51:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePM1-0006cy-Rk
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:51:54 -0500
Received: from mail-wm0-x229.google.com ([2a00:1450:400c:c09::229]:37929)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePM1-0006cu-Hp
	for grub-devel@gnu.org; Fri, 11 Mar 2016 10:51:53 -0500
Received: by mail-wm0-x229.google.com with SMTP id l68so22985057wml.1
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 07:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=rvwSqK/Imayj0Pkw/7NL6h7hSQUyIdUHcCRa2BUU9zg=;
	b=LfV139brHaffzOJsAlhQSuhz7muM5INe9RlemUjaKAWCk9ibxX1STsg0hp2PCL+mQD
	TgPIjYFGDs1kAvbKt4z4QVJkeAVFSkapbMVpulMk+dlTOfCwguo9/oF8Zph8Af3Zl2QB
	Ar7RvgQmrC5gCLn03t9Ta8+F4zoCL1JTVh1Nh2+pYRtJeIEX6xV+w23r16SXWyrNR/5f
	VIg4yRb5Hkx/5uhQzM4lK0mjEY9KjDfLPz6NqMwa1dXvWcE4ru/Ewz8RtACIQdmPgAc9
	lClEpQQjxjLXOF7YDMv7/TggqGwLzy7l4Dq/alr9FD/2LVNtKB2+jK5W7rCY9Y0Q3jIQ
	IYeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=rvwSqK/Imayj0Pkw/7NL6h7hSQUyIdUHcCRa2BUU9zg=;
	b=F8fSHZYF7wfOFYWASPXpkZ0EkUSVsGnByU7XikXAFXR9taJwx0TdXnpRfxGsgkweXN
	uVYM9CN5gPPLL2H0X0Uy833AsV5tESfjj8YEca6RveaHdlfpUUCPDhgn7QLfZQMFyEj6
	88aRl+CjJv98yGDMUs+ip6Hn7xcbbeEvg8ST6No9GfJoK5ggur6F5/tVwa4eEx3L7+kC
	pXB6vQSJvd+mxtZtubgFmLZdFMm7MPqFQOvYdu2GwH9WJtmE7HD2ZxIEQ9J20RXyBs4a
	pe6e+hV3qoo2znaK9YU27FVL+xd31azeHS4fF6lSSl2jhpyZzAYUdmdwCmw33mniqoKm
	CiHQ==
X-Gm-Message-State: AD7BkJJkS+qCGaF4lAk8TSelWWemtkCrx9/sJjyk2qKiwpX5vMi+XVb2L6L/ic8fqqRcLtcPDQTTJERerULaMQ==
MIME-Version: 1.0
X-Received: by 10.194.60.20 with SMTP id d20mr11582102wjr.109.1457711512834;
	Fri, 11 Mar 2016 07:51:52 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 07:51:52 -0800 (PST)
In-Reply-To: <20160307214259.GE27675@codeblueprint.co.uk>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160304200641.GC27106@redhat.com> <56DA9AE8.3010006@gmail.com>
	<20160307190016.GA13163@redhat.com>
	<CAEaD8JOWrxf3pytScdZdzcrF1sLR4Fu1VVKgJd5ct3zDg3V4fw@mail.gmail.com>
	<56DDE5B0.6080002@gmail.com>
	<CAEaD8JPuZq1Qqh43ZxOQa-gsY3fQkd_vpU4N_cDCU4BEBLPbHg@mail.gmail.com>
	<56DDEB3D.4010505@gmail.com> <20160307211958.GF13163@redhat.com>
	<20160307214259.GE27675@codeblueprint.co.uk>
Date: Fri, 11 Mar 2016 16:51:52 +0100
Message-ID: <CAEaD8JMvDEgq_fOCWPXZVNcyemgt=XUHsH3LGupLykdKk2QN+A@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Matt Fleming <matt@codeblueprint.co.uk>
Content-Type: multipart/alternative; boundary=047d7b86c8dae85907052dc7e899
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::229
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
X-List-Received-Date: Fri, 11 Mar 2016 15:51:56 -0000

--047d7b86c8dae85907052dc7e899
Content-Type: text/plain; charset=UTF-8

On Monday, March 7, 2016, Matt Fleming <matt@codeblueprint.co.uk> wrote:

> On Mon, 07 Mar, at 04:20:00PM, Peter Jones wrote:
> > On Mon, Mar 07, 2016 at 11:57:33PM +0300, Andrei Borzenkov wrote:
> > >
> > > > How big part of it is related to secure boot? Just
> > > > changing Linux boot protocol doesn't need FSF involvement. Accepting
> secure
> > >
> > > Patches currently use EFI stub to launch kernel but I think this is
> done
> > > simply to make code easier. We can continue to use the same load
> > > protocol as before, just add image verification.
> >
> > No, they're doing it because that is the supported entry point for EFI
> > in Linux.  We do not want EFI machines using other entry points.  It
> > worked out terribly when we used to do this, and we don't want to start
> > again.  I've Cc'd Matt Fleming, the upstream kernel EFI maintainer,
> > because I'm sure he's going to agree with me.
>
> Yeah, I agree with you.
>
> Having multiple entry points works out badly for everyone, since they
> tend to bit rot, and few people test all of them equally. While we
> continue to support legacy boot entry points upstream, we're not
> actively adding support for new features to them for EFI.
>
> For boot loaders, the EFI handover protocol is definitely the
> preferred method of booting Linux on EFI.
>
I'm ok with switching to EFI entry point for EFI platforms if plain 32-bit
entry point stays available for platforms like coreboot. Can we agree on
this?


-- 
Regards
Vladimir 'phcoder' Serbinenko

--047d7b86c8dae85907052dc7e899
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Monday, March 7, 2016, Matt Fleming &lt;<a href=3D"mailto:matt@c=
odeblueprint.co.uk">matt@codeblueprint.co.uk</a>&gt; wrote:<br><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">On Mon, 07 Mar, at 04:20:00PM, Peter Jones wrote:<br>
&gt; On Mon, Mar 07, 2016 at 11:57:33PM +0300, Andrei Borzenkov wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt; How big part of it is related to secure boot? Just<br>
&gt; &gt; &gt; changing Linux boot protocol doesn&#39;t need FSF involvemen=
t. Accepting secure<br>
&gt; &gt;<br>
&gt; &gt; Patches currently use EFI stub to launch kernel but I think this =
is done<br>
&gt; &gt; simply to make code easier. We can continue to use the same load<=
br>
&gt; &gt; protocol as before, just add image verification.<br>
&gt;<br>
&gt; No, they&#39;re doing it because that is the supported entry point for=
 EFI<br>
&gt; in Linux.=C2=A0 We do not want EFI machines using other entry points.=
=C2=A0 It<br>
&gt; worked out terribly when we used to do this, and we don&#39;t want to =
start<br>
&gt; again.=C2=A0 I&#39;ve Cc&#39;d Matt Fleming, the upstream kernel EFI m=
aintainer,<br>
&gt; because I&#39;m sure he&#39;s going to agree with me.<br>
<br>
Yeah, I agree with you.<br>
<br>
Having multiple entry points works out badly for everyone, since they<br>
tend to bit rot, and few people test all of them equally. While we<br>
continue to support legacy boot entry points upstream, we&#39;re not<br>
actively adding support for new features to them for EFI.<br>
<br>
For boot loaders, the EFI handover protocol is definitely the<br>
preferred method of booting Linux on EFI.<br></blockquote><div>I&#39;m ok w=
ith switching to EFI entry point for EFI platforms if plain 32-bit entry po=
int stays available for platforms like coreboot. Can we agree on this?=C2=
=A0</div><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenko<br=
><br>

--047d7b86c8dae85907052dc7e899--

