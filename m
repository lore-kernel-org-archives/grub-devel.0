Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1g28Br-0004Pp-Ih
	for mharc-grub-devel@gnu.org; Tue, 18 Sep 2018 01:04:47 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58005)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g28Bm-0004PQ-LN
	for grub-devel@gnu.org; Tue, 18 Sep 2018 01:04:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <chris@colorremedies.com>) id 1g286r-0001rD-JG
	for grub-devel@gnu.org; Tue, 18 Sep 2018 00:59:40 -0400
Received: from mail-lj1-x22c.google.com ([2a00:1450:4864:20::22c]:35188)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <chris@colorremedies.com>)
	id 1g286r-0001pQ-37
	for grub-devel@gnu.org; Tue, 18 Sep 2018 00:59:37 -0400
Received: by mail-lj1-x22c.google.com with SMTP id p10-v6so531055ljg.2
	for <grub-devel@gnu.org>; Mon, 17 Sep 2018 21:59:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:sender:from:date:message-id:subject:to;
	bh=4xKA3pE7pHMdaJ51AABZitM4ORdwX5cTlQVMg/qG7No=;
	b=pGJKR/foXprMQeZEsGlwsuF85IG8milzNGUXvxhaE9shIvxvo/euWuoPbABMD1Q9+O
	slDCn2X3SSyPbPNv5/sAVSD/bbOBOooCvu1jvJDh68N7JWhZt8+Nb2S2gWk18g6DDWD8
	xyckXy1Ro87SN/fnEj7Mi+/FbUqk/Kv/lRwxT07X6sI9UMXwx08n2FsCGEIo3FnpDkY4
	Sr+f/quv/aspPqYlyZsGy5Ku7H08M4S+kmPs2R7IgEggB3CDssNCRJkv4mQSJ+Yfb0fG
	d0wac/fl0KIkt1wz82Q6fPPe3qQ1lLUP+gB5tAkKH1fB8VxZh2zPO/3B96Q1sriVXT0L
	qDSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:sender:from:date:message-id:subject
	:to; bh=4xKA3pE7pHMdaJ51AABZitM4ORdwX5cTlQVMg/qG7No=;
	b=hO9v/kihTq2M22yYMgJiALJhuiOD4BYpyYQUf9fm4eOvN+bxbrEUCTjVcxmNOWjcVr
	S0GHUcooB23ToSw4xastnbByIe9jdHEPWmHYGs0V2n0dNLABbZsJcyKEulPmDNTV9L2w
	TfarpX7dDojqLUyyGic0PE4uiKT7A38yujlYFELncU9R6XBBUesNVxmn+PHx85S+S+vZ
	3jU+eu0Dx7MfCwQs7pkI4hh9rz95s91p/2t7byTXZvtiQDm3JI1YdpJ16mrs3fBt6CoF
	vLUFAEPR3sEvsg7V/HPM+x5d7Rh8qW0mqKQJ1ksrMPNyP48EP+l61BVOOBIodUOq/cAH
	hXfw==
X-Gm-Message-State: APzg51CCYK1DK6aXjKNoqQMKjCE2c1sA9HkeooJTlQIvz9zPUWNhn+UC
	LMIHF6QXrRVnTQ3FhsJbQ+Xfzhn1ulaRyD1TwUa4rBxy
X-Google-Smtp-Source: ANB0VdYR2ripBLjHcBrfUd7qltAGBtHPLojlL0MhO5HHk+y9KPi1a90L2RC2KUTp4Dm2c+aPdGwT5QtydLz00Jo0s/4=
X-Received: by 2002:a2e:40c:: with SMTP id
	12-v6mr18090341lje.146.1537246774898; 
	Mon, 17 Sep 2018 21:59:34 -0700 (PDT)
MIME-Version: 1.0
Sender: chris@colorremedies.com
Received: by 2002:ab3:5697:0:0:0:0:0 with HTTP; Mon, 17 Sep 2018 21:59:33
	-0700 (PDT)
X-Originating-IP: [69.7.113.20]
From: Chris Murphy <lists@colorremedies.com>
Date: Mon, 17 Sep 2018 22:59:33 -0600
X-Google-Sender-Auth: NVnY3bAfdcHXU1UqQrHTBkNO4H8
Message-ID: <CAJCQCtQwQUuL1McMoLG-SYfuB6ckD5Xxs7ZzcKVXGrV7RWU6jw@mail.gmail.com>
Subject: grubenv on md, Btrfs, LUKS, etc
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::22c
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
X-List-Received-Date: Tue, 18 Sep 2018 05:04:45 -0000

Hi,

GRUB code can certainly read files that are on Btrfs, md devices,
LUKS, LVM, and so on. But GRUB code can also write to the physical
block for grubenv - but are there safe guards that prevent it from
doing so if grubenv is on something like Btrfs, mdadm raid5, LUKS?

And also what about XFS? This used to be safe, but now with reflink
support, grubenv could be reflink copied, meaning any overwrite is
disallowed and must be COW'd. How is that handled?

I'm pretty sure on Btrfs GRUB knows is can't write to grubenv, I'm
just curious about the other cases.

-- 
Chris Murphy

