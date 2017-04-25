Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1d2szR-0000yw-2p
	for mharc-grub-devel@gnu.org; Tue, 25 Apr 2017 01:26:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58311)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d2szO-0000yl-TB
	for grub-devel@gnu.org; Tue, 25 Apr 2017 01:26:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1d2szO-0000fA-4m
	for grub-devel@gnu.org; Tue, 25 Apr 2017 01:26:14 -0400
Received: from mail-yb0-x22b.google.com ([2607:f8b0:4002:c09::22b]:33742)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1d2szN-0000er-VK
	for grub-devel@gnu.org; Tue, 25 Apr 2017 01:26:14 -0400
Received: by mail-yb0-x22b.google.com with SMTP id 81so65386251ybp.0
	for <grub-devel@gnu.org>; Mon, 24 Apr 2017 22:26:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=CUMYVnio0iCxzFitO6gK+gngNeo5ZX3+kBrP+rAvb0Q=;
	b=QiCc7KrmS3k68jMqs6BZ/RvszTm+N1TIM8v87EwQSZ7xlpY5SpFQFApSSF5q4TZidH
	4OkBAnJJgSs2P/O3/tDGbuqIeJthZM+ud0yVLLKmIgHTAA1mTdOPShWQphTd61auTbhA
	AIWAVEfSlKb2caXfBpdEJX7csI30nCzLIdtFZJUR1kn3ZitdRzwqfTqnhAthUd990tkO
	Wl+PYHnDSCMq5z+vX72rGQhsiSEXcM7plIP4cBM/VZ4e1jv4eaVPKkP2ebtVjE8m0ghM
	ri2AS0ykvXZl2C+RfOafp4FgxBRLicG/13quwnFEFltEhuxsa3wZ5EkHw+TTqetvKjGa
	nPrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=CUMYVnio0iCxzFitO6gK+gngNeo5ZX3+kBrP+rAvb0Q=;
	b=P2jRxXHXocCzUdRJlqr1iVGLLV9t8Eo9MPjc2xl0ta3rZh0ttMexwNgcS3QD/W2eQL
	B57BG+WCbmbXQMGOKiuac7b6hPWOSJx8D+ePCWVTATM/k55mntWmw9aiI2/SUuNRK4EY
	nAte1kEk2pLwsAVy8o8xkVGoaGcP+90c/ybx4eWandA9XxoJYOzuX38dxo6rqMLVDBQg
	R2jDu7Mn2+aaydVNH+IH1Z9hduXy5qr9vgwVtHkQpChw3RxEM1fRS51sJk39kRal6vZS
	Mgb8gUw7QaZFnsqdKly+KVXbQwInpM6ez2SQYNVE3+hb1aeLWdjU37HTC8lw1Iig32YI
	KbAQ==
X-Gm-Message-State: AN3rC/4pAk33YZPaJfssJblioU0maBqk0c/YQRLrQo4GYCTcYWQbtLwe
	qTvUVJIb0RIr0XuuDooIS5bpSVHPkA==
X-Received: by 10.37.164.3 with SMTP id f3mr7675902ybi.182.1493097973103; Mon,
	24 Apr 2017 22:26:13 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 25 Apr 2017 05:26:02 +0000
Message-ID: <CAEaD8JM464KJ7CUM5hbJtbJEOcvd0q-DNX_W9deE4prhjDoy-A@mail.gmail.com>
Subject: Re: [coreboot] RFC: Changing CBMEM console to run as a persistent
	ring-buffer
To: jwerner@chromium.org, The development of GRUB 2 <grub-devel@gnu.org>, 
	coreboot <coreboot@coreboot.org>
Content-Type: multipart/alternative; boundary=f403045c665e4d408e054df6f6a7
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c09::22b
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
X-List-Received-Date: Tue, 25 Apr 2017 05:26:15 -0000

--f403045c665e4d408e054df6f6a7
Content-Type: text/plain; charset=UTF-8

I'm very concerned with compatibility. You can't guarantee that coreboot
and payload match. And in case of mismatch you get a memory corruption that
is very hard to trace. Can we please change signature of cbmem entry?

You mentioned having trouble building GRUB. Can you detail those?
What do you mean by not having hardware supported by grub-coreboot?
Grub-coreboot should work on all coreboot-supported boards.

--f403045c665e4d408e054df6f6a7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<span>I&#39;m very concerned with compatibility. You can&#39;t guarantee th=
at coreboot and payload match. And in case of mismatch you get a memory cor=
ruption that is very hard to trace. Can we please change signature of cbmem=
 entry?</span><div><br></div><div>You mentioned having trouble building GRU=
B. Can you detail those?</div><div>What do you mean by not having hardware =
supported by grub-coreboot? Grub-coreboot should work on all coreboot-suppo=
rted boards.</div>

--f403045c665e4d408e054df6f6a7--

