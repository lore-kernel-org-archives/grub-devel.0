Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ciO4C-0005MC-Ai
	for mharc-grub-devel@gnu.org; Mon, 27 Feb 2017 11:22:28 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42951)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1ciO49-0005Jj-H6
	for grub-devel@gnu.org; Mon, 27 Feb 2017 11:22:26 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r@hev.cc>) id 1ciO48-0004OA-9F
	for grub-devel@gnu.org; Mon, 27 Feb 2017 11:22:25 -0500
Received: from mail-ot0-x22f.google.com ([2607:f8b0:4003:c0f::22f]:36646)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <r@hev.cc>) id 1ciO48-0004Nm-1i
	for grub-devel@gnu.org; Mon, 27 Feb 2017 11:22:24 -0500
Received: by mail-ot0-x22f.google.com with SMTP id i1so14505124ota.3
	for <grub-devel@gnu.org>; Mon, 27 Feb 2017 08:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hev-cc.20150623.gappssmtp.com; s=20150623;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=nb+ltbQPOeVEIIXrm/0w9tr0EsHjXPLmwTWKAxJ0bME=;
	b=lYG9BPZoAPHorbGMB3OgBiPE0GucBZGxIWagtNMuayZsGwtg6iV+9AkN/rvGWHo1i9
	4u13TMSQkLH9t3Mj66YpsATg8Hr1xbsPDSy2040XL5b/v7sgeHXMGP0KrO9Sk+6x3XnS
	crrRnk/6DLWHHaEdVSG20+CTg+1K5QV2b+DJh15gxQ1qC9cSrcxr8349dBwGHEqUt7gZ
	GhrIe+Tic6v7Or9/64Nd3vWuN8S8ftXMQw0yCqtN90xtnVYaQK1O3K+qDt/O2Bw5DxZt
	M5tJHUspz8AJhKUUr22//8JN8i7OFymzucO/k1+tPWIBJnntZMDx8s7MdUitucbPe/a7
	9BNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=nb+ltbQPOeVEIIXrm/0w9tr0EsHjXPLmwTWKAxJ0bME=;
	b=bRfI+tH9hdnaNCoLFIefpuaReJPMdqyzrmW+YjBXbMWMPlhSM3K5NiP5HSdec7muSd
	uYRJqR7i8nE784PUeSh1FH/GgErfRMZ5rBewNJQ21uUd6v4DSSsGi3/dAtqXO8McS4SZ
	jQYolgJzR1PPGzYq+ncplLSrL6OZtPOAFigwz5GfEaAJ2CcyEcFHY8abZoUk1Hr2/Aaz
	hZisM4Y21HVQXBxmPkejN9nLOzCemrLRFcvSF5k0qJ36czhIQ62rLOy/RSWqIWhZiR5C
	CW/BiqbHreBcuVEnL9jIqlGMhqxSdtwd+qhj8cfdvI1Por6xhofXdCHVQ545+v1oZwDh
	PAJA==
X-Gm-Message-State: AMke39n+1Z5rDRK1rwfBIG9pUHSY2ic2Vjs8mZBBe3D0KY4sGJm6jPG/UBuTEQ5GFpMXz5s1tV6Y1czGIFMYCQ==
X-Received: by 10.157.60.123 with SMTP id j56mr8934979ote.235.1488212541997;
	Mon, 27 Feb 2017 08:22:21 -0800 (PST)
MIME-Version: 1.0
References: <20170213155750.25852-1-wangr@lemote.com>
	<ec2de9f4-a1dc-103c-6408-a564799427d9@gmail.com>
	<CAEaD8JPMEEQrNAKZ5iPzO_EtTW7VU7J7rUBQXh9dGWYMRdK8hg@mail.gmail.com>
	<CAHirt9jCO4J6EF0h0FQ_6gx4+ed7FzGF-ptvUVEpQWVxHwpd4A@mail.gmail.com>
In-Reply-To: <CAHirt9jCO4J6EF0h0FQ_6gx4+ed7FzGF-ptvUVEpQWVxHwpd4A@mail.gmail.com>
From: Heiher <r@hev.cc>
Date: Mon, 27 Feb 2017 16:22:11 +0000
Message-ID: <CAHirt9hPDydEBSJL38Ncmnt9DhEe++6gJ6Fr5ZpzD1MSc1AO1g@mail.gmail.com>
Subject: Re: [PATCH v2] mips64: Add support for 64-bit MIPS.
To: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c0b362ea99150549857b75
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4003:c0f::22f
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 27 Feb 2017 16:22:26 -0000

--001a11c0b362ea99150549857b75
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hello,

What do you think about this patch set? thanks!

On Tue, Feb 14, 2017, 9:34 AM Heiher <r@hev.cc> wrote:

