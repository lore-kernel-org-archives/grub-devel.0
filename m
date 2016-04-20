Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1asoVT-0000E4-3m
	for mharc-grub-devel@gnu.org; Wed, 20 Apr 2016 05:33:11 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <charles@dyfis.net>) id 1ashQv-0001ST-UI
	for grub-devel@gnu.org; Tue, 19 Apr 2016 22:00:02 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <charles@dyfis.net>) id 1ashQu-0000Y8-Mq
	for grub-devel@gnu.org; Tue, 19 Apr 2016 22:00:01 -0400
Received: from mail-io0-x22e.google.com ([2607:f8b0:4001:c06::22e]:36139)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <charles@dyfis.net>) id 1ashQu-0000Y2-AS
	for grub-devel@gnu.org; Tue, 19 Apr 2016 22:00:00 -0400
Received: by mail-io0-x22e.google.com with SMTP id u185so38332267iod.3
	for <grub-devel@gnu.org>; Tue, 19 Apr 2016 18:59:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dyfis.net; s=google;
	h=mime-version:from:date:message-id:subject:to;
	bh=FWTkzAi7d30qcdgvxshaOlfklBfhriukKA9GOhzxNdI=;
	b=x5/lNZBKOLPKPEaDN/U0VeM0PxxUroJKSJe3HoLKdp3huBauv0TWgiS6suTSu4h9YK
	mFQvLedIz7B0ds5SLgfu85zghnSuCABirTWCQqkAvwoG8v18rzpqk39w09T9V/nmaDf+
	5FTDdjRBzoQxeQm3do+3vSugTke99NoDcWPuE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=FWTkzAi7d30qcdgvxshaOlfklBfhriukKA9GOhzxNdI=;
	b=CFN/qW+gwUXilhgMdB7+SASvD5H4yAnvh1s01CLAVZ3qbzFNmau+QhcmsaX9jfqQNo
	d6UyI3TW4fnsfUU93LM2v40lpr7/CfYo0P3k9AIaJwipcuzsWELQDf68/5LCrGSYEGTY
	zWi7oAUAX5r8sygnEZg7mk/10fY8B2iaAkdb58zaljzBiIp3ECe/wnJVR4jKjZk6HRfU
	M5xLDl9UGPPcT5v/FGnlRdg3cAtQAE2WKZJUPV19R2mUFGyOtcVYSGSvCpikMgHp/Dw0
	bLvg8RyeoYOlLc26cqVCuP42RQ3AevoZWkVsC1WvveisllxiAYQE3EZ0CkMAeu/5fbyR
	nKEA==
X-Gm-Message-State: AOPr4FUCBSCLKZUn6kFXeF1Lc56zu4gj5LyLPOhRl/tH0KrWQptV1H7uJsYMuVOsrgpJvUiyzQJHTjx0mPM8iA==
X-Received: by 10.107.10.170 with SMTP id 42mr7299159iok.51.1461117598765;
	Tue, 19 Apr 2016 18:59:58 -0700 (PDT)
MIME-Version: 1.0
From: Charles Duffy <charles@dyfis.net>
Date: Wed, 20 Apr 2016 01:59:48 +0000
Message-ID: <CAEHm_sgTgN8oVPy1VcqvBuginSBXQyQUegSJEq_70-nhDbRe4w@mail.gmail.com>
Subject: verify not supporting all OpenPGP signature packets?
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=001a113f8bee73389b0530e0f382
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::22e
X-Mailman-Approved-At: Wed, 20 Apr 2016 05:33:08 -0400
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
X-List-Received-Date: Wed, 20 Apr 2016 02:00:03 -0000

--001a113f8bee73389b0530e0f382
Content-Type: text/plain; charset=UTF-8

Howdy --

When trying to validate a signature produced by the Go standard-library
OpenPGP implementation, I get the following:

grub> verify_detached /test /test.sig
error: public key 00000000 not found.

GnuPG verifies this same signature successfully. On investigation, there
appear to be two differences, and I haven't yet narrowed down which one is
relevant. Comparing the output of pgpdump between a working signature and a
broken one:

