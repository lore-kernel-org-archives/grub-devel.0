Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cVvDL-000363-EO
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 02:08:23 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:33824)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cVvDJ-00035k-1G
	for grub-devel@gnu.org; Tue, 24 Jan 2017 02:08:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cVvDI-0003mg-Al
	for grub-devel@gnu.org; Tue, 24 Jan 2017 02:08:20 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:35843)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cVvDI-0003jZ-51
	for grub-devel@gnu.org; Tue, 24 Jan 2017 02:08:20 -0500
Received: by mail-wm0-x22e.google.com with SMTP id c85so166531515wmi.1
	for <grub-devel@gnu.org>; Mon, 23 Jan 2017 23:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=b1D9/uuE5Zg+Qc71fW/anTNXUC/NQdXGB7bi9ZFr8WY=;
	b=JtGIX/hxF8oeeG3pjMMavNndebYmfIblj7ez72cHuGaltXhH/uBe9MGSdzziJIxlRa
	IiVXU+Oou6LAVhCaVN67mW/fb71iC1shbExSFlx/EqoMHCtx2ELfF/NJy0sjxqCDR/nw
	jegfpoVY/KLOjQdroihOoEctMV6/dLs4BSQ2RHbZTBkA1QG+NDfDfeAdPJJ90JVpEUZO
	POpnkNYCXUSrm4S3p1keaPjW1KQzmsS1rCMS3vFaL1z8Y+x3ViuScmvs27nVEX4ERw6D
	f5qAunIzHebmN8mNgN54TDskzG2qQNyTyy7zJfTOu0IO/pkpR+pQzPey8AFhjzDSsDVj
	AXYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:content-transfer-encoding;
	bh=b1D9/uuE5Zg+Qc71fW/anTNXUC/NQdXGB7bi9ZFr8WY=;
	b=JqPdegiFp0drF3p/h80pvLXyHj/P1Kra+w1ckF/T7306NU19ru4J1piKhYpn7kFWKK
	I9nxZJUv9/cg6FLMQF8FnZbeCH4cGuSz2cGmRRgYEvmAXdLugjpfKGMi1nARCZWaxwkQ
	SNLhAj9W6r1gPSEq0Z+XVtSzQZD2C1hadS2hkILc3Ds/+bfBWx3pbUOpYQJXs8Z7YgHj
	rj3Yg5HtqfTrGbakUNFRgmFQdb35rbTONcO3n3LzLBB1OM5/o1wD6qE0p2/G0SSnkJBu
	JO/RyXyn0t7yVf3VW4LBzLG3GZzG06DSKLzrouuVHSR8oOYqnt++pDwfHYZtz1dYwJr4
	t7dg==
X-Gm-Message-State: AIkVDXLOke60Xz08pmnWggFTr4l9OFEnp26kRaZHcY/hn+ykfUO+uzNEsYXDVzdOxrxuRfG0pCV5QX4mTGslxw==
X-Received: by 10.28.111.75 with SMTP id k72mr16086186wmc.39.1485241697339;
	Mon, 23 Jan 2017 23:08:17 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.144.77 with HTTP; Mon, 23 Jan 2017 23:08:16 -0800 (PST)
In-Reply-To: <CAEaD8JNtu0fDb8bj8L_ZNfX_b=dsMW48xv6CNBTnQVn=Tpr7wQ@mail.gmail.com>
References: <CAEYzJUFJgPEYTHw5-JWuuJHyyhAJzgDmaPVmF6oBvYgzKpMCog@mail.gmail.com>
	<CAEaD8JNtu0fDb8bj8L_ZNfX_b=dsMW48xv6CNBTnQVn=Tpr7wQ@mail.gmail.com>
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Tue, 24 Jan 2017 08:08:16 +0100
Message-ID: <CAEYzJUHqDD8QuBOoSPZWcC3KUV_3NN_-GWvALB+wrj-Jt=bVbA@mail.gmail.com>
Subject: Re: Why is stdint.h so little used?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22e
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
X-List-Received-Date: Tue, 24 Jan 2017 07:08:22 -0000

On 24 January 2017 at 02:33, Vladimir 'phcoder' Serbinenko
<phcoder@gmail.com> wrote:
> All files in posix_wrap are only for porting code to GRUB with little
> modification. No GRUB-specific code should use it.

That only explains half of it :-)

What is better about writing grub_uint32_t instead of uint32_t? (To me
it looks like a pointless indirection.)

Best regards,
Bj=C3=B8rn Forsman

