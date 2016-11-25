Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cAFqn-0000bh-6D
	for mharc-grub-devel@gnu.org; Fri, 25 Nov 2016 07:43:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49781)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cAFqh-0000bF-SL
	for grub-devel@gnu.org; Fri, 25 Nov 2016 07:43:31 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bjorn.forsman@gmail.com>) id 1cAFqe-0007sm-4v
	for grub-devel@gnu.org; Fri, 25 Nov 2016 07:43:27 -0500
Received: from mail-wj0-x231.google.com ([2a00:1450:400c:c01::231]:33181)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <bjorn.forsman@gmail.com>)
	id 1cAFqd-0007sP-UB
	for grub-devel@gnu.org; Fri, 25 Nov 2016 07:43:24 -0500
Received: by mail-wj0-x231.google.com with SMTP id xy5so58062635wjc.0
	for <grub-devel@gnu.org>; Fri, 25 Nov 2016 04:43:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=f0CyjIv1Mlx9Up4xVCrP25IIVf/9PLOxA6cl1eKjn6s=;
	b=hTyvuaCjl+Fu4hr0Hj+PbugulbKuQ3H1ffZ6nHVFbZmZxye/l2NP0y654skYTLmbHB
	wO5ZJslpbeEgBKqwXiqJ2EWnQx+ETzYqUOxb7kxmBqlqwZ0WB7b9Winms4r8gyqd/SLr
	n6RhV3eB484QQ0UZ8vL0o5EMrpOA4ARYZhCAkZlsDs0sccEexJZpR//IJQISDY1JzxiP
	wZ1gDAToYJQIs4tgxWvpHbqLftlo99oTGdHSbN3pfj0u5Hltbh4ICePzp3+Qjbsb/JUO
	g+Dx41C8q2btp9HQYhsR1jnkZ7q2DxDEk143zx5rg8OLuncIWyO2aMCd/sG3r+yhb1zG
	8c7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to
	:content-transfer-encoding;
	bh=f0CyjIv1Mlx9Up4xVCrP25IIVf/9PLOxA6cl1eKjn6s=;
	b=HkjnBhuTXAP4Wl/+cY9YUfho/2bwJV8FxIb6kdGt8bSBomS5aMGj3Oxaq6OMBqpLYq
	xm94sczWnNcp+hf3cIGEntDSXyu+IQ72yYiSt1mONtFoirH1DxcVwBQtl62X4p50wlD4
	GEqByKrklceJUycaLC8lr/aanV/lgHt6GG7eLKIqKVUooOI49ye6e8n8H9bXn7nbW7CT
	FiVpO+pqBAVgLwlMBAELpVoAnlhV4hmBqkVJIzSrsASABRkiq9thRRyyG9oHC1Y67ZYX
	r55VevqQVv6NF7aVU6j71zbopjQtYCTNoaGvIkvHpgpJoatwYFrE1X6sSeybTRHoG6CQ
	RH9A==
X-Gm-Message-State: AKaTC03/y/K+LD8jvs9s0+OIB+mfyJP/SlpsdhQdgjRmNeddPN1vQa639KncSZWeJFiKri7r0dowrJrLMTHGhg==
X-Received: by 10.194.52.74 with SMTP id r10mr7176387wjo.113.1480077802046;
	Fri, 25 Nov 2016 04:43:22 -0800 (PST)
MIME-Version: 1.0
Received: by 10.80.174.155 with HTTP; Fri, 25 Nov 2016 04:43:21 -0800 (PST)
From: =?UTF-8?Q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
Date: Fri, 25 Nov 2016 13:43:21 +0100
Message-ID: <CAEYzJUG9ExzfAqaRCh0RDqSD89t0iJ0YyKKcUB=dZX3kzDXBOQ@mail.gmail.com>
Subject: xHCI driver
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c01::231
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
X-List-Received-Date: Fri, 25 Nov 2016 12:43:32 -0000

Hi GRUB developers,

My name is Bj=C3=B8rn Forsman, first time poster. I've been tasked to make
an xHCI driver for GRUB at my $dayjob. The end goal is to have smart
card (CCID) reader functionality. We already have a working CCID
driver on top of EHCI. I have no prior experience with xHCI (nor EHCI
for that matter), so this is quite the learning experience :-)

I looked in the GRUB mailing list archive and found a couple of old
threads about xHCI[1], but it looks like there has never been an
attempt at writing that driver.

Some questions:

* Is there interest in xHCI driver for GRUB? If so I can post patches
when there is something that works (more or less).

* I see the iPXE project has an xHCI driver. Any thoughts on using
that as a basis? I'm a bit unsure about the licensing, whether iPXE is
GPLv2 *only* or "at your option, any later version". I guess if it's
GPLv2+ it is compatible with GRUB's GPLv3+, or else not. Correct?

Best regards,
Bj=C3=B8rn Forsman

[1]: The "xhci support?" thread from 2012 and "[PATCH]: xHCI/EHCI -
Windows - BIOS bug interaction." from late 2013 which added a quirk
for an Intel controller.

