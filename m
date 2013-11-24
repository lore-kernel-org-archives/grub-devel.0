Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkVlp-0000zw-NN
	for mharc-grub-devel@gnu.org; Sun, 24 Nov 2013 04:14:25 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39271)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkVli-0000tw-11
	for grub-devel@gnu.org; Sun, 24 Nov 2013 04:14:23 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkVlc-0006Df-9U
	for grub-devel@gnu.org; Sun, 24 Nov 2013 04:14:17 -0500
Received: from mail-qe0-x22a.google.com ([2607:f8b0:400d:c02::22a]:38693)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkVlc-0006Db-4s
	for grub-devel@gnu.org; Sun, 24 Nov 2013 04:14:12 -0500
Received: by mail-qe0-f42.google.com with SMTP id b4so1684557qen.1
	for <grub-devel@gnu.org>; Sun, 24 Nov 2013 01:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=CC8JQjN79P/ATi6BnUgNfcwg/KbuyqFJdkTwmdV9URg=;
	b=GUZUYPJYWrpebJqYSAX2aimuMJtTA39YmaJ3alQiBJcjGvOggWypf/VAOeg74JplQn
	Wdtz19qivaNwxozg763oXtQ0XECm5tFeTrhaTzzvjt1YBPugnMJ3HWpoynUH5XZ81MYn
	dCcvZ//NJGHcJ0AHimo8LzKF+Z6U+VCso6lhg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=CC8JQjN79P/ATi6BnUgNfcwg/KbuyqFJdkTwmdV9URg=;
	b=b1uwHiokLa5hhALf3/GdO6+6IIvBrm+g1bXQvpDgEzzeushbzbO7LFtU7azC1xHVEx
	p9NHlch3v+Wnso4hv0e5lJrnfy0MFnHitI3H48ZJ7J9y7XHGr7Y5n90n5u+IfHQ/dCD0
	Ocuolqvyi8Qmza2YOQPlwksWjxyoPQxLPiSjzcpx/jdJekN8cs6qaEFFQDo/HgHrEqlD
	txuQcQhytPVOdlnhtzUDmCjaoh0PjBz9oILjveWvY/jQNq5ZRWkrDWngxm7XrvByv4ON
	TzaF49pxftjaImsruftr2+3hiNzuXpwpLSXOeTUlF9X0i6tXfX1WjVVdf971XoEiphij
	J4nA==
X-Gm-Message-State: ALoCoQmuVEifjfSC7Im3tjAjCz6Ea7uOQZqqqXEFYYoUb2FbcjT1n35mY6jj1hVHkeunay2fffDu
MIME-Version: 1.0
X-Received: by 10.224.37.1 with SMTP id v1mr35366923qad.29.1385284451437; Sun,
	24 Nov 2013 01:14:11 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sun, 24 Nov 2013 01:14:11 -0800 (PST)
X-Originating-IP: [83.66.219.126]
Date: Sun, 24 Nov 2013 11:14:11 +0200
X-Google-Sender-Auth: y-ZA41M0Xf7ZMoA2pYAZCdv4nmE
Message-ID: <CAPSTsksxNk2Rz5EKHuDH3vZK1GT=WibQPjrc8GV-Anc2pu_h4g@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::22a
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 24 Nov 2013 09:14:23 -0000

* Is there a way to compile without docs? This does not work:
./configure --disable-werror --disable-nls --disable-docs

* I disabled the docs section manually in grub/Makefile. gmake
completed but still with warning:
/usr/bin/ld: unrecognised emulation mode: elf_x86_64
Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
cc: error: linker command failed with exit code 1 (use -v to see invocation)
gmake[3]: [efiemu64.o] Error 1 (ignored)
gmake[3]: Leaving directory `/asp/git/grub/grub-core'

* I proceeded with "gmake install" and previous error now causes a problem:
 /usr/bin/install -c -m 644 all_video.mod gdb.mod testspeed.mod tr.mod
progress.mod gcry_arcfour.mod gcry_blowfish.mod gcry_camellia.mod
gcry_cast5.mod gcry_crc.mod gcry_des.mod gcry_dsa.mod gcry_idea.mod
gcry_md4.mod gcry_md5.mod gcry_rfc2268.mod gcry_rijndael.mod
gcry_rmd160.mod gcry_rsa.mod gcry_seed.mod gcry_serpent.mod
gcry_sha1.mod gcry_sha256.mod gcry_sha512.mod gcry_tiger.mod
gcry_twofish.mod gcry_whirlpool.mod modinfo.sh efiemu32.o ./efiemu64.o
'/usr/local/lib/grub/i386-pc'
install: ./efiemu64.o: No such file or directory
gmake[4]: *** [install-platformDATA] Error 71
gmake[4]: Leaving directory `/asp/git/grub/grub-core'
gmake[3]: *** [install-am] Error 2
gmake[3]: Leaving directory `/asp/git/grub/grub-core'
gmake[2]: *** [install] Error 2

