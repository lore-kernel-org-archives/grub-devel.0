Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vq2iJ-0002j8-8P
	for mharc-grub-devel@gnu.org; Mon, 09 Dec 2013 10:25:39 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59722)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Vq2iB-0002id-9T
	for grub-devel@gnu.org; Mon, 09 Dec 2013 10:25:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Vq2i9-0002wt-Ai
	for grub-devel@gnu.org; Mon, 09 Dec 2013 10:25:30 -0500
Received: from mail-ie0-x234.google.com ([2607:f8b0:4001:c03::234]:36550)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1Vq2i9-0002wj-0S
	for grub-devel@gnu.org; Mon, 09 Dec 2013 10:25:29 -0500
Received: by mail-ie0-f180.google.com with SMTP id tp5so6276101ieb.39
	for <grub-devel@gnu.org>; Mon, 09 Dec 2013 07:25:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=3qQrAtYwf/lLm0xt3Ku3udFqTEIpYIFOoZzwou/WGmo=;
	b=DWjKjSs149ULU+jaEyDWzA3L+Fv4RUKsIgkDaoTBQM71EdAD+vGXzT+KsoleNne1V8
	5LGjLb3VLVKdJ+9cuTQqbjpRLyf84p60/EPtaFpGFn7MuVTwCWSRNE2/X8Cjd0QhAPzK
	ACdc/rvfOqmOoJSXozbzL6iUsuV4J2Q9oIcDQ8E0hTxr84i4LIi6wEQMJzOi7iOlIHnm
	1PHAZMiX8TNOxBy93u3KFW7j7Um1tA1nalNzuXIPun7368/X4BADcl4EexADQH92s9WS
	a4I1Svp7fBSFhZsA8EWm/3s0PnrKMHRsdFrN6XAx5vqjRoKqErHpm3CuVmRZe19o5vyI
	uWRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=3qQrAtYwf/lLm0xt3Ku3udFqTEIpYIFOoZzwou/WGmo=;
	b=mX1pv/Hji7Wmd4nl2FSF+AZVTEGl8Me4yqTaFDiw//hXsVUoFY3S4zPzhBvMt3XCB1
	i0+1Ox335QrmZFsmhxDggO/dfo7lofOtcPgnBHUahjGzxZ5jJurt2IQ7PUzS9QuGjSpb
	Ii5kcX7ijTXYh8e7q+knZCe1UyZWI0hATtI3+DsezR+0CPkd8Ivnz2xttbbQ5ukYSB/U
	yh//QpZMKah7K9hPTSeBvmNMht7+1uM2y9vhRIWrxMo1+wDa0RyDIvKBqZdlsQNJlh/x
	x+QCQ3/5c5aYfkxBiA/oUyuPVuZqSX/59T24gPOyn4NDJ+eObNw5TfpM8rEXGg1E+1HF
	1FUA==
X-Gm-Message-State: ALoCoQloAeXTS3caWsrxQAOqLYWfTr3OR/w4ceZ2mWnJNfuvxVt2Bufl9mtjpDtMlw/qM8Av9kS1cTTb2UlKfuIEx66vER6OkEoBKucyB+F+9/GygNAcP2rbk820dVPNc7ijF8f/JnWWsyjrhqEcu6EvRgcSfnvWWflO9nmLKCIjQUJfzc5rX2dhb6lATAp541jz0UxexN7J
MIME-Version: 1.0
X-Received: by 10.43.124.134 with SMTP id go6mr974643icc.84.1386602727896;
	Mon, 09 Dec 2013 07:25:27 -0800 (PST)
Received: by 10.64.81.17 with HTTP; Mon, 9 Dec 2013 07:25:27 -0800 (PST)
In-Reply-To: <20131207163503.6d0c54ee@opensuse.site>
References: <1385423208-18212-1-git-send-email-jonmccune@google.com>
	<20131128213455.2aa3d691@opensuse.site>
	<CADtfRCVW1djg-y64f=cxRPOb156zAZwpWcp-zc=U8bt4+HJFWw@mail.gmail.com>
	<CAA91j0V1hSvDLtjNbvAxx1MOyVii1b0U7D6QJ05sBx2pDzu_YA@mail.gmail.com>
	<CADtfRCXSG=zToOXKuVM7WgF5XWUEBARAf3=mzCtAAStGY1BzDQ@mail.gmail.com>
	<20131207163503.6d0c54ee@opensuse.site>
