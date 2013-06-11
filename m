Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UmPbq-0000GL-Hi
	for mharc-grub-devel@gnu.org; Tue, 11 Jun 2013 10:31:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:44690)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmPbl-0000Fd-OW
	for grub-devel@gnu.org; Tue, 11 Jun 2013 10:31:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmPbg-0000oQ-IC
	for grub-devel@gnu.org; Tue, 11 Jun 2013 10:31:37 -0400
Received: from mail-pb0-x230.google.com ([2607:f8b0:400e:c01::230]:50838)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmPbg-0000oF-BP
	for grub-devel@gnu.org; Tue, 11 Jun 2013 10:31:32 -0400
Received: by mail-pb0-f48.google.com with SMTP id ma3so3079171pbc.7
	for <grub-devel@gnu.org>; Tue, 11 Jun 2013 07:31:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=MS7bnm5lzl7oq8q9Py5bSlCZ8AulG3+rvWwOZ3tprB0=;
	b=yEIeaTeY5D9hiJdKjngXnPKyhozLRNLA79t3vuj0P1VZ/pBgRVGFRMO/b5V/ISkqkn
	ZxtKcoH8cg0vJTlULXnz92LSMmeLiyqKJ0JQp9sFVXNsA4/zZkAk5b2h9OETaFIHXp2J
	0MsRo2A3aI8ZTWsOsNXBlg8zyit1csJa9v1OU/wcBT4gGqNU2XEhYNOOchyqGWgbWtLN
	Bxnz1FZGBN/tw45ecORdMB23St7Ij6U9lLmpk3EJJrEcxbLZ/9gy0Yqj7frhrW66Q2zi
	2ZnfoNuh4rNWJoFfa+mfBCHV7U87vCS9sBIAaj3zjkRuRRYKhocY5pfkDYmERQy4d26B
	Vk2g==
MIME-Version: 1.0
X-Received: by 10.68.247.226 with SMTP id yh2mr13988905pbc.164.1370961091529; 
	Tue, 11 Jun 2013 07:31:31 -0700 (PDT)
Received: by 10.70.102.235 with HTTP; Tue, 11 Jun 2013 07:31:31 -0700 (PDT)
In-Reply-To: <CAEvUa7=pycMfFiAw8oUVkQ9LDF2R_X4n_NiEck8PX=0itZ01Hg@mail.gmail.com>
References: <CAEvUa7ki25JDVF_QQnNsVDwWvkpzvd0xBZpTF1EzVqoLvaFx0w@mail.gmail.com>
	<20130607222002.6d37ec61@opensuse.site>
	<CAEvUa7knKT=PJoHQMs8SrBDCW9Hi0+fXNTdL1NJ__0+s0tQcOQ@mail.gmail.com>
	<20130608080051.26e42526@opensuse.site>
	<CAEvUa7=pycMfFiAw8oUVkQ9LDF2R_X4n_NiEck8PX=0itZ01Hg@mail.gmail.com>
Date: Tue, 11 Jun 2013 10:31:31 -0400
Message-ID: <CAEvUa7nRmfMv4QF4+BZJh0=Zu4SJ0tQG86SDdifHazrAwrdMSw@mail.gmail.com>
Subject: Re: [BUG][PATCH] configure.ac: Respect the configured freetype-config
From: David Michael <fedora.dm0@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c01::230
Cc: The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Tue, 11 Jun 2013 14:31:40 -0000

Hi,

Upon further consideration, I modified my cross-freetype package to
also install a host-prefixed freetype-config in the system path.  I
probably should have been doing this all along to mimic the equivalent
pkg-config commands...

I would therefore suggest changing AC_CHECK_PROGS to AC_CHECK_TOOLS to
search for a host-specific config script when cross-compiling.  (The
previous patch is still required since now the program name can be
prefixed.)  This should preserve existing behavior on native builds,
and allow cross-compiling grub-mkfont without modifying PATH or
manually setting FREETYPE.  It will also print a warning if using the
build system's freetype while cross-compiling.

The new change follows.  Thoughts?

Thanks.

David


=== modified file 'configure.ac'
--- configure.ac    2013-06-07 14:02:16 +0000
+++ configure.ac    2013-06-11 13:54:44 +0000
@@ -944,7 +944,7 @@

 if test x"$grub_mkfont_excuse" = x ; then
   # Check for freetype libraries.
-  AC_CHECK_PROGS([FREETYPE], [freetype-config])
+  AC_CHECK_TOOLS([FREETYPE], [freetype-config])
   if test "x$FREETYPE" = x ; then
     grub_mkfont_excuse=["need freetype2 library"]
   fi
@@ -952,8 +952,8 @@

 if test x"$grub_mkfont_excuse" = x ; then
   # Check for freetype libraries.
-  freetype_cflags=`freetype-config --cflags`
-  freetype_libs=`freetype-config --libs`
+  freetype_cflags=`$FREETYPE --cflags`
+  freetype_libs=`$FREETYPE --libs`
   SAVED_CPPFLAGS="$CPPFLAGS"
   CPPFLAGS="$CPPFLAGS $freetype_cflags"
   AC_CHECK_HEADERS([ft2build.h], [],

