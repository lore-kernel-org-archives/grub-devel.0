Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vz8W5-00040Y-Nx
	for mharc-grub-devel@gnu.org; Fri, 03 Jan 2014 12:26:37 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54608)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vz8W3-00040Q-Aa
	for grub-devel@gnu.org; Fri, 03 Jan 2014 12:26:36 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vz8W1-0005gl-D6
	for grub-devel@gnu.org; Fri, 03 Jan 2014 12:26:35 -0500
Received: from mail-oa0-x235.google.com ([2607:f8b0:4003:c02::235]:41318)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vz8W1-0005gf-5q
	for grub-devel@gnu.org; Fri, 03 Jan 2014 12:26:33 -0500
Received: by mail-oa0-f53.google.com with SMTP id m1so16358751oag.40
	for <grub-devel@gnu.org>; Fri, 03 Jan 2014 09:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=IoGlHIsHhBhXa6sXvp/kqmr0QysiPmv2cyFdKImnocc=;
	b=aUwikYgrXvzi1H/Lqtva3x9tn87IahhQ2UwzKljJyI6ii8T0/ZpLrBkGIdqSpTRBwa
	Y58W6rFFgNXjgsHCvaliA4/+o79IMPQqgHvN2FKHRnHNgW9F1xWbWAqT5EvqTSjzMinA
	SUYpBBqI2DyukcIR85GuN4rIapgdXt9yZMOpgut3e1O2KqJdUE1q4uOBatsKaq/pnviX
	+3tFgFDjfAq2QzB59QljFB5WAsKjAHzDHQZXIOf4QxVGfBNv410rv4TnBfqjfk4Jgn5r
	BxtWcl8e7FpvLocbCcwRojZnObl5nTpt4l3HHqasBKEB6rmlvpMd6SYjoW//8l/8AfgO
	ySQg==
MIME-Version: 1.0
X-Received: by 10.182.81.197 with SMTP id c5mr61069110oby.40.1388769992402;
	Fri, 03 Jan 2014 09:26:32 -0800 (PST)
Received: by 10.182.161.71 with HTTP; Fri, 3 Jan 2014 09:26:32 -0800 (PST)
In-Reply-To: <52C65CCF.7070801@gmail.com>
References: <1388419466-2023-1-git-send-email-andreas@heider.io>
	<CAKCeAn8755nOWScuBhhz4TdT0XPpDwBORnnOZjCnn7YyVoFJyQ@mail.gmail.com>
	<52C65CCF.7070801@gmail.com>
Date: Fri, 3 Jan 2014 12:26:32 -0500
Message-ID: <CAKCeAn9zHPXB4N3wwhnoWEromsyq3x_wh4hxSWN_O7jkPTg4Vg@mail.gmail.com>
Subject: Re: [PATCH] Add apple_set_os command
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b2e4d58126bbf04ef143686
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::235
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
X-List-Received-Date: Fri, 03 Jan 2014 17:26:36 -0000

--047d7b2e4d58126bbf04ef143686
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

On Friday, January 3, 2014, Vladimir '=F6-coder/phcoder' Serbinenko wrote:

> On 31.12.2013 00:11, SevenBits wrote:
> > On Monday, December 30, 2013, Andreas Heider wrote:
> >
> >     The EFI on current macbooks configures hardware differently dependi=
ng
> >     on wether it is booting Mac OS X or a different os, for example
> >     disabling the internal GPU completely on some models.
> >
> >     Mac OS X identifies itself using a custom EFI protocol.
> >
> >     This adds a command that fakes the os identification, making all
> >     hardware accessible.
> >
> >
> > Just a question: I do a lot of booting Linux on MacBooks, and I
> > frequently suffer from this issue. How do we know that this code
> > actually works?
> Run on a mac with this code and without and compare results. The ship of
> "works by sane design" has long since sailed away. For most
> manufacturers it's somewhere in Moon orbit but for apple it has long
> since left solar system.


Believe me, I'm done quite a bit of work with Apple's EFI and it is
certainly a pain in the neck once you start digging underneath the surface
and doing anything more than really basic stuff. Some MacBooks for instance
are still running EFI 1.x while some newer ones implement 2.x... It's quite
a disaster considering those older machines are still in use.

I'll give the patch a try. Hopefully it will work. I'm personally fearful
that it won't make any difference, but you never know. I love Apple
products, I think they're great stuff, but the EFI implementation can drive
you crazy and OS X boots in a roundabout way, which gives Linux fans like
myself headaches when we try to boot Linux on the machines.

Anyway, I'll give it a go and report what I find.

--047d7b2e4d58126bbf04ef143686
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

On Friday, January 3, 2014, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko=
  wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;bo=
rder-left:1px #ccc solid;padding-left:1ex">On 31.12.2013 00:11, SevenBits w=
rote:<br>

&gt; On Monday, December 30, 2013, Andreas Heider wrote:<br>
&gt;<br>
&gt; =A0 =A0 The EFI on current macbooks configures hardware differently de=
pending<br>
&gt; =A0 =A0 on wether it is booting Mac OS X or a different os, for exampl=
e<br>
&gt; =A0 =A0 disabling the internal GPU completely on some models.<br>
&gt;<br>
&gt; =A0 =A0 Mac OS X identifies itself using a custom EFI protocol.<br>
&gt;<br>
&gt; =A0 =A0 This adds a command that fakes the os identification, making a=
ll<br>
&gt; =A0 =A0 hardware accessible.<br>
&gt;<br>
&gt;<br>
&gt; Just a question: I do a lot of booting Linux on MacBooks, and I<br>
&gt; frequently suffer from this issue. How do we know that this code<br>
&gt; actually works?<br>
Run on a mac with this code and without and compare results. The ship of<br=
>
&quot;works by sane design&quot; has long since sailed away. For most<br>
manufacturers it&#39;s somewhere in Moon orbit but for apple it has long<br=
>
since left solar system.</blockquote><div><br></div><div>Believe me, I&#39;=
m done quite a bit of work with Apple&#39;s EFI and it is certainly a pain =
in the neck once you start digging underneath the surface and doing anythin=
g more than really basic stuff. Some MacBooks for instance are still runnin=
g EFI 1.x while some newer ones implement 2.x... It&#39;s quite a disaster =
considering those older machines are still in use.</div>
<div><br></div><div>I&#39;ll give the patch a try. Hopefully it will work. =
I&#39;m personally fearful that it won&#39;t make any difference, but you n=
ever know. I love Apple products, I think they&#39;re great stuff, but the =
EFI implementation can drive you crazy and OS X boots in a roundabout way, =
which gives Linux fans like myself headaches when we try to boot Linux on t=
he machines.</div>
<div><br></div><div>Anyway, I&#39;ll give it a go and report what I find.=
=A0</div>

--047d7b2e4d58126bbf04ef143686--

