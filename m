Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OoErU-0001MW-1h
	for mharc-grub-devel@gnu.org; Wed, 25 Aug 2010 08:13:48 -0400
Received: from [140.186.70.92] (port=40278 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OoErQ-0001ME-UT
	for grub-devel@gnu.org; Wed, 25 Aug 2010 08:13:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OoErP-0001WD-QQ
	for grub-devel@gnu.org; Wed, 25 Aug 2010 08:13:44 -0400
Received: from mail-ww0-f49.google.com ([74.125.82.49]:57546)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OoErP-0001W1-IZ
	for grub-devel@gnu.org; Wed, 25 Aug 2010 08:13:43 -0400
Received: by wwj40 with SMTP id 40so779881wwj.30
	for <grub-devel@gnu.org>; Wed, 25 Aug 2010 05:13:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type
	:content-transfer-encoding;
	bh=OLNJkhMKqVb7N+Q9ckPyaYwV9kZFugEKFyncTtWbjCM=;
	b=ltnMC4zN1lkgEY2DBrOi1Iwv0tMyoYA3CJOOcWAEv27l7PHmUlge8cGF24cpmg5UR/
	48aIX80E4Du8BQMMT6StE6IeYw4MSckPCYU/Tf95eoacdc2FOTKqhSK2fvcXF2cY6gCr
	Hia6Ex31+y66LeRnzoGRubthx3c455yJgPEcU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type:content-transfer-encoding;
	b=bB1YjynODMCqUte95w/z6ALo2QNR/n7PTlooL2AImjzV7MuJmywEfQYp9ewPU3zt7o
	Od5SoSEzpTsRgizbOkpawE49yXweE8Rqqm68qazGF0cJnOVF2v76IU7XTkXEF5yPOFbQ
	sm8XXkbmt1G+lzglrR4roh9TdYzJqBB5sqcvI=
Received: by 10.227.138.6 with SMTP id y6mr7148898wbt.162.1282738422575; Wed,
	25 Aug 2010 05:13:42 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Wed, 25 Aug 2010 05:13:22 -0700 (PDT)
In-Reply-To: <4C74E602.1060308@gmail.com>
References: <AANLkTin=6G8xiibdnUR9XzZH_v7Pv1p5ADKiUK33zL_m@mail.gmail.com>
	<4C747249.4080205@gmail.com>
	<AANLkTi=ojV6b2ed6_CGvHaCbQrkaz9DR2Kc=J38Wgbzc@mail.gmail.com>
	<4C74E602.1060308@gmail.com>
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Wed, 25 Aug 2010 17:43:22 +0530
Message-ID: <AANLkTingjPUTUSCgkURXR8HDDWQrBVVYn41GQG+EaUt6@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Completely disable graphics support in grub2 x86_64-efi
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 25 Aug 2010 12:13:46 -0000

2010/8/25 Vladimir '=CF=86-coder/phcoder' Serbinenko <phcoder@gmail.com>:
> Were you testing inside qemu? If so then mainline version has used
> video_cirrus module which wasn't propagated into newreloc until I
> resynced it recently

No, I was not testing in qemu or VirtualBox (or any virtual machine).
I tried it in real hardware. My GPU is ATI Mobility Radeon HD 3450
with 256 MB Graphics RAM, 1280x800 native resolution of my Dell Studio
1537 laptop. Should I use newreloc or experimental branch?

Maybe I will try newreloc separately and come back to you.

