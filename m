Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dUdYl-0005Nq-DM
	for mharc-grub-devel@gnu.org; Mon, 10 Jul 2017 14:37:27 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60172)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rafaelrodrigues.machado@gmail.com>)
	id 1dUdYj-0005M7-2n
	for Grub-devel@gnu.org; Mon, 10 Jul 2017 14:37:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rafaelrodrigues.machado@gmail.com>)
	id 1dUdYe-00061q-39
	for Grub-devel@gnu.org; Mon, 10 Jul 2017 14:37:25 -0400
Received: from mail-ua0-f178.google.com ([209.85.217.178]:35169)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <rafaelrodrigues.machado@gmail.com>)
	id 1dUdYd-0005nD-U9
	for Grub-devel@gnu.org; Mon, 10 Jul 2017 14:37:20 -0400
Received: by mail-ua0-f178.google.com with SMTP id j53so59911481uaa.2
	for <Grub-devel@gnu.org>; Mon, 10 Jul 2017 11:36:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:from:date:message-id:subject:to;
	bh=bNHI8Z7ck2FIX4uvUq0hObzNmqUstpLl913Xfd6hsds=;
	b=OERTfeWVTBVfsRaAo8grcNmMmgguYrbpoaQMpYzB84B6zSCE/+lSQi98aXfr53G7p+
	tWOtxgrHIx8Qm4tzV4a7MA4dt7ib+BIqQxcHN0HL6WkUDNB1vQYajLBTa0IZhHa6lpT9
	2T2ByBvG+k1tcRyJMgkYiPAlHjTQPN81EBVZVPBeFHpDtq2gxnS52BWogZi2+ZTBRUBt
	CsHfkJK9tkeGT1TN6pnGYoUeGqTo8g8soRSo1Svs9gLFo1UOu7vejF7LbjHQgXolKmIX
	i2dd148G9jNx4h+9aH1lue5zhTc7yCUttDFrqy5lVLBPmM5H/YdUhJUr3C2Eo4SFGqlN
	FXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=bNHI8Z7ck2FIX4uvUq0hObzNmqUstpLl913Xfd6hsds=;
	b=W5SOV7JWcJZfpXNA3MPiBPB5mmtqw+7NhFZ4FyEgWUZZ5Jqzeae+11EV7sjswJIjoz
	uE/zobBcSgbodVX2Hp3Y/5poV95Yq9kb96Y/FEZIKHwNmwOiD9Z740z/VekAHkCaJvQg
	9KgLjIxjVLGffTkEmz/lqOZugmwTI9cq7oYW6DQykHsKphLmrtAqFsGoTb/z2MiZ3JB6
	GreRv8tteiwjryKF+9SXfVuQqIVWvX8dS3gOC3PfObBchdyMlWp3hZdNzRz32n8vRWqN
	glJ7rXkVAnMG5mhQ8+9ILGHl6KRcMG+jHeWAIzNr5u0+F/tfLfSYePfxwRM6L5lN78+z
	j68g==
X-Gm-Message-State: AIVw110OydqBrz7S+dYTPmkttbKjrRCHMnyh2y9fL/QR2TNg99rnvaC6
	80zDcDWceeNsGy9v0+w8W8KPj7Toig==
X-Received: by 10.176.92.103 with SMTP id a39mr7790907uag.88.1499711756356;
	Mon, 10 Jul 2017 11:35:56 -0700 (PDT)
MIME-Version: 1.0
From: Rafael Machado <rafaelrodrigues.machado@gmail.com>
Date: Mon, 10 Jul 2017 18:35:45 +0000
Message-ID: <CACgnt78wCzNMW-Qr57jvBRnhzwMi+0DthkJF-+NKVH=-XiBb5g@mail.gmail.com>
Subject: Decrypt AES(rijndael) file
To: Grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="f403043eebd080d08d0553fadaaa"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.178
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
X-List-Received-Date: Mon, 10 Jul 2017 18:37:26 -0000

--f403043eebd080d08d0553fadaaa
Content-Type: text/plain; charset="UTF-8"

Hi everyone

I need to find a way to decrypt a file at grub, and this file is encrypted
as AES256 (rijndael).

As far as I could check at grub source code, there is a lib
(lib/libgcrypt-grub/cipher/rijndael.c), that implements this algorithm, for
encryption and decryption.

Is there any existing command that I could do this decryption? (I tried but
didn't find anything like this. Just partitions decryption seems to be
supported, not files decryption.)

I was able to compile grub and insmod the gcry_rijndael.mod, but was not
able to do anything with this mod (command). Is there any dependence this
mod need to have installed to make something?

Thanks and Regards
Rafael Machado

--f403043eebd080d08d0553fadaaa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi everyone<div><br></div><div>I need to find a way to dec=
rypt a file at grub, and this file is encrypted as AES256 (rijndael).</div>=
<div><br></div><div>As far as I could check at grub source code, there is a=
 lib (lib/libgcrypt-grub/cipher/rijndael.c), that implements this algorithm=
, for encryption and decryption.</div><div><br></div><div>Is there any exis=
ting command that I could do this decryption? (I tried but didn&#39;t find =
anything like this. Just partitions decryption seems to be supported, not f=
iles decryption.)</div><div><br></div><div>I was able to compile grub and i=
nsmod the gcry_rijndael.mod, but was not able to do anything with this mod =
(command). Is there any dependence this mod need to have installed to make =
something?</div><div><br></div><div>Thanks and Regards</div><div>Rafael Mac=
hado</div></div>

--f403043eebd080d08d0553fadaaa--

