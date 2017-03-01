Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj25p-0001hp-3W
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 06:06:49 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33817)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cix9u-0007iQ-Cp
	for grub-devel@gnu.org; Wed, 01 Mar 2017 00:50:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cix9t-00055Q-GW
	for grub-devel@gnu.org; Wed, 01 Mar 2017 00:50:42 -0500
Received: from mail-vk0-x22b.google.com ([2607:f8b0:400c:c05::22b]:32864)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cix9t-00054G-Ao
	for grub-devel@gnu.org; Wed, 01 Mar 2017 00:50:41 -0500
Received: by mail-vk0-x22b.google.com with SMTP id k127so3874596vke.0
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 21:50:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=ncKewupUdIpZT8gnw7OjKnqtfMSgxXQGnGjSbjuRjcQ=;
	b=VddUyIP9zjXWCghDZZYRL2T6udzdJYXpPw9I3hdKv8zMtrvoRLYEcj13qaBMauXG5X
	NY9+zY0AtULPPFq412UA/JMhtL4Dir1urI/XRDXWCrxFa9F+x4H5TYDySZUolTMe2NwB
	FjvTlbRIi1ElmLytpfew4cQ/IjOc8Saf+48eyn7ejhxg77g+t+BEo56F+Yb/pFgj/k69
	yr3MoNhUy7flDxSk+ZzBvSZ/HLTevkEAPJUA/ujJK295YCd7rZjBzFJOs8HrqhVHdRCQ
	KXyBxbN6vWCb4GfAKUxDu+24AX17jHESECDyM6DW3XIhIOBxwDF4GsnIbDnOyYeMzfHg
	hLBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=ncKewupUdIpZT8gnw7OjKnqtfMSgxXQGnGjSbjuRjcQ=;
	b=ErBmkUD1YLuh+iserOFuabTWwoNEKKcSpPrEsORfDhkGPuBUlyRQT1xWcLw2/0qQQ4
	6lNg2J5mvVnevrrk9vyJV+yZHYhvcaZEOKi74f3dqpv8rhuZpUrWJx/mrNnP7pUtWkf/
	7thEkQYM49RQR+NbQ/fAGv3YOeTY8OXp2hQzAnDoPIHaNBBdz5jnRjrZb8aV3Oe6dpv4
	rsTDElu8GXeCK94OkJonAbKaYfNLRzz3fIO3OJjyjo3FacfdLbAYWHaEdZ/pr2aa3NaM
	SlK4qBRel1MMFTjKZD34lMPTwrr6BAHy4fW53iXLWdYbJgfmTgQHG0A/lcghP1yLuvge
	vGAw==
X-Gm-Message-State: AMke39mdkOGvNvSR1RS54Aau56xO5AObBB0GO/BHtsgPPm2AnUW38NbiNk7EsSdRV3U+gFy8qcf9Y/EXivgpow==
X-Received: by 10.31.200.199 with SMTP id y190mr2909142vkf.115.1488347438747; 
	Tue, 28 Feb 2017 21:50:38 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Tue, 28 Feb 2017 21:50:38 -0800 (PST)
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 11:20:38 +0530
Message-ID: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
Subject: USB3.0 XHCI support on GRUB2
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a114d9d4863985b0549a4e43b
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:400c:c05::22b
X-Mailman-Approved-At: Wed, 01 Mar 2017 06:06:47 -0500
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
X-List-Received-Date: Wed, 01 Mar 2017 05:50:43 -0000

--001a114d9d4863985b0549a4e43b
Content-Type: text/plain; charset=UTF-8

Hi Experts,

Is there any development on XHCI support on GRUB2? New Intel boards (e.g.
Apollo Lake) has only XHCI controller so none my USB device (keyboarrd,
mass storage) works on GRUB2 on this board.

If there is any work going on, I can help with testing/development but
don't know where to start from scratch.

Looking forward to your help.

--001a114d9d4863985b0549a4e43b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Experts,<div><br></div><div>Is there any development on=
 XHCI support on GRUB2? New Intel boards (e.g. Apollo Lake) has only XHCI c=
ontroller so none my USB device (keyboarrd, mass storage) works on GRUB2 on=
 this board.</div><div><br></div><div>If there is any work going on, I can =
help with testing/development but don&#39;t know where to start from scratc=
h.=C2=A0</div><div><br></div><div>Looking forward to your help.</div></div>

--001a114d9d4863985b0549a4e43b--

