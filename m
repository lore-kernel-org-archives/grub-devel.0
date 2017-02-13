Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cdMK8-0005u7-DC
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2017 14:30:08 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37956)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cdMK5-0005sf-HG
	for grub-devel@gnu.org; Mon, 13 Feb 2017 14:30:06 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cdMK3-0007m0-Rd
	for grub-devel@gnu.org; Mon, 13 Feb 2017 14:30:05 -0500
Received: from mail-ua0-x241.google.com ([2607:f8b0:400c:c08::241]:32830)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cdMK3-0007ko-NJ
	for grub-devel@gnu.org; Mon, 13 Feb 2017 14:30:03 -0500
Received: by mail-ua0-x241.google.com with SMTP id d5so9413238uag.0
	for <grub-devel@gnu.org>; Mon, 13 Feb 2017 11:30:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=EOAx7mlCArjhFdk1LBVyHmOECYgx5k8Iu2PZYSkNhKc=;
	b=CnsKIWG/yMzqTLQ9W1Vhu8SoFOcXyh81VMdp+RIFt3xiDG0cAiTTABHjk3MGZm+uns
	GPSqk/2b9xA6Ytz57Gy+xq5T6iEQro+rjWvjZWFwRddlr9UsFjPwJLdIHOD+yquDnxI/
	UGv4nw7Fx9PAzQ9ZZeyNOgUEQUC1qzkFJUCRguHgFq46jB9yjz+sFYEK4yDTgTRPFW78
	pVUS8tl0Hy2qWKvXXM6JZVdctrC4g+pchfu9co8x3fm9n5JEIC8FqG0A6+5buxJl6Cx9
	nPO9IVYABxYGGWBYCM18Zh3Wrkam3bCsp30ioVccYiC5vnlEI64nKRLp2MeSF7ViMYTL
	K9fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=EOAx7mlCArjhFdk1LBVyHmOECYgx5k8Iu2PZYSkNhKc=;
	b=tb0QeyxCy+gw97hoUyqcbbPQMj0ZNGlvxvpr17ovQISGYrwCSvbS6gb6aC5XeUJff7
	ye5737hH7n9qlZLoUfggm9Ec2TbCNeGiBfR9vI5U+Cx600eNO7+jbO3QZwxYH3a4eFtS
	bN5DEAioCU9jXDT/ZJi14TIoi18jP/0ROK/np7G8/1ILAZhCC1MxMepmsF9mVk5s5x38
	DOBUOBkdZNgbkMXsiagMg0g6+y2lIQ8DcHpX13/PTnxx58tYn+ykui95GqmUI4+epyCi
	zAOFkSJ8nMLJbh09IayrO5KqhKFnhvQwEFwnURnq8bgnbXFuVH8a6kBHmb2asl2BZcJw
	+AuA==
X-Gm-Message-State: AMke39kr3gjKkaUZD254vc8N3LMgZ58ksw7Q+z9JM9opOqQzjhftHD6IxpYi7uGeAbP+f07Q333160aAV71D0Q==
X-Received: by 10.159.37.71 with SMTP id 65mr10299747uaz.134.1487014201361;
	Mon, 13 Feb 2017 11:30:01 -0800 (PST)
MIME-Version: 1.0
References: <20170213155750.25852-1-wangr@lemote.com>
	<ec2de9f4-a1dc-103c-6408-a564799427d9@gmail.com>
In-Reply-To: <ec2de9f4-a1dc-103c-6408-a564799427d9@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 13 Feb 2017 19:29:50 +0000
Message-ID: <CAEaD8JPMEEQrNAKZ5iPzO_EtTW7VU7J7rUBQXh9dGWYMRdK8hg@mail.gmail.com>
Subject: Re: [PATCH v2] mips64: Add support for 64-bit MIPS.
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Heiher <r@hev.cc>
Content-Type: multipart/alternative; boundary=94eb2c12308a3f8ba005486e7931
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::241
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
X-List-Received-Date: Mon, 13 Feb 2017 19:30:06 -0000

--94eb2c12308a3f8ba005486e7931
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Mon, 13 Feb 2017, 20:05 Andrei Borzenkov <arvidjaar@gmail.com> wrote:

> 13.02.2017 18:57, wangr@lemote.com =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > From: Heiher <r@hev.cc>
> >
>
> Before going in more depth for review, could you give more details which
> platforms are using it, what ABI is targeted (n64? something else?) Is
> MIPS going to be included in official UEFI spec?
>
Also it seems that it targets yeeloong's and fuloong's we already support.
I'd like a good justification for this port over existing ones as it will
surely need maintenance, so we need a benefit to justify maintenance.

>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c12308a3f8ba005486e7931
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Mon, 13 Feb 2017, 20=
:05 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@g=
mail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">13.02.2017 =
18:57, <a href=3D"mailto:wangr@lemote.com" class=3D"gmail_msg" target=3D"_b=
lank">wangr@lemote.com</a> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br class=3D"gmai=
l_msg">
&gt; From: Heiher &lt;r@hev.cc&gt;<br class=3D"gmail_msg">
&gt;<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
Before going in more depth for review, could you give more details which<br=
 class=3D"gmail_msg">
platforms are using it, what ABI is targeted (n64? something else?) Is<br c=
lass=3D"gmail_msg">
MIPS going to be included in official UEFI spec?<br class=3D"gmail_msg"></b=
lockquote></div><div>Also it seems that it targets yeeloong&#39;s and fuloo=
ng&#39;s we already support. I&#39;d like a good justification for this por=
t over existing ones as it will surely need maintenance, so we need a benef=
it to justify maintenance.</div><div class=3D"gmail_quote"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;pad=
ding-left:1ex">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--94eb2c12308a3f8ba005486e7931--

