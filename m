Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVpvH-0006KL-4H
	for mharc-grub-devel@gnu.org; Mon, 23 Jan 2017 20:29:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33893)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVpvF-0006KE-0g
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:29:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1cVpvE-0005ul-3A
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:29:21 -0500
Received: from mail-ua0-x22e.google.com ([2607:f8b0:400c:c08::22e]:32987)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1cVpvD-0005tu-W0
	for grub-devel@gnu.org; Mon, 23 Jan 2017 20:29:20 -0500
Received: by mail-ua0-x22e.google.com with SMTP id i68so123573060uad.0
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 17:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=wH9+fzLO1B5V/sNgB+awuG3tYe0/7gi6O+SGKQxc9LQ=;
	b=lKbf9QRRr/7Epf+28ZjsbcHN5/zJ+8VSYkQqE9ci7/d3trE7ZzxX7PEoIxdq1Ly9gj
	TdlX7+NreWgd2BH49apjis8PQkY/5Kc3SB+MKvxCuiHEHHmmbMg7l7cg9G6Rj4bDufsT
	1H8Zp0U470rPvmu8hFbcd/jDKLbrUOn/7PjDsPPiszTLVP9CwFDnA2cSP1YDMraot0F2
	kzLv0S7HNlGqi55ahXApWTnxGoOpKXkV9TvyedMOTbdpFnRZmqwTWmK3QU9BRQg7uJPm
	Jztxa/WfR1HtHdOwle03xt1qHzqLQsWgfUdzyfmYFw32O0oXhIMhQTGrWeB2drroYfYC
	rwbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=wH9+fzLO1B5V/sNgB+awuG3tYe0/7gi6O+SGKQxc9LQ=;
	b=ggPpsZR0l8t5cScZaU5tJFFiUarV7vtEHWPvfH0IZNTtLZ8138V3ZaHa4EuFZil9tm
	BPoFhZT9QDnQM/nA+SPiLMZk9zB/6iKFV3sVJN3F763dDMcJ2WgqZi/7SIRUz81ufUvA
	0VtcP87BUlXDX8mjzpanhCNC5zFv6NbXFjjv79cKTY0ZMGRIC1XNTsfHSb/E7up++27D
	+i4fsFWMUAJhBe10kD89+NNiwoGM5jJ/CmVD2CYImnevhVRBk6CvAbGzKxvitTmeEIMn
	LcFWLnQgPrvS2+dpINQ722Pm4wttluxZYMpFJUiT9msiWoMFsOJg5mlTP6CmX2eQdky5
	Fm1g==
X-Gm-Message-State: AIkVDXJ6ow4/9MekaNq0FA8NM1XuWarwqzviUGeWolUZEXbBFg9O8Jz3AMRK+bY5A6SGNUsVNL67zMvlvtTIZg==
X-Received: by 10.176.1.79 with SMTP id 73mr16347395uak.170.1485221357759;
	Mon, 23 Jan 2017 17:29:17 -0800 (PST)
MIME-Version: 1.0
References: <20170124003828.24762-1-mjg59@coreos.com>
In-Reply-To: <20170124003828.24762-1-mjg59@coreos.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 24 Jan 2017 01:29:07 +0000
Message-ID: <CAEaD8JOvBOos-tQWjF8XBuQnyA2O3rXdRfdT2QDYdwR4L+H-rw@mail.gmail.com>
Subject: Re: Support for TPM measurements on UEFI systems
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1141482c71340c0546cd0b78
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c08::22e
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
X-List-Received-Date: Tue, 24 Jan 2017 01:29:22 -0000

--001a1141482c71340c0546cd0b78
Content-Type: text/plain; charset=UTF-8

For policy reasons we can't put any TPM code into GNU project. Can we use
verifiers framework for this rather than custom hooks? This would allow
your code to be a single module that can be put into a separate repo rather
than a complex patch set. Verifiers framework is in separate branch
verifiers. I didn't look into details of patches. This has to be postponed
after release

On Tue, 24 Jan 2017, 03:39 Matthew Garrett <mjg59@coreos.com> wrote:

This patchset adds support for measuring components of grub and what it's
loading into the TPM. It supports both TPM 1.2 and 2.0 devices via the
standard UEFI protocols.


_______________________________________________
Grub-devel mailing list
Grub-devel@gnu.org
https://lists.gnu.org/mailman/listinfo/grub-devel

--001a1141482c71340c0546cd0b78
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<span>For policy reasons we can&#39;t put any TPM code into GNU project. Ca=
n we use verifiers framework for this rather than custom hooks? This would =
allow your code to be a single module that can be put into a separate repo =
rather than a complex patch set. Verifiers framework is in separate branch =
verifiers. I didn&#39;t look into details of patches. This has to be postpo=
ned after release</span><br class=3D"gmail_msg"><br class=3D"gmail_msg"><di=
v class=3D"gmail_quote gmail_msg"><div dir=3D"ltr" class=3D"gmail_msg">On T=
ue, 24 Jan 2017, 03:39 Matthew Garrett &lt;<a href=3D"mailto:mjg59@coreos.c=
om" class=3D"gmail_msg" target=3D"_blank">mjg59@coreos.com</a>&gt; wrote:<b=
r class=3D"gmail_msg"></div><blockquote class=3D"gmail_quote gmail_msg" sty=
le=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">This p=
atchset adds support for measuring components of grub and what it&#39;s<br =
class=3D"gmail_msg">
loading into the TPM. It supports both TPM 1.2 and 2.0 devices via the<br c=
lass=3D"gmail_msg">
standard UEFI protocols.<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
<br class=3D"gmail_msg">
_______________________________________________<br class=3D"gmail_msg">
Grub-devel mailing list<br class=3D"gmail_msg">
<a href=3D"mailto:Grub-devel@gnu.org" class=3D"gmail_msg" target=3D"_blank"=
>Grub-devel@gnu.org</a><br class=3D"gmail_msg">
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" class=3D"gmail_msg" target=3D"_blank">https://lists.gnu.org/mailman/l=
istinfo/grub-devel</a><br class=3D"gmail_msg">
</blockquote></div>

--001a1141482c71340c0546cd0b78--

