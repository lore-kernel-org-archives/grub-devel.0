Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1bzATy-0002RW-2Q
	for mharc-grub-devel@gnu.org; Tue, 25 Oct 2016 18:46:10 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38557)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <aleksejs@popovs.lv>) id 1bzATv-0002Q1-SQ
	for grub-devel@gnu.org; Tue, 25 Oct 2016 18:46:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <aleksejs@popovs.lv>) id 1bzATs-0002Y0-PP
	for grub-devel@gnu.org; Tue, 25 Oct 2016 18:46:07 -0400
Received: from forward11p.cmail.yandex.net ([87.250.241.139]:56495)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <aleksejs@popovs.lv>) id 1bzATs-0002XQ-FD
	for grub-devel@gnu.org; Tue, 25 Oct 2016 18:46:04 -0400
Received: from smtp2h.mail.yandex.net (smtp2h.mail.yandex.net
	[IPv6:2a02:6b8:0:f05::116])
	by forward11p.cmail.yandex.net (Yandex) with ESMTP id 0CB8521769
	for <grub-devel@gnu.org>; Wed, 26 Oct 2016 01:46:01 +0300 (MSK)
Received: from smtp2h.mail.yandex.net (localhost.localdomain [127.0.0.1])
	by smtp2h.mail.yandex.net (Yandex) with ESMTP id E95C6780D8F
	for <grub-devel@gnu.org>; Wed, 26 Oct 2016 01:46:00 +0300 (MSK)
Received: by smtp2h.mail.yandex.net (nwsmtp/Yandex) with ESMTPSA id
	0eJSVcY6hh-jxGiHT3e; Wed, 26 Oct 2016 01:45:59 +0300
	(using TLSv1.2 with cipher ECDHE-RSA-AES128-GCM-SHA256 (128/128 bits))
	(Client certificate not present)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=popovs.lv; s=mail;
	t=1477435559; bh=VQmOSC9DXKqjyWJTss4A6LIEhd/BUUxHjc+gmHFoNDU=;
	h=To:From:Subject:Message-ID:Date;
	b=y+omMWSP4BbXLYa9qw7EbGYxmyF7U5lzrDdipuLmRJCrQ7K3GjyXM8P0XwRTvriF7
	+x8s58aehPC1iOJYw3wRAwWLKa4C/4jsaGNc6dGd7p9hwEqmRaAPgmrHs/LJ2qjTZ5
	7IMu8D/dteIC0nwZVWVCQ9oOetTKMELAVhm0Z5FI=
Authentication-Results: smtp2h.mail.yandex.net; dkim=pass header.i=@popovs.lv
X-Yandex-Suid-Status: 1 0
To: grub-devel@gnu.org
From: Aleksejs Popovs <aleksejs@popovs.lv>
Subject: GRUB and libgcrypt?
Message-ID: <3c339ae3-0dde-42e3-b141-7478c392992b@popovs.lv>
Date: Tue, 25 Oct 2016 18:46:17 -0400
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:45.0) Gecko/20100101
	Thunderbird/45.4.0
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 87.250.241.139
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
X-List-Received-Date: Tue, 25 Oct 2016 22:46:09 -0000

Greetings,

I hope that this is the correct mailing list for my question. I am 
writing here because I would like to contribute to GRUB but need some 
guidance.

About a month ago I messaged help-grub@ to complain about LUKS partition 
unlocking taking too long in GRUB. To quickly illustrate that there's an 
issue, let me just share the following benchmark:

 >$ cryptsetup benchmark
 ># Tests are approximate using memory only (no storage IO).
 >...
 >PBKDF2-sha512     855282 iterations per second for 256-bit key
 >$ time echo -e "hello\nhello" | grub-mkpasswd-pbkdf2 -c 85528
 >...
 >PBKDF2 hash of your password is grub.pbkdf2.sha512.85528.074...
 >real	0m1.781s
 >user	0m1.770s
 >sys	0m0.007s

As you can see, cryptsetup can do 85528 iterations of SHA512 PBKDF2 in 
0.1s, while GRUB takes 1.8s to do that. grub-mkpasswd-pbkdf2 uses 
grub_crypto_pbkdf2(), the same function used in grub-core/disk/luks.c to 
derive the key for actual LUKS partitions.

I have compared the implementations of PBKDF2 in cryptsetup [1] and GRUB 
[2], and found that they are very similar, with the main difference 
being that cryptsetup keeps one handle to the hash function context, 
resetting the context after every iteration, while GRUB allocates and 
destroys a new context for every iteration. I can totally see how this 
overhead could be significant when dealing with ~2000000 iterations 
(which is what cryptsetup uses by default on my machine).

While trying to look into whether I could fix this on my own, I also 
found that GRUB contains an implementation of HMAC using primitives from 
libgcrypt [3], even though libgcrypt itself already includes an 
implementation of HMAC [4].

Could someone please explain the motivation behind wrapping libgcrypt 
instead of using it directly? What would I have to do if I wanted to fix 
grub_crypto_pbkdf2() in order to reuse the same context and maybe also 
switch to libgcrypt's implementation of HMAC?

Thank you!
Best regards,
Aleksejs Popovs

[1] 
https://gitlab.com/cryptsetup/cryptsetup/blob/master/lib/crypto_backend/pbkdf2_generic.c

[2] http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/lib/pbkdf2.c

[3] 
http://git.savannah.gnu.org/cgit/grub.git/tree/grub-core/lib/crypto.c#n301

[4] 
https://gnupg.org/documentation/manuals/gcrypt/Working-with-hash-algorithms.html

