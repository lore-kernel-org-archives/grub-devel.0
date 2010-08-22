Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1On4ke-0004XM-5E
	for mharc-grub-devel@gnu.org; Sun, 22 Aug 2010 03:13:56 -0400
Received: from [140.186.70.92] (port=38632 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1On4kb-0004WN-Cr
	for grub-devel@gnu.org; Sun, 22 Aug 2010 03:13:54 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1On4ka-0005oX-C6
	for grub-devel@gnu.org; Sun, 22 Aug 2010 03:13:53 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:41287)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1On4ka-0005oS-5g
	for grub-devel@gnu.org; Sun, 22 Aug 2010 03:13:52 -0400
Received: by wyg36 with SMTP id 36so6011384wyg.0
	for <grub-devel@gnu.org>; Sun, 22 Aug 2010 00:13:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=16eQZxLvrqkab2vWIuNo2MkogYV2g5GwNPuJILTDNI8=;
	b=NCgL8J1qvdBpGiQxNftb0lshiT4v0S3meUiOtlmQQqHwHFrnAPjv0jMVNBbabJnE++
	vykJ7uUcGTSkGnTeFs3NZHMhasUNg0H7Yc7RSkchY3liCW233dAHECNgb0TyKTVY9BT5
	dkkZm2xn5xHTTXTchg8Zf9C6rX9XuDUll67yU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=wN5t6nuc2iisDkzaOuYKZfaZXk+fJ//DdBeN8LX2AthdAlsRHmrOr4coa7BWKSP8KG
	ixZemWmL2eLflr1TSRB8OGqhKd+i0EDNLMbotQ7uJrbn7+0K7XEefesJUqTqNfdJVVAa
	9w4F8FCyA5RcLblIN6T8iuGgIWA6+770oUPLA=
Received: by 10.227.156.83 with SMTP id v19mr3209212wbw.67.1282461231290; Sun,
	22 Aug 2010 00:13:51 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Sun, 22 Aug 2010 00:13:31 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Sun, 22 Aug 2010 12:43:31 +0530
Message-ID: <AANLkTiky55bX==Hz3RSJVmN_kEyoERK9xMRjxTBbgDTa@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Compile error - grub2 EXP branch i386-efi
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
X-List-Received-Date: Sun, 22 Aug 2010 07:13:54 -0000

The following error occurs while compiling grub2 exp branch with (in
Archlinux x86_64 with GCC 4.5.1)

./configure --with-platform=efi --target=i386 --enable-mm-debug
--enable-grub-fstest --enable-grub-mkfont --enable-nls
--disable-efiemu --host=i686-unknown-linux-gnu

The --host I used for specifying the correct GCC version (I have 2 gcc
x86_64-unknown-linux-gnu - only x86_64 targets, and
i686-unknown-linux-gnu - only i686 targets)

Actual error :

gcc -melf_i386 -nostdlib -static-libgcc  -m32 -Wl,--build-id=none
-Wl,-r,-d -o pre-xnu.o xnu_mod-loader_xnu_resume.o
xnu_mod-loader_i386_xnu.o xnu_mod-loader_macho32.o
xnu_mod-loader_macho64.o xnu_mod-loader_macho.o xnu_mod-loader_xnu.o
nm -g --defined-only -P -p pre-xnu.o | sed 's/^\([^ ]*\).*/\1 xnu/' >
def-xnu.lst
make: *** No rule to make target `include/grub/machine/loader.h',
needed by `kernel_syms.lst'.  Stop.
    Aborting...

However x86_64-efi compile completes successfully( no error)

./configure --with-platform=efi --target=x86_64 --enable-mm-debug
--enable-grub-fstest --enable-grub-mkfont --enable-nls
--disable-efiemu

Regards.

Keshav

