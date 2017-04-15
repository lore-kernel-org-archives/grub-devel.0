Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1czLwx-0000ow-6X
	for mharc-grub-devel@gnu.org; Sat, 15 Apr 2017 07:33:07 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37639)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1czLwu-0000n0-Bc
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:33:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1czLwr-0008BV-40
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:33:02 -0400
Received: from mail-yw0-x235.google.com ([2607:f8b0:4002:c05::235]:35401)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1czLwq-0008BN-VS
	for grub-devel@gnu.org; Sat, 15 Apr 2017 07:33:01 -0400
Received: by mail-yw0-x235.google.com with SMTP id u70so431796ywe.2
	for <grub-devel@gnu.org>; Sat, 15 Apr 2017 04:33:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=FWwyq6WrNMuws+mtlDiZxU5KU+xCdcDJNhk8huWEl0s=;
	b=cHQxfv/acbkdlaZMms4eZ/xynomhBm4xob+EMohnJs/GsL7K2l+HOVU1JRXlpqb4T1
	O1NwLrXj2+661ycH01tLcS9eTE8ct0EnwztGW5ZjyVybWh5pzF67olWc/sRlcYD/0LE7
	n6JKYUH51+SAeUDe5MpakMu0/knGQW5dcWavfMMHNNfBIcJyxzPpq9n7OcY39hC5plcm
	5BWB+DrkkbnTx2p9bnJUqtrqGryC6c0ppx99JJPH9jh1XwvVDXBbn6Z57F4Dynqz0DGe
	zAwRBurtmlpGBPGksrQSytPU+1TqCrVdbH8AKeQRqfPZlhEC8bMsTXdlPYrlv+702i63
	MWlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=FWwyq6WrNMuws+mtlDiZxU5KU+xCdcDJNhk8huWEl0s=;
	b=HfiNrJtAccNeh2I8+eKK/le339Javi9cyNHR413iXjsJESC7G0gl21QZ1nnGfCZ+K1
	BhOvTSVBrexR+mSAC/AvKW5W034s6JNlDPzjVV46c0n2aEJ0F0MW+5y41Ijv9WjJw/9O
	jPAICL2iOxqJS9LEnSDOssA5zkjVwMsK9kt5RJCvOm8lTHNZLxV4FuKSxsxh4vknbvVx
	N7FpjOW/m/NDpXh/IWgAJZOXvquEaETphqTu0V+/ecbOns3+1IxSxdQK4CjMnwsjuZM+
	mhTTr/ZfvOSfN7OQbfm3lPJkyidIjB7j5suxfaKljRuQ9ITvYUHdmcvs1ft/O9SU/YYf
	HV5Q==
X-Gm-Message-State: AN3rC/7jzCrb7Sfslt2n4vUIM7j4LD9u7OUTniOGtiFhSntK5h2SA1Ti
	VGsAgYSmzM2tleYlOcFqM+qhj/tyuB6T
X-Received: by 10.13.229.197 with SMTP id o188mr10259204ywe.48.1492255979996; 
	Sat, 15 Apr 2017 04:32:59 -0700 (PDT)
MIME-Version: 1.0
References: <7x2E7Enw9wkilxMD6FwVNb3TiLsX1pyyVtpr1RneBvfyNYokTJDktwHaa-8emGHsIkpLA2XsTxayMG5w05TDui1cY3TjQhc9os-_4kNbqc0=@protonmail.com>
	<579d86e5-328b-d6a4-be82-7a85d07c408d@gmail.com>
	<1rgXSGE-RNMpBC3hmgI3Wgz-suJglz3d2aMl3lEYOcPsz5t9nOiHqgDGcMsWwY0IRySjwLtEfu4v5w6cAb6DGHWwYbLCPty85gl-lbkMRXs=@protonmail.com>
In-Reply-To: <1rgXSGE-RNMpBC3hmgI3Wgz-suJglz3d2aMl3lEYOcPsz5t9nOiHqgDGcMsWwY0IRySjwLtEfu4v5w6cAb6DGHWwYbLCPty85gl-lbkMRXs=@protonmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 15 Apr 2017 11:32:49 +0000
Message-ID: <CAEaD8JP1Rgm+_3Z6AD2B+vj+2MV9ndjxovijDi5Z+z9SC+A3EQ@mail.gmail.com>
Subject: Re: Support for search by disk id module
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=94eb2c0819fe9a0adc054d32eb4c
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::235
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
X-List-Received-Date: Sat, 15 Apr 2017 11:33:05 -0000

--94eb2c0819fe9a0adc054d32eb4c
Content-Type: text/plain; charset=UTF-8

On Sat, Apr 15, 2017, 21:27 Mat628 <mat628@protonmail.com> wrote:

>
> There is no established standard and this changed over time. GRUB uses
> platform firmware to access devices, so it can only use information
> firmware exports. In general we have no way to query for this information.
>
>
> Would it be considered acceptable to call nativedisk.mod to allow for
> query
> of this information? i.e. instead of hd0 it would ata0 or usb0.
>
No. Nativedisk solves some very specific problems. It's not for general use

> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--94eb2c0819fe9a0adc054d32eb4c
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Sat, Apr 15, 2017, 2=
1:27 Mat628 &lt;<a href=3D"mailto:mat628@protonmail.com">mat628@protonmail.=
com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"marg=
in:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"><div> <br></div>=
<blockquote class=3D"m_2617124919344451394protonmail_quote" type=3D"cite"><=
div> There is no established standard and this changed over time. GRUB uses=
<br></div><div> platform firmware to access devices, so it can only use inf=
ormation<br></div><div> firmware exports. In general we have no way to quer=
y for this information.<br></div><div>  <br></div></blockquote><div>=C2=A0<=
br></div><div>Would it be considered acceptable to call nativedisk.mod to a=
llow for query <br></div><div>of this information? i.e. instead of hd0 it w=
ould ata0 or usb0. <br></div></blockquote></div><div>No. Nativedisk solves =
some very specific problems. It&#39;s not for general use</div><div class=
=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8=
ex;border-left:1px #ccc solid;padding-left:1ex"><div></div>________________=
_______________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--94eb2c0819fe9a0adc054d32eb4c--

