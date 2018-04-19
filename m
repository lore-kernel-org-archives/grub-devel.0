Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f9MwP-0001NZ-PT
	for mharc-grub-devel@gnu.org; Thu, 19 Apr 2018 23:42:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:57002)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1f9HxI-0006HE-Kc
	for grub-devel@gnu.org; Thu, 19 Apr 2018 18:23:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1f9HxD-0006bP-FV
	for grub-devel@gnu.org; Thu, 19 Apr 2018 18:23:04 -0400
Received: from mail-qt0-f178.google.com ([209.85.216.178]:40840)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ajeddelo@redhat.com>) id 1f9HxD-0006XV-BO
	for grub-devel@gnu.org; Thu, 19 Apr 2018 18:22:59 -0400
Received: by mail-qt0-f178.google.com with SMTP id f20-v6so7572688qtp.7
	for <grub-devel@gnu.org>; Thu, 19 Apr 2018 15:22:56 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=aU346riKML4BN3sCbuE5L3QY4QChIFxvL161kT5jxqA=;
	b=I2vpQG2Ie7fuMXj+Qjo24vs8CxXEh9NfqbWRHbu3CaFrwdt+55TmTfZ2Ps0dgyBkOX
	G/29ywhiyvCwbAzw50+WhFHU/3WAmJXYlQ4C5k4uNxcJMN40A54RuxlC8mjiqxQb8IqX
	CRXuZWbOKyAjHcgPtv8Zy5qb6+C1vMP1mlTLDUOZcu1IzjI4f4+F2maY7jdO3XEzacz/
	VNHI8Ad51F+plYUzWZ5XmlEBuHmoVFw2gvMiZTLhR48/RoQvtHEHUIy8lgjFaBUFFRSR
	/JtJwWeH/BuLfvGNDCWateo2Bg3D99ZCOH1YWOJmePFvYxu7qLWMC4LKA4N/34PnUqo2
	Qnaw==
X-Gm-Message-State: ALQs6tCp/DyyGcCm0DkWNdNptg2T5gtCclLQiSsctUChVNV/KvbiJmZS
	HX16BqacnkkGWG+cuBMNAMaxSnyC9wRiT2hf4rrbyun0
X-Google-Smtp-Source: AB8JxZrDAsne9W5UIOnfCd0++jnsX25zX+wnenRhmukq70MWIgvlUKfJWRUU0fO/cQo/bvvtymH5kAYxEEYUat9EMgs=
X-Received: by 2002:ac8:72c2:: with SMTP id
	o2-v6mr2964812qtp.253.1524176576241; 
	Thu, 19 Apr 2018 15:22:56 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.12.173.185 with HTTP; Thu, 19 Apr 2018 15:22:55 -0700 (PDT)
From: Andrew Jeddeloh <ajeddelo@redhat.com>
Date: Thu, 19 Apr 2018 15:22:55 -0700
Message-ID: <CAK=WzwcneSkrgmOGG2LayQU2+B1dW+k=Gk_mdzXfgJKNuhOPRw@mail.gmail.com>
Subject: What is this grub_disk_read doing in the i386 linux loader?
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.216.178
X-Mailman-Approved-At: Thu, 19 Apr 2018 23:42:29 -0400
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
X-List-Received-Date: Thu, 19 Apr 2018 22:23:06 -0000

While solving a bug in the coreos fork of grub I came across this disk
read in the i386 linux loader [1]. It looks like its reading whatever
is after the boot param header in the kernel file (defined by the
linux x86 boot protocol [2]) into the rest of the `linux_params`
struct. In practice this means overwriting part of the padding and the
e820 map. As far as I can tell, this is not necessary or a useful
thing to do. Am I missing something?

The bug we were hitting on our fork was miscalculating
(char*)&linux_params + sizeoh(lh) as &linux_params + sizeof(lh), which
(in addition to corrupting memory) means the contents wasn't being
written to (char*)&linux_params + sizeof(lh). However the machines
seem to boot just fine when the memory corruption didn't cause
problems. If I nop out the call to read that chunk into
(char*)linux_params + sizeof(lh) it also seems to boot fine.

Is this intended? If so what is it doing? It dates back to the
original i386 linux loader support [3], but I can't figure out why
this would be intended.

Thanks,
- Andrew

[1] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/loader/i386/linux.c#n809
[2] https://www.kernel.org/doc/Documentation/x86/boot.txt
[3] http://git.savannah.gnu.org/cgit/grub.git/commit/grub-core/loader/i386/linux.c?id=8c411768822a75c8c15108872191a05e84befa6e

