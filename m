Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1f9MTl-0007dw-FZ
	for mharc-grub-devel@gnu.org; Thu, 19 Apr 2018 23:12:53 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59362)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1f9MTj-0007da-Sf
	for grub-devel@gnu.org; Thu, 19 Apr 2018 23:12:52 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <ajeddelo@redhat.com>) id 1f9MTe-0004Qi-Ub
	for grub-devel@gnu.org; Thu, 19 Apr 2018 23:12:51 -0400
Received: from mail-qk0-f182.google.com ([209.85.220.182]:43542)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <ajeddelo@redhat.com>) id 1f9MTe-0004Pf-Pt
	for grub-devel@gnu.org; Thu, 19 Apr 2018 23:12:46 -0400
Received: by mail-qk0-f182.google.com with SMTP id v2so7569787qkh.10
	for <grub-devel@gnu.org>; Thu, 19 Apr 2018 20:12:46 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
	bh=aU346riKML4BN3sCbuE5L3QY4QChIFxvL161kT5jxqA=;
	b=mMMhgevRYso6T8GJklHFhQoyQMzaaRYlns038B0vsLMh1Fn6pHqjVCq2HGwqu8TC7q
	2AwSmUekWWwMsPkA/sdjpDjTnwOTr6x9co12W+a1+w6sXsv0jXNYWWTc3TrgR4Gufi8w
	rsOZBbq1a4sS4vusCjEktc5XZJxuCdmfeqgFDrOgxKz7egs+UTUeIwmDF3PsCOYUBbDo
	oDzgSsr6fIdsHtphrBY9RiRyJZIPljwBT9IG+k+jEzQ5S/TLEIQu4VckrQWVuQldMzsE
	gZF6aNEsB0DFbDc78xnwkPa/FclrLb/dFIZBTH8YWm9N5sdDlKD5yhapLYUx5SARryOK
	NOPA==
X-Gm-Message-State: ALQs6tDYaA6kHvk0evj4LdFAQOzmtAKTSM/Nmuakt+/bznnSzGOGxW8p
	CJmGGZryjEjlXUlMkmvVKzB4tTu3GhtW/b77iC7YfFX0
X-Google-Smtp-Source: AIpwx49BeDPUq94x+D1sATZpeZI35CpyNFgj30RlKNEYVvmAxMXN70VKTpwDhKUDBr15Saw/6RUReL8XUp+U37RoFCU=
X-Received: by 10.55.26.73 with SMTP id a70mr8918271qka.428.1524193966017;
	Thu, 19 Apr 2018 20:12:46 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.12.173.185 with HTTP; Thu, 19 Apr 2018 20:12:45 -0700 (PDT)
From: Andrew Jeddeloh <andrew.jeddeloh@redhat.com>
Date: Thu, 19 Apr 2018 20:12:45 -0700
Message-ID: <CAK=Wzwdyf34i6euv+n1pQ_npJN7G8wezix5s5j21nZSCzH4rsg@mail.gmail.com>
Subject: What is this grub_disk_read doing in the i386 linux loader
To: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.220.182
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
X-List-Received-Date: Fri, 20 Apr 2018 03:12:53 -0000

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

