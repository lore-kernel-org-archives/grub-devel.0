Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cixXA-0008Fz-4P
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 01:14:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36975)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cixX7-0008Fi-PF
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:14:42 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cixX7-00034w-0o
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:14:41 -0500
Received: from mail-ua0-x235.google.com ([2607:f8b0:400c:c08::235]:33892)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cixX6-00034s-SY
	for grub-devel@gnu.org; Wed, 01 Mar 2017 01:14:40 -0500
Received: by mail-ua0-x235.google.com with SMTP id f54so35019227uaa.1
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 22:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to; 
	bh=/3ZLxWrVJtyoj0KLVXSsGg/RjGqSspXiQbKwtrJJA6Y=;
	b=CgjU94n5KsqbltcAPilmoqJFVbpuvy9XjkdirKPjN/hlrS2kq6k316noZJSCBL10x3
	3kDuTX70vHsuYUd1vYqUarWnT0k9mkDgcupv/5wm/iUE96nH+/LcnUdPCSAZXusSLQ7u
	BYQszZzy9Ii25nCzMu/iArLZN9SOHRBT7zZvCu39J1vIbB8AGY3SCa/++D/+X2zdR83B
	6By2iwxvsDKuamLUyechujVqjdJR9qri7hshP2WCYVAEwZ4yZkR8f8MGCoKQmrm3QrgL
	M4aqQQCd6XCMVeNSd3jrNFKxrwghPSrNnazg/HmLvSPgsPz3r6rhhyLapUW/qmdXSUL+
	DryA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to;
	bh=/3ZLxWrVJtyoj0KLVXSsGg/RjGqSspXiQbKwtrJJA6Y=;
	b=CBHtUZbc8X+Lvok6Ooz7SPuSDF+rhdNVwMo1dGBpCbhO1ck4orxrB67uRQRWhhWko2
	15cfMkvMDeDzKoJE2d/as9GQNG9pG3cerA8z1jWO73SY4dhk6UNW210c4XkzXOZ/BRVH
	ZuCVgqveFsAI+QNwvkfWLIjvOeZZYruUm7ZHEzlW0h9QY9ON1MmQm1Nod0O91Sz/ShUf
	hvosm7ecPb4roz6XkmwCOMCuvGsv09USxoha6mpJGwpHzkuiLCwDKz1jsVjWzIysPPiI
	lFnSeKPps+A4eDErAxO1EsQLzA3B2KNQdxjnRFTNfdqSmF6x8a7hwmrOGwWSPPqYNd78
	0k/w==
X-Gm-Message-State: AMke39nHQONRhcqLNdNtT5DOGvTEmhmHyYtGvuJW4KBZmBigu3KTuw9ibwdvHF75twToVtXyPHs3ZrfmHG4E5Q==
X-Received: by 10.159.39.167 with SMTP id b36mr3126371uab.86.1488348880193;
	Tue, 28 Feb 2017 22:14:40 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Tue, 28 Feb 2017 22:14:39 -0800 (PST)
In-Reply-To: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
References: <CAOifn+3gTwnp_u5Z_5DLcEX=XwWo6c_tC8GgzzvQvnYEqHsSBg@mail.gmail.com>
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 11:44:39 +0530
Message-ID: <CAOifn+281=_+w9cvyU2ztEp=ix_o44aCG7RPuNuKsnAoVFNv+g@mail.gmail.com>
Subject: Fwd: USB3.0 XHCI support on GRUB2
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=94eb2c123ca44e51230549a53a55
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::235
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
X-List-Received-Date: Wed, 01 Mar 2017 06:14:42 -0000

--94eb2c123ca44e51230549a53a55
Content-Type: text/plain; charset=UTF-8

Hi Experts,

Is there any development on XHCI support on GRUB2? New Intel boards (e.g.
Apollo Lake) has only XHCI controller so none my USB device (keyboarrd,
mass storage) works on GRUB2 on this board.

If there is any work going on, I can help with testing/development but
don't know where to start from scratch.

Looking forward to your help.

--94eb2c123ca44e51230549a53a55
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"ltr">Hi Experts,<di=
v><br></div><div>Is there any development on XHCI support on GRUB2? New Int=
el boards (e.g. Apollo Lake) has only XHCI controller so none my USB device=
 (keyboarrd, mass storage) works on GRUB2 on this board.</div><div><br></di=
v><div>If there is any work going on, I can help with testing/development b=
ut don&#39;t know where to start from scratch.=C2=A0</div><div><br></div><d=
iv>Looking forward to your help.</div></div>
</div><br></div>

--94eb2c123ca44e51230549a53a55--

