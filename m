Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1O8Gbw-00021t-Lu
	for mharc-grub-devel@gnu.org; Sat, 01 May 2010 13:36:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1O8Gbu-00020v-S2
	for grub-devel@gnu.org; Sat, 01 May 2010 13:36:14 -0400
Received: from [140.186.70.92] (port=46480 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1O8Gbt-00020e-Ph
	for grub-devel@gnu.org; Sat, 01 May 2010 13:36:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <jacobopantoja@gmail.com>) id 1O8Gbs-00087N-Gs
	for grub-devel@gnu.org; Sat, 01 May 2010 13:36:13 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:51243)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <jacobopantoja@gmail.com>) id 1O8Gbs-00087A-8j
	for grub-devel@gnu.org; Sat, 01 May 2010 13:36:12 -0400
Received: by fg-out-1718.google.com with SMTP id e21so338388fga.12
	for <grub-devel@gnu.org>; Sat, 01 May 2010 10:36:11 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:cc:content-type;
	bh=owBWs+n/HQrMG1Hdj2sb8uX1QGu3h5VI3Ut0TxO0WXU=;
	b=AX6dL5XjIkq19e2ysCB+dtuTN2qNLYCaCDSsQvwVdQo7GI5HwIYkmPrtzx4qT0AmOg
	exHh7PsQSoVequgZ4gICste37RG1dpgijP8oXk8ZtYcenDUomQjcSMnRG2jllHp7jmBl
	w/XJiMbE//p7j1gSrUSiqZ54EDAiURb6ZTfN0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-type;
	b=BCbOT1G/XMhMUfRnc/UXzr9a6owDi6Dw244vgWZhD2BibPbSeIB25d8AA+cEwzhuWC
	EiS3hHNeMsHVUVZ4n8Gx+kPpoQiP1BDsU8KCP0FutVBQ25NVbfe4ftJo/dAo3vqf2r3Z
	0C0QFCexIB4xADmvfPJNY7+fDfyxVi6OwPYWE=
Received: by 10.239.187.131 with SMTP id l3mr1112551hbh.104.1272735371127; 
	Sat, 01 May 2010 10:36:11 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.239.152.201 with HTTP; Sat, 1 May 2010 10:35:51 -0700 (PDT)
In-Reply-To: <4BDC6555.8000200@gmail.com>
References: <AANLkTimXVphOUkbFXr5whFI8-CPSDofMG9WaQuw50_d8@mail.gmail.com> 
	<4BDBFD31.3030403@gmail.com>
	<AANLkTimv0Pi4YsB4WKQtZa0-xjXuwe-WPeWUWM9d9abI@mail.gmail.com> 
	<4BDC6555.8000200@gmail.com>
From: Jacobo Pantoja <jacobopantoja@gmail.com>
Date: Sat, 1 May 2010 19:35:51 +0200
Message-ID: <AANLkTilyNxMYrZyfbicB47dnONA5hdA1TqZgeXp5uKjb@mail.gmail.com>
To: =?UTF-8?Q?Vladimir_=27=CF=86=2Dcoder=2Fphcoder=27_Serbinenko?=
	<phcoder@gmail.com>
Content-Type: multipart/alternative; boundary=001485f873f8b06c0b04858bcbc3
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
X-List-Received-Date: Sat, 01 May 2010 17:36:15 -0000

--001485f873f8b06c0b04858bcbc3
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I'll try, but I may need some help.

2010/5/1 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>

>
> >
> >     > - Loading usb_keyboard AFTER loading uhci is the same.
> >     > - Loading usb_keyboard AFTER loading OHCI does not restart the
> >     > computer, but it stops responding. However, loading usb_keyboard
> >     > throws the message "HID found", but the keyboard doesn't work
> >     and grub
> >     > do not continue executing.
> >     >
> >     Have you tried disconnecting mouse?
> >
> >
> > Yes, same result
> Can you upgrade to bzr trunk?
>
> --
> Regards
> Vladimir '=CF=86-coder/phcoder' Serbinenko
>
>
>

--001485f873f8b06c0b04858bcbc3
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

I&#39;ll try, but I may need some help.<br><br><div class=3D"gmail_quote">2=
010/5/1 Vladimir &#39;=CF=86-coder/phcoder&#39; Serbinenko <span dir=3D"ltr=
">&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span>=
<br><blockquote class=3D"gmail_quote" style=3D"margin: 0pt 0pt 0pt 0.8ex; b=
order-left: 1px solid rgb(204, 204, 204); padding-left: 1ex;">

<div class=3D"im"><br>
&gt;<br>
&gt; =C2=A0 =C2=A0 &gt; - Loading usb_keyboard AFTER loading uhci is the sa=
me.<br>
&gt; =C2=A0 =C2=A0 &gt; - Loading usb_keyboard AFTER loading OHCI does not =
restart the<br>
&gt; =C2=A0 =C2=A0 &gt; computer, but it stops responding. However, loading=
 usb_keyboard<br>
&gt; =C2=A0 =C2=A0 &gt; throws the message &quot;HID found&quot;, but the k=
eyboard doesn&#39;t work<br>
&gt; =C2=A0 =C2=A0 and grub<br>
&gt; =C2=A0 =C2=A0 &gt; do not continue executing.<br>
&gt; =C2=A0 =C2=A0 &gt;<br>
&gt; =C2=A0 =C2=A0 Have you tried disconnecting mouse?<br>
&gt;<br>
&gt;<br>
&gt; Yes, same result<br>
</div>Can you upgrade to bzr trunk?<br>
<font color=3D"#888888"><br>
--<br>
Regards<br>
</font><div><div></div><div class=3D"h5">Vladimir &#39;=CF=86-coder/phcoder=
&#39; Serbinenko<br>
<br>
<br>
</div></div></blockquote></div><br>

--001485f873f8b06c0b04858bcbc3--


