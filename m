Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cj25q-0001lL-9J
	for mharc-grub-devel@gnu.org; Wed, 01 Mar 2017 06:06:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:34310)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cixD7-00081r-Qv
	for grub-devel@gnu.org; Wed, 01 Mar 2017 00:54:02 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gailu96@gmail.com>) id 1cixD7-0006Jd-2F
	for grub-devel@gnu.org; Wed, 01 Mar 2017 00:54:01 -0500
Received: from mail-ua0-x235.google.com ([2607:f8b0:400c:c08::235]:34624)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <gailu96@gmail.com>) id 1cixD6-0006JZ-US
	for grub-devel@gnu.org; Wed, 01 Mar 2017 00:54:01 -0500
Received: by mail-ua0-x235.google.com with SMTP id f54so34818354uaa.1
	for <grub-devel@gnu.org>; Tue, 28 Feb 2017 21:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=QkLaRDfqutU6B6awzJb+g1hU6vQgsYLNEySZncttfA8=;
	b=PUl+ABQCuvmY0kPxtW8K32byG1fZy7hldFMaHd1vCPB8ptXxsgMG26A9iMucoN3qqO
	olSpMdtA2H2Wx/ZrJQQ3Z3aPZV3kf2LLJ0ErBbwNnWirZDyPtMqlTWYeKBuLdNrlKOin
	OE7dk90Z95SaGntpVcfDB0iw+RUyfhU1WBChCbkck0ATeN+5TIXy11nXRw/grDH429a6
	ZJcryNpOk9Ptjzqb3oBe0nRVbtPNGLJrZu7w+lFABGNFKD7N75nQEcQLXZlCLpuRktfk
	RAjKvtJDsPs7ValAouxSApfpN7bshNNgjMMVdk+jW+q9P5kr+UZGNjUniDscQpaNRGWx
	Xs2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=QkLaRDfqutU6B6awzJb+g1hU6vQgsYLNEySZncttfA8=;
	b=DSHYgvn+f9CZt13sx2EyO6NHmjiM90RiHnvhbUvLmoNPsSFEpk3YJWX8tLiOZvXMXF
	Yy9iP4NeqKvc0sCCJ/MCCz33XUzK33v8j3mWHMntHZOLPJ8M4V9K34+KacKEhSAfkfcd
	A4mDvstpIzd1a081gtppvfNsK221GDDni+Yxgj4NiwRLRdlNLZ2LQB2UFcrcMOTnFo1q
	+L6lfGQ/NNeFlBMxwFydddjmp5a2TQgV+hFzPeduGszi75XhPRHImSk+xxK4/Hu28j36
	E/sbSUUIuWhlbo4jdnkVYfcDTljiOXfUlzMDkftfZ71iAqzaqcx9kIeoPc138SXrWpqD
	cCRg==
X-Gm-Message-State: AMke39nBTia7mc5s9SQROimrQOv0yOh/f4CuaaWSZnhIm3tDZ4afI9yIpjrk3R/mIV6MEauZnQicVnxTkakd7A==
X-Received: by 10.176.74.209 with SMTP id t17mr2929001uae.176.1488347640017;
	Tue, 28 Feb 2017 21:54:00 -0800 (PST)
MIME-Version: 1.0
Received: by 10.159.54.240 with HTTP; Tue, 28 Feb 2017 21:53:59 -0800 (PST)
From: Gailu Singh <gailu96@gmail.com>
Date: Wed, 1 Mar 2017 11:23:59 +0530
Message-ID: <CAOifn+0hvLNJvPBW-XRwDKUGNVOpxHKKKYEp4EYjKAKxOYO6Kw@mail.gmail.com>
Subject: 8250 memory mapped UART
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=f403045f83f662b7fd0549a4f01a
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400c:c08::235
X-Mailman-Approved-At: Wed, 01 Mar 2017 06:06:48 -0500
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
X-List-Received-Date: Wed, 01 Mar 2017 05:54:02 -0000

--f403045f83f662b7fd0549a4f01a
Content-Type: text/plain; charset=UTF-8

Hi Experts,

I am using GRUB2 on intel apollo lake board. This board does not have IO
mapped uart instead it has 8250 memory mapped UART.

GRUB2 does not recognize memory mapped uart and gives error ("serial port
COM0 not found). There is a 8250 memory mapped driver available in
coreboot. Is it possible to port that driver to Grub2?

Thanks

--f403045f83f662b7fd0549a4f01a
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Experts,<div><br></div><div>I am using GRUB2 on intel a=
pollo lake board. This board does not have IO mapped uart instead it has 82=
50 memory mapped UART.=C2=A0</div><div><br></div><div>GRUB2 does not recogn=
ize memory mapped uart and gives error (&quot;serial port COM0 not found). =
There is a 8250 memory mapped driver available in coreboot. Is it possible =
to port that driver to Grub2?</div><div><br></div><div>Thanks</div></div>

--f403045f83f662b7fd0549a4f01a--

