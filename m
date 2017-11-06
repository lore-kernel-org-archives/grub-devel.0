Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1eBic1-0006rW-HR
	for mharc-grub-devel@gnu.org; Mon, 06 Nov 2017 09:42:53 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37706)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ronak3shah1@gmail.com>) id 1eBhDD-0003QS-9s
	for grub-devel@gnu.org; Mon, 06 Nov 2017 08:13:12 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ronak3shah1@gmail.com>) id 1eBhD9-0006Xk-4e
	for grub-devel@gnu.org; Mon, 06 Nov 2017 08:13:11 -0500
Received: from mail-qk0-x233.google.com ([2607:f8b0:400d:c09::233]:48114)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ronak3shah1@gmail.com>)
	id 1eBhD8-0006Wx-Vu
	for grub-devel@gnu.org; Mon, 06 Nov 2017 08:13:07 -0500
Received: by mail-qk0-x233.google.com with SMTP id m189so10807397qke.4
	for <grub-devel@gnu.org>; Mon, 06 Nov 2017 05:13:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=ywEzBf8POs32TxSpZfyIPXatvfRNx1MbMJSFh6fUlBo=;
	b=M6LUau5MA9W1I4+YDOGsxCjt50zQliU3VppX33Wf6E+SdkxHnqKMjMP+4vnol5eKO+
	zvRUzHvSkIFGAG6ZnfRL3fei+C/ueKoGlw1wc4r5WyEEY91lCfomJib6S71JTXQFW2jH
	uMMmbmphhVyUgAAFHAGlVok9ODBgQ8D3JIze0By25GqjQPJuuJUuXzbg8m6Penhh2hkJ
	yzo73VeIqEF86/Tl6RoMYau6p8QUz0lNdS0fLCwgYkfzcXWE6pG2MmDL9CcAhAhrr3/7
	QgiV1ESt3TEBgwPC/yWg+bV1ERFZelJxiYt8HzC8E3JhnyCvUngVBZ7/TCTfepgkhOKu
	8Ppg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=ywEzBf8POs32TxSpZfyIPXatvfRNx1MbMJSFh6fUlBo=;
	b=LcUXVw193EncspWxL7iG8TtI+YcuJ2nC6u2igWvgnEzcqJy9RUUnHTpdihSrPlIDgq
	QmCCin9ahyqqxXVXMoXQUTQIApYumwbYFi+gSy00wXODFj0UqYunYyXXqFahv2fl3qQK
	yG2ggS9eyyCkGvHSlCY7ZlEOXnBl4wHc9KEHWmRH8UFyV5apHSr1CW5AI53DooBSFIUy
	GU/Oq1//HMKNKUlB9jm0hevhn/JgMsUEOFUm9MMwUfnED/F073iHELXGUvy2ICrEuTx7
	LV4d6+6b9dA7zR7Hl1LBKWTiQ6oVsTgcjs6xl6H3ikeypxKytQHrnyI0VoGYWWcdG2zz
	9zCQ==
X-Gm-Message-State: AMCzsaXzsNtgV5goabX3G4ySzxYCgJ/aUaxDWxmY6PwdqmKD87umWzyI
	ACIudWv0B1uWVxs7oSGZVN9EEAiN+1G3UsZm2N3CNw==
X-Google-Smtp-Source: ABhQp+ShKYEmyaHPz/gaCfgNYOHwIHS0VdCJ2NtFwHM7+9fDJTKRATVkK34q3Vul95fZnrlvsFQ5mi8uxYzbSo5+DVk=
X-Received: by 10.55.71.72 with SMTP id u69mr21840278qka.289.1509973985442;
	Mon, 06 Nov 2017 05:13:05 -0800 (PST)
MIME-Version: 1.0
Received: by 10.200.24.249 with HTTP; Mon, 6 Nov 2017 05:13:05 -0800 (PST)
From: Ronak Shah <ronak3shah1@gmail.com>
Date: Mon, 6 Nov 2017 18:43:05 +0530
Message-ID: <CABSPGUxtTMWSH_=4iS97WKDgbxZ+2DxEYauDLBVgjnW=-TUqEw@mail.gmail.com>
Subject: SOURCE CODE
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="001a114a754a05c147055d5037e6"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:400d:c09::233
X-Mailman-Approved-At: Mon, 06 Nov 2017 09:42:52 -0500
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
X-List-Received-Date: Mon, 06 Nov 2017 13:13:12 -0000

--001a114a754a05c147055d5037e6
Content-Type: text/plain; charset="UTF-8"

Hello to the great developers of the most used bootloaders. It's really
great and prestigious writing to you people.
First of all, I would like to thank you guys for the development of GRUB,
which makes our life comfortable(at least for me :D ).
I wanted to have the complete source code of GRUB bootloader.
Can I know if I could get the source code and could you help me with it?
Actually couldn't get the clear picture of what is there in those GitHub
repositories, so wanted to contact you directly.

Thank You

-Ronak Shah
(+91) 9590036801

--001a114a754a05c147055d5037e6
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hello to the great developers of the most used bootloaders=
. It&#39;s really great and prestigious writing to you people.<div>First of=
 all, I would like to thank you guys for the development of GRUB, which mak=
es our life comfortable(at least for me :D ).</div><div>I wanted to have th=
e complete source code of GRUB bootloader.</div><div>Can I know if I could =
get the source code and could you help me with it?</div><div>Actually could=
n&#39;t get the clear picture of what is there in those GitHub repositories=
, so wanted to contact you directly.</div><div><br></div><div>Thank You</di=
v><div><br clear=3D"all"><div><div class=3D"gmail_signature" data-smartmail=
=3D"gmail_signature"><div dir=3D"ltr"><div><div dir=3D"ltr">-Ronak Shah</di=
v><div>(+91) 9590036801</div></div></div></div></div>
</div></div>

--001a114a754a05c147055d5037e6--

