Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O8GTQ-0003Xy-GY
	for mharc-grub-devel@gnu.org; Sat, 01 May 2010 13:27:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O8GTL-0003Qw-S9
	for grub-devel@gnu.org; Sat, 01 May 2010 13:27:23 -0400
Received: from [140.186.70.92] (port=59552 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O8GTI-0003MR-Nr
	for grub-devel@gnu.org; Sat, 01 May 2010 13:27:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jacobopantoja@gmail.com>) id 1O8GTH-0007BR-Cy
	for grub-devel@gnu.org; Sat, 01 May 2010 13:27:20 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:12645)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jacobopantoja@gmail.com>) id 1O8GTH-0007BK-7J
	for grub-devel@gnu.org; Sat, 01 May 2010 13:27:19 -0400
Received: by fg-out-1718.google.com with SMTP id e21so570203fga.12
	for <grub-devel@gnu.org>; Sat, 01 May 2010 10:27:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:cc:content-type;
	bh=FekTc75dQ6aAG6psOOmtqJomhTl8MZalCuyWgJyPTzg=;
	b=GdEl5dkOJnMmLp42itEU2dHxVS2NEoE4eRpyYZbaC6BqVgpFoBfqWNxWo7aEz/rkQV
	G9qHHVaRIWr1CBuRYrYRXQsKYt9lsno6qDsLDJF4e/wtoX6OT79Pc2i1D5/cakVJ1em0
	CoZYIpz7izOi/7wPxm9ofRd8orYH1tjDa98RU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=oeKonX701a5N/pXiqJXp7XwBYl7KnVQ/4fgmCXGBk006aYSVuDtqqM64ru0PmsFRNv
	Sa0acuCvgUGRmJkMhNHamxqpteq2UXycsjxDUfe9eFM5y6UOyw4osX2TkMdPrmFgsucV
	sopxBLztlqE+TUxTRrki7M4TSyUGkHuScJbHQ=
Received: by 10.239.183.74 with SMTP id t10mr1167984hbg.85.1272734838083; Sat, 
	01 May 2010 10:27:18 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.239.152.201 with HTTP; Sat, 1 May 2010 10:26:58 -0700 (PDT)
In-Reply-To: <4BDBFD31.3030403@gmail.com>
References: <AANLkTimXVphOUkbFXr5whFI8-CPSDofMG9WaQuw50_d8@mail.gmail.com> 
	<4BDBFD31.3030403@gmail.com>
From: Jacobo Pantoja <jacobopantoja@gmail.com>
Date: Sat, 1 May 2010 19:26:58 +0200
Message-ID: <AANLkTimv0Pi4YsB4WKQtZa0-xjXuwe-WPeWUWM9d9abI@mail.gmail.com>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=001485f7c150ead18204858bab4a
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: USB keyboard crashes
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 01 May 2010 17:27:25 -0000

--001485f7c150ead18204858bab4a
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

2010/5/1 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

> Jacobo Pantoja wrote:
> > Hi,
> >
> Please subscribe to the list before posting and don't cross-post to
> different grub lists.
> >
> > With the USB Legacy Support DISABLED (thus being the keyboard purely US=
B)
> > - I've wrote in grub.cfg "insmod uhci ; insmod usb_keyboard ;
> > terminal_input usb_keyboard". The computer restarts every time. Then
> > I've deleted commands until no restarts, and I've noticed that loading
> > uhci goes right, but loading usb_keyboard then leads to a restart.
> > - I've wrote in grub.cfg "insmod ohci ; insmod usb_keyboard ;
> > terminal_input usb_keyboard". The computer hangs on starting.
> > With the USB Legacy Support ENABLED
> > - I've gone to GRUB console and typed lots of combinations.
> > - I can confirm that loading usb_keyboard without loading anything
> > before leads to a restart.
> > - Loading usb_keyboard AFTER loading uhci is the same.
> > - Loading usb_keyboard AFTER loading OHCI does not restart the
> > computer, but it stops responding. However, loading usb_keyboard
> > throws the message "HID found", but the keyboard doesn't work and grub
> > do not continue executing.
> >
> Have you tried disconnecting mouse?
>

Yes, same result

--001485f7c150ead18204858bab4a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">2010/5/1 Vladimir &#39;=CF=86-coder/phco=
der&#39; Serbinenko <span dir=3D"ltr">&lt;<a href=3D"mailto:phcoder@gmail.c=
om">phcoder@gmail.com</a>&gt;</span><br><blockquote class=3D"gmail_quote" s=
tyle=3D"margin: 0pt 0pt 0pt 0.8ex; border-left: 1px solid rgb(204, 204, 204=
); padding-left: 1ex;">

Jacobo Pantoja wrote:<br>
&gt; Hi,<br>
&gt;<br>
Please subscribe to the list before posting and don&#39;t cross-post to<br>
different grub lists.<br>
<div class=3D"im">&gt;<br>
&gt; With the USB Legacy Support DISABLED (thus being the keyboard purely U=
SB)<br>
&gt; - I&#39;ve wrote in grub.cfg &quot;insmod uhci ; insmod usb_keyboard ;=
<br>
&gt; terminal_input usb_keyboard&quot;. The computer restarts every time. T=
hen<br>
&gt; I&#39;ve deleted commands until no restarts, and I&#39;ve noticed that=
 loading<br>
&gt; uhci goes right, but loading usb_keyboard then leads to a restart.<br>
&gt; - I&#39;ve wrote in grub.cfg &quot;insmod ohci ; insmod usb_keyboard ;=
<br>
&gt; terminal_input usb_keyboard&quot;. The computer hangs on starting.<br>
&gt; With the USB Legacy Support ENABLED<br>
&gt; - I&#39;ve gone to GRUB console and typed lots of combinations.<br>
&gt; - I can confirm that loading usb_keyboard without loading anything<br>
&gt; before leads to a restart.<br>
&gt; - Loading usb_keyboard AFTER loading uhci is the same.<br>
&gt; - Loading usb_keyboard AFTER loading OHCI does not restart the<br>
&gt; computer, but it stops responding. However, loading usb_keyboard<br>
&gt; throws the message &quot;HID found&quot;, but the keyboard doesn&#39;t=
 work and grub<br>
&gt; do not continue executing.<br>
&gt;<br>
</div>Have you tried disconnecting mouse?<br></blockquote><div><br>Yes, sam=
e result <br></div></div>

--001485f7c150ead18204858bab4a--