> On Tue, Feb 14, 2017 at 3:29 AM, Vladimir 'phcoder' Serbinenko
> <phcoder@gmail.com> wrote:
> >
> >
> > On Mon, 13 Feb 2017, 20:05 Andrei Borzenkov <arvidjaar@gmail.com> wrote=
:
> >>
> >> 13.02.2017 18:57, wangr@lemote.com =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> >> > From: Heiher <r@hev.cc>
> >> >
> >>
> >> Before going in more depth for review, could you give more details whi=
ch
> >> platforms are using it, what ABI is targeted (n64? something else?) Is
> >> MIPS going to be included in official UEFI spec?
> >
> > Also it seems that it targets yeeloong's and fuloong's we already
> support.
> > I'd like a good justification for this port over existing ones as it wi=
ll
> > surely need maintenance, so we need a benefit to justify maintenance.
>
> The yeeloong and fuloong are based on Loongson-2 cpu platforms, They have
> been discontinued. In future, The new products will switch to full
> 64-bit softwares
> (from firmware to operating system).
>
> The exist mips port is mips o32 ABI and for non UEFI platforms in
> GRUB, This port is
> for MIPS n64 ABI and UEFI platform. I think using a new cpu type
> mips64 is better.
> The code is clear for maintenance. ;)
>
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> --
> Best regards!
> Heiher
> http://hev.cc
>

--001a11c0b362ea99150549857b75
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello,<br></div><span>
</span><div><br></div><div>What do you think about this patch set? thanks!<=
/div><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, Feb 14, 2017, =
9:34 AM Heiher &lt;r@hev.cc&gt; wrote:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1=
ex">On Tue, Feb 14, 2017 at 3:29 AM, Vladimir &#39;phcoder&#39; Serbinenko<=
br class=3D"gmail_msg">
&lt;<a href=3D"mailto:phcoder@gmail.com" class=3D"gmail_msg" target=3D"_bla=
nk">phcoder@gmail.com</a>&gt; wrote:<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
&gt; On Mon, 13 Feb 2017, 20:05 Andrei Borzenkov &lt;<a href=3D"mailto:arvi=
djaar@gmail.com" class=3D"gmail_msg" target=3D"_blank">arvidjaar@gmail.com<=
/a>&gt; wrote:<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; 13.02.2017 18:57, <a href=3D"mailto:wangr@lemote.com" class=3D"gma=
il_msg" target=3D"_blank">wangr@lemote.com</a> =D0=BF=D0=B8=D1=88=D0=B5=D1=
=82:<br class=3D"gmail_msg">
&gt;&gt; &gt; From: Heiher &lt;r@hev.cc&gt;<br class=3D"gmail_msg">
&gt;&gt; &gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; Before going in more depth for review, could you give more details=
 which<br class=3D"gmail_msg">
&gt;&gt; platforms are using it, what ABI is targeted (n64? something else?=
) Is<br class=3D"gmail_msg">
&gt;&gt; MIPS going to be included in official UEFI spec?<br class=3D"gmail=
_msg">
&gt;<br class=3D"gmail_msg">
&gt; Also it seems that it targets yeeloong&#39;s and fuloong&#39;s we alre=
ady support.<br class=3D"gmail_msg">
&gt; I&#39;d like a good justification for this port over existing ones as =
it will<br class=3D"gmail_msg">
&gt; surely need maintenance, so we need a benefit to justify maintenance.<=
br class=3D"gmail_msg">
<br class=3D"gmail_msg">
The yeeloong and fuloong are based on Loongson-2 cpu platforms, They have<b=
r class=3D"gmail_msg">
been discontinued. In future, The new products will switch to full<br class=
=3D"gmail_msg">
64-bit softwares<br class=3D"gmail_msg">
(from firmware to operating system).<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
The exist mips port is mips o32 ABI and for non UEFI platforms in<br class=
=3D"gmail_msg">
GRUB, This port is<br class=3D"gmail_msg">
for MIPS n64 ABI and UEFI platform. I think using a new cpu type<br class=
=3D"gmail_msg">
mips64 is better.<br class=3D"gmail_msg">
The code is clear for maintenance. ;)<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt;<br class=3D"gmail_msg">
&gt;&gt; _______________________________________________<br class=3D"gmail_=
msg">
&gt;&gt; Grub-devel mailing list<br class=3D"gmail_msg">
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=
=3D"_blank">Grub-devel@gnu.org</a><br class=3D"gmail_msg">
&gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=
=3D"noreferrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org=
/mailman/listinfo/grub-devel</a><br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
--<br class=3D"gmail_msg">
Best regards!<br class=3D"gmail_msg">
Heiher<br class=3D"gmail_msg">
<a href=3D"http://hev.cc" rel=3D"noreferrer" class=3D"gmail_msg" target=3D"=
_blank">http://hev.cc</a><br class=3D"gmail_msg">
</blockquote></div>

--001a11c0b362ea99150549857b75--