Date: Mon, 9 Dec 2013 07:25:27 -0800
Message-ID: <CADtfRCUQmL+pUyD0PVsNdDEJrDJc4K0a_BNjGkU1AYePOs7+MA@mail.gmail.com>
Subject: Re: [PATCH v0] Require human interaction to go to normal shell if
	grub.cfg has a problem
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=bcaec5186e3c0a99eb04ed1b9bc8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::234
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
X-List-Received-Date: Mon, 09 Dec 2013 15:25:36 -0000

--bcaec5186e3c0a99eb04ed1b9bc8
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Inline...

On Sat, Dec 7, 2013 at 4:35 AM, Andrey Borzenkov <arvidjaar@gmail.com>wrote=
:

> =D0=92 Mon, 2 Dec 2013 12:49:03 -0800
> Jonathan McCune <jonmccune@google.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
> > On Mon, Dec 2, 2013 at 12:38 PM, Andrey Borzenkov <arvidjaar@gmail.com
> >wrote:
> >
> > >
> > > I still do not quite understand how rebooting can fix the problem. Th=
e
> > > only case it may happen is when you have intermittent network issues
> > > where grub fails to read some file.
> > >
> >
> > Ah, rebooting allows a machine to network boot, e.g., PXE boot using it=
s
> > NIC.
> >
>
> Hmm ... how does it work? After reboot you use the same default boot
> order and end up in the same non-working grub, right? May be you want
> to not reboot but simply exit grub letting firmware to continue with
> next boot choice; I'm not sure whether this works reliably in case of
> BIOS.
>

Good point.  This is another interesting option.  I'm not sure how
generally reliable it is for BIOS systems either, but it seems like a case
worth considering.


> And I still do not really see how useful it is. Booting from network
> will presumably land you into some sort of remote installation
> environment. How does it help? How do know it landed there in the first
> place?
>

I agree that a naive always-netboot-to-reinstall is not a useful
configuration, but DHCP servers can be easily configured to enable or
disable netboot for individual machines.  Sometimes this can be a nice
control point for diagnosing or reconfiguring machines.


> > > I have a feeling that you attempt to paper over some problem outside =
of
> > > grub.
> > >
> >
> > This is somewhat true, in that grub's own commands should not get the
> > machine into a state where this functionality is useful.  But furtherin=
g
> > the real life example, users / administrators might make a mistake and
> > create a broken config.  If the machine is unattended, it seems
> reasonable
> > that the user might prefer for it to reboot.  Otherwise, it becomes
> > necessary to somehow cause a reboot out-of-band.  These out-of-band
> > solutions are generally proprietary and I think it's a good idea to hav=
e
> > support for avoiding them if desired.
> >
>
> Well, I spent last 10+ years doing remote maintenance and I know
> pretty well, that if you do not have remote access to console and
> possibility to remotely trigger reboot, you will get in trouble in any
> case. There are much more situations that require it and they are far
> more probable than grub misconfiguration.
>

I concede that some problems inevitably require manual intervention, but
the probabilities of different misconfigurations seem likely to be
deployment-specific.   Remote console / serial concentrators / remote
reboot / humans to press buttons  / etc are neither instantaneous nor free.
 Anyways, I will try my hand at another iteration on this patch.

-Jon

--bcaec5186e3c0a99eb04ed1b9bc8
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra"><div class=3D"gmail_quote">Inli=
ne...</div><div class=3D"gmail_quote"><br></div><div class=3D"gmail_quote">=
On Sat, Dec 7, 2013 at 4:35 AM, Andrey Borzenkov <span dir=3D"ltr">&lt;<a h=
ref=3D"mailto:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a=
>&gt;</span> wrote:<br>


