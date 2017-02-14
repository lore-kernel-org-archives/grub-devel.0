Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cdRqk-0006rH-Kd
	for mharc-grub-devel@gnu.org; Mon, 13 Feb 2017 20:24:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48654)
	by lists.gnu.org with esmtp (Exim 4.71) (envelope-from <r@hev.cc>)
	id 1cdRqi-0006rB-QC
	for grub-devel@gnu.org; Mon, 13 Feb 2017 20:24:10 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <r@hev.cc>) id 1cdRqe-0003lP-Oh
	for grub-devel@gnu.org; Mon, 13 Feb 2017 20:24:08 -0500
Received: from mail-ot0-x244.google.com ([2607:f8b0:4003:c0f::244]:34936)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <r@hev.cc>) id 1cdRqe-0003jH-Hz
	for grub-devel@gnu.org; Mon, 13 Feb 2017 20:24:04 -0500
Received: by mail-ot0-x244.google.com with SMTP id 65so14375157otq.2
	for <grub-devel@gnu.org>; Mon, 13 Feb 2017 17:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hev-cc.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=pad6QyytYs+589DkNuJxLbSxWy5o23MXxy83mBbSrDo=;
	b=Zm5wzJRaAqO9er1avkNWNBoiYRLPukm9hW9NVmjTsA4h2+ceY0MOFCn7df1nItfFZW
	PAdc2kd0o4lA1WUT416yF625YeK/TF+oFRKqUISetTCECYpKQT2VFs745tYFxQ9ZJLFm
	EShFWit8tYTVXEGH1DmS4H/TtRD2mJCeE0bfCoLwCS/YeOyuD4co29J4+YcbxZPb9Wcx
	BfzVXU3nRZGg9KP9c6+FTjoebJ6aWNGUjndKrydB3ntuNu7M59clzdYmgvc76jlj2Jcs
	yo6vv2247m8JETbwLFTpHnf5MslVLLsbS4gxUVykWLzDULyOt6DuRfTkQpXOvMFKmE9Q
	WYvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:in-reply-to:references:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=pad6QyytYs+589DkNuJxLbSxWy5o23MXxy83mBbSrDo=;
	b=fUYPYjVKRoHqMiwGZsc4PTtJ6Z9ZtXaz2WBdkiuOOfW4/Zoe38Jw9a8JlVLj8sP+J6
	MsmkCyu7Nmp2unXoMV2nEgoLo3Sm5PUQ4Dkg82yGNDOwGAAVoa8dG8s3AbuL59zKuAr5
	giRIb1ZcBPSnV8SyNQfj2qe0FT2+R1pSoUHUfkXAnflE64YgoHUMXqE/3HybXTPTLteK
	aYpGaZ3k3hpoZLv5BdW5dfqheVp8MtyCLAJSFXBuBb4mq+EFnP+7odnz8DJeHMtlBM+O
	eVoQ0bLAw136pbTZ0xKV3El2+i4SUN3fZWRIZGRm3ksSVRny4nriB71obbS9ZrcVXubd
	JP3w==
X-Gm-Message-State: AMke39mQ6INYU67Ez4Gfad3rGGQjbhkaXP9B0YaCEYIpVy+Dn+DLK1Jqsh75UPigsxsmYipo0U4MoEbmuW8wiw==
X-Received: by 10.157.44.152 with SMTP id p24mr513107otb.235.1487035442197;
	Mon, 13 Feb 2017 17:24:02 -0800 (PST)
MIME-Version: 1.0
Received: by 10.157.61.3 with HTTP; Mon, 13 Feb 2017 17:24:01 -0800 (PST)
X-Originating-IP: [198.176.58.11]
In-Reply-To: <ec2de9f4-a1dc-103c-6408-a564799427d9@gmail.com>
References: <20170213155750.25852-1-wangr@lemote.com>
	<ec2de9f4-a1dc-103c-6408-a564799427d9@gmail.com>
From: Heiher <r@hev.cc>
Date: Tue, 14 Feb 2017 09:24:01 +0800
Message-ID: <CAHirt9hmddFOAJ+qPuCQBVM45zZ4JkD1LSY0G5jGa31KbqEyjw@mail.gmail.com>
Subject: Re: [PATCH v2] mips64: Add support for 64-bit MIPS.
To: Andrei Borzenkov <arvidjaar@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c0f::244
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
X-List-Received-Date: Tue, 14 Feb 2017 01:24:10 -0000

On Tue, Feb 14, 2017 at 3:01 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> 13.02.2017 18:57, wangr@lemote.com =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> From: Heiher <r@hev.cc>
>>
>
> Before going in more depth for review, could you give more details which
> platforms are using it, what ABI is targeted (n64? something else?) Is
> MIPS going to be included in official UEFI spec?

Right. This port is used for MIPS64-based UEFI platforms and
Loongson-3's linux boot interface are supported.
The target ABI is standard mips n64, no-abicalls is enabled and
long-jumps is disabled for kernel and modules.

Currently, The MIPS is not included in official UEFI spec, but Lemote
will do it. Looks many MIPS cpus are used
for embedded platforms, so i think they are more use of lightweight
firmware (e.g. u-boot, pmon ...)

The Lemote (http://www.lemote.com) is a MIPS OEM, It is porting UEFI
(EDK) for MIPS-based desktop and
high-performance server.

--=20
Best regards!
Heiher
http://hev.cc

