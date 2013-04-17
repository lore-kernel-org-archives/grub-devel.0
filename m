Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1USWTn-0004pj-U2
	for mharc-grub-devel@gnu.org; Wed, 17 Apr 2013 13:49:11 -0400
Received: from eggs.gnu.org ([208.118.235.92]:58100)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1USWTl-0004p3-7T
	for grub-devel@gnu.org; Wed, 17 Apr 2013 13:49:10 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1USWTj-0005Xp-4f
	for grub-devel@gnu.org; Wed, 17 Apr 2013 13:49:09 -0400
Received: from mail-lb0-f174.google.com ([209.85.217.174]:46014)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1USWTi-0005XO-RT
	for grub-devel@gnu.org; Wed, 17 Apr 2013 13:49:06 -0400
Received: by mail-lb0-f174.google.com with SMTP id s10so1892305lbi.33
	for <grub-devel@gnu.org>; Wed, 17 Apr 2013 10:49:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:date:from:to:subject:message-id:x-mailer:mime-version
	:content-type:content-transfer-encoding;
	bh=7skfeisvykEhINSWQadSGxuTYx1fQH8L6IvYVTdmovQ=;
	b=1HYMK0FhoIyVPTcCTZ7lCkAeGWXVj4s6mnXdAYiMH7rpBrzlRHindqLrXqN8jGdRl2
	GT3O8tJRvbaL7+DtuQljnWSiOk3ph3/CTbD7jG0ISvC95pMuxOoOukjvNlR2a51qufT+
	Pt/lOWicFZc9OCo1tvp/ZpckQSbyTVOxVT7374tvMFkH9Jl+6US/ubYsOwb3e2ELkAEK
	BgG63HsiwFsYsdUWo1cw7QnUCzKBx6lApWHYpa8BZxh986n6zaNCHYy9Rqn76yS5FFqT
	prcryIIy5O43jK6Cyc85UwKVOZiawwKzNhPJFRYjXewmyKE/WwtAFGaVPD0zcQhBjSy4
	T4oA==
X-Received: by 10.112.170.7 with SMTP id ai7mr4161861lbc.42.1366220944945;
	Wed, 17 Apr 2013 10:49:04 -0700 (PDT)
Received: from opensuse.site ([94.29.72.160])
	by mx.google.com with ESMTPS id u2sm1280076lag.7.2013.04.17.10.49.03
	(version=SSLv3 cipher=RC4-SHA bits=128/128);
	Wed, 17 Apr 2013 10:49:04 -0700 (PDT)
Date: Wed, 17 Apr 2013 21:49:02 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: Still unable to build from tardist due to libgcrypt (and probably
	more) POTFILES
Message-ID: <20130417214902.52abf063@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.14; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.217.174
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
X-List-Received-Date: Wed, 17 Apr 2013 17:49:11 -0000

I do not quite understand how po/POTFILES are maintained but they refer
to files that are not distributed, so rebuild later fails.

[  270s] TARGET_OBJ2ELF= sh genmod.sh moddep.lst gcry_whirlpool.module gcry_whirlpool.mod
[  270s] make[3]: Leaving directory `/home/abuild/rpmbuild/BUILD/grub-2.00/build-efi/grub-core'
[  270s] make[2]: Leaving directory `/home/abuild/rpmbuild/BUILD/grub-2.00/build-efi/grub-core'
[  270s] Making all in po
[  270s] make[2]: Entering directory `/home/abuild/rpmbuild/BUILD/grub-2.00/build-efi/po'
[  270s] make grub2.pot-update
[  270s] make[3]: Entering directory `/home/abuild/rpmbuild/BUILD/grub-2.00/build-efi/po'
[  270s] make[3]: *** No rule to make target `../.././grub-core/lib/libgcrypt/mpi/ec.c', needed by `grub2.pot-update'.  Stop.
[  270s] make[3]: Leaving directory `/home/abuild/rpmbuild/BUILD/grub-2.00/build-efi/po'
[  270s] make[2]: *** [../../po/grub2.pot] Error 2
[  270s] make[2]: Leaving directory `/home/abuild/rpmbuild/BUILD/grub-2.00/build-efi/po'
[  270s] make[1]: *** [all-recursive] Error 1
[  270s] make[1]: Leaving directory `/home/abuild/rpmbuild/BUILD/grub-2.00/build-efi'
[  270s] make: *** [all] Error 2
[  270s] error: Bad exit status from /var/tmp/rpm-tmp.ZuTsTJ (%build)


It is not just one or two files which is why I do not know how to fix
it. Here is full list of files that are present in POTFILES but missing
in tarball:

grub-core/lib/libgcrypt/mpi/ec.c
grub-core/lib/libgcrypt/mpi/generic/mpih-add1.c
grub-core/lib/libgcrypt/mpi/generic/mpih-lshift.c
grub-core/lib/libgcrypt/mpi/generic/mpih-mul1.c
grub-core/lib/libgcrypt/mpi/generic/mpih-mul2.c
grub-core/lib/libgcrypt/mpi/generic/mpih-mul3.c
grub-core/lib/libgcrypt/mpi/generic/mpih-rshift.c
grub-core/lib/libgcrypt/mpi/generic/mpih-sub1.c
grub-core/lib/libgcrypt/mpi/generic/udiv-w-sdiv.c
grub-core/lib/libgcrypt/mpi/mpi-add.c
grub-core/lib/libgcrypt/mpi/mpi-bit.c
grub-core/lib/libgcrypt/mpi/mpi-cmp.c
grub-core/lib/libgcrypt/mpi/mpicoder.c
grub-core/lib/libgcrypt/mpi/mpi-div.c
grub-core/lib/libgcrypt/mpi/mpi-gcd.c
grub-core/lib/libgcrypt/mpi/mpih-div.c
grub-core/lib/libgcrypt/mpi/mpih-mul.c
grub-core/lib/libgcrypt/mpi/mpi-inline.c
grub-core/lib/libgcrypt/mpi/mpi-inv.c
grub-core/lib/libgcrypt/mpi/mpi-mod.c
grub-core/lib/libgcrypt/mpi/mpi-mpow.c
grub-core/lib/libgcrypt/mpi/mpi-mul.c
grub-core/lib/libgcrypt/mpi/mpi-pow.c
grub-core/lib/libgcrypt/mpi/mpi-scan.c
grub-core/lib/libgcrypt/mpi/mpiutil.c
grub-core/lib/libgcrypt/src/ath.c
grub-core/lib/libgcrypt/src/dumpsexp.c
grub-core/lib/libgcrypt/src/fips.c
grub-core/lib/libgcrypt/src/gcryptrnd.c
grub-core/lib/libgcrypt/src/getrandom.c
grub-core/lib/libgcrypt/src/global.c
grub-core/lib/libgcrypt/src/hmac256.c
grub-core/lib/libgcrypt/src/hwfeatures.c
grub-core/lib/libgcrypt/src/misc.c
grub-core/lib/libgcrypt/src/missing-string.c
grub-core/lib/libgcrypt/src/module.c
grub-core/lib/libgcrypt/src/secmem.c
grub-core/lib/libgcrypt/src/sexp.c
grub-core/lib/libgcrypt/src/stdmem.c
grub-core/lib/libgcrypt/src/visibility.c
util/spkmodem-recv.c