<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">=D0=92 Mon, 2 Dec 2013 12:49:03 -0800<br>
Jonathan McCune &lt;<a href=3D"mailto:jonmccune@google.com" target=3D"_blan=
k">jonmccune@google.com</a>&gt; =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
<div><br>
&gt; On Mon, Dec 2, 2013 at 12:38 PM, Andrey Borzenkov &lt;<a href=3D"mailt=
o:arvidjaar@gmail.com" target=3D"_blank">arvidjaar@gmail.com</a>&gt;wrote:<=
br>
&gt;<br>
&gt; &gt;<br>
&gt; &gt; I still do not quite understand how rebooting can fix the problem=
. The<br>
&gt; &gt; only case it may happen is when you have intermittent network iss=
ues<br>
&gt; &gt; where grub fails to read some file.<br>
&gt; &gt;<br>
&gt;<br>
&gt; Ah, rebooting allows a machine to network boot, e.g., PXE boot using i=
ts<br>
&gt; NIC.<br>
&gt;<br>
<br>
</div>Hmm ... how does it work? After reboot you use the same default boot<=
br>
order and end up in the same non-working grub, right? May be you want<br>
to not reboot but simply exit grub letting firmware to continue with<br>
next boot choice; I&#39;m not sure whether this works reliably in case of<b=
r>
BIOS.<br></blockquote><div><br></div><div>Good point. =C2=A0This is another=
 interesting option. =C2=A0I&#39;m not sure how generally reliable it is fo=
r BIOS systems either, but it seems like a case worth considering.</div>

<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-l=
eft-style:solid;padding-left:1ex">
And I still do not really see how useful it is. Booting from network<br>
will presumably land you into some sort of remote installation<br>
environment. How does it help? How do know it landed there in the first<br>
place?<br></blockquote><div><br></div><div>I agree that a naive always-netb=
oot-to-reinstall is not a useful configuration, but DHCP servers can be eas=
ily configured to enable or disable netboot for individual machines. =C2=A0=
Sometimes this can be a nice control point for diagnosing or reconfiguring =
machines. =C2=A0</div>


<div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px =
0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-l=
eft-style:solid;padding-left:1ex"><div>
&gt; &gt; I have a feeling that you attempt to paper over some problem outs=
ide of<br>
&gt; &gt; grub.<br>
&gt; &gt;<br>
&gt;<br>
&gt; This is somewhat true, in that grub&#39;s own commands should not get =
the<br>
&gt; machine into a state where this functionality is useful. =C2=A0But fur=
thering<br>
&gt; the real life example, users / administrators might make a mistake and=
<br>
&gt; create a broken config. =C2=A0If the machine is unattended, it seems r=
easonable<br>
&gt; that the user might prefer for it to reboot. =C2=A0Otherwise, it becom=
es<br>
&gt; necessary to somehow cause a reboot out-of-band. =C2=A0These out-of-ba=
nd<br>
&gt; solutions are generally proprietary and I think it&#39;s a good idea t=
o have<br>
&gt; support for avoiding them if desired.<br>
&gt;<br>
<br>
</div>Well, I spent last 10+ years doing remote maintenance and I know<br>
pretty well, that if you do not have remote access to console and<br>
possibility to remotely trigger reboot, you will get in trouble in any<br>
case. There are much more situations that require it and they are far<br>
more probable than grub misconfiguration.<br></blockquote><div><br></div><d=
iv>I concede that some problems inevitably require manual intervention, but=
 the probabilities of different misconfigurations seem likely to be deploym=
ent-specific. =C2=A0 Remote console / serial concentrators / remote reboot =
/ humans to press buttons =C2=A0/ etc are neither instantaneous nor free. =
=C2=A0Anyways, I will try my hand at another iteration on this patch.</div>
<div><br></div><div>-Jon</div><div><br></div>

</div></div></div>

--bcaec5186e3c0a99eb04ed1b9bc8--