## This works in GnuPG but not GRUB2's verify
New: Signature Packet(tag 2)(284 bytes)
        Ver 4 - new
        Sig type - Signature of a binary document(0x00).
        Pub alg - RSA Encrypt or Sign(pub 1)
        Hash alg - SHA256(hash 8)
        Hashed Sub: signature creation time(sub 2)(4 bytes)
                Time - Tue Apr 19 20:01:19 CDT 2016
        Hashed Sub: issuer key ID(sub 16)(8 bytes)
                Key ID - 0x18C4A5DFD888B456
        Hash left 2 bytes - e8 64
        RSA m^d mod n(2048 bits) - ...
                -> PKCS-1

## This works in both
Old: Signature Packet(tag 2)(284 bytes)
        Ver 4 - new
        Sig type - Signature of a binary document(0x00).
        Pub alg - RSA Encrypt or Sign(pub 1)
        Hash alg - SHA1(hash 2)
        Hashed Sub: signature creation time(sub 2)(4 bytes)
                Time - Tue Apr 19 20:43:04 CDT 2016
        Sub: issuer key ID(sub 16)(8 bytes)
                Key ID - 0xD452F94A220096E4
        Hash left 2 bytes - 43 69
        RSA m^d mod n(2046 bits) - ...
                -> PKCS-1

The visible differences here (other than the hash algorithm, for which both
are known to be supported) are whether the key id subpacket is hashed, and
whether the 0x40 CTB flag is set.

Is there any upstream knowledge here, so I don't go chasing down false
paths?

--001a113f8bee73389b0530e0f382
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Howdy --<div><br></div><div>When trying to validate a sign=
ature produced by the Go standard-library OpenPGP implementation, I get the=
 following:</div><div><br></div><div>grub&gt; verify_detached /test /test.s=
ig</div><div>error: public key 00000000 not found.</div><div><br></div><div=
>GnuPG verifies this same signature successfully. On investigation, there a=
ppear to be two differences, and I haven&#39;t yet narrowed down which one =
is relevant.=C2=A0<span style=3D"line-height:1.5">Comparing the output of p=
gpdump between a working signature and a broken one:</span></div><div><br><=
/div><div>## This works in GnuPG but not GRUB2&#39;s verify</div><div><div>=
New: Signature Packet(tag 2)(284 bytes)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=
=A0 Ver 4 - new</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Sig type - Signature =
of a binary document(0x00).</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Pub alg -=
 RSA Encrypt or Sign(pub 1)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Hash alg =
- SHA256(hash 8)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Hashed Sub: signatur=
e creation time(sub 2)(4 bytes)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 Time - Tue Apr 19 20:01:19 CDT 2016</div><div>=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 Hashed Sub: issuer key ID(sub 16)(8 bytes)</div><d=
iv>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Key ID - 0x18C4A=
5DFD888B456</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Hash left 2 bytes - e8 64=
</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 RSA m^d mod n(2048 bits) - ...</div>=
<div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -&gt; PKCS-1</=
div></div><div><br></div><div>## This works in both</div><div><div>Old: Sig=
nature Packet(tag 2)(284 bytes)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Ver 4=
 - new</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Sig type - Signature of a bina=
ry document(0x00).</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Pub alg - RSA Encr=
ypt or Sign(pub 1)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Hash alg - SHA1(ha=
sh 2)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Hashed Sub: signature creation =
time(sub 2)(4 bytes)</div><div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 Time - Tue Apr 19 20:43:04 CDT 2016</div><div>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 Sub: issuer key ID(sub 16)(8 bytes)</div><div>=C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Key ID - 0xD452F94A220096E4</div>=
<div>=C2=A0 =C2=A0 =C2=A0 =C2=A0 Hash left 2 bytes - 43 69</div><div>=C2=A0=
 =C2=A0 =C2=A0 =C2=A0 RSA m^d mod n(2046 bits) - ...</div><div>=C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 -&gt; PKCS-1</div></div><div>=
<br></div><div>The visible differences here (other than the hash algorithm,=
 for which both are known to be supported) are whether the key id subpacket=
 is hashed, and whether the 0x40 CTB flag is set.</div><div><br></div><div>=
Is there any upstream knowledge here, so I don&#39;t go chasing down false =
paths?</div></div>

--001a113f8bee73389b0530e0f382--

