Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ul12C-0008Ki-2n
	for mharc-grub-devel@gnu.org; Fri, 07 Jun 2013 14:05:08 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48043)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Ul128-0008J1-3S
	for grub-devel@gnu.org; Fri, 07 Jun 2013 14:05:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Ul124-0002zS-Sg
	for grub-devel@gnu.org; Fri, 07 Jun 2013 14:05:04 -0400
Received: from mail-pb0-x22e.google.com ([2607:f8b0:400e:c01::22e]:40891)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Ul124-0002zG-M1
	for grub-devel@gnu.org; Fri, 07 Jun 2013 14:05:00 -0400
Received: by mail-pb0-f46.google.com with SMTP id rq8so2627765pbb.19
	for <grub-devel@gnu.org>; Fri, 07 Jun 2013 11:04:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=16UvrRR9Ou62dclXphS8G7uheaOvlyiOAmm7OhhE7Mc=;
	b=mRwXaGahOIgbVtESlZKK52R/Wfc2sKor5UVRiyTSry3qw2z2IHhQ5q+Tlgzi+iuH9e
	6IVhQnGe91vss3RXL1nYYYnynA+L9Fx6LyVVKurhEPqByCsK4SuWOP6S9MUiGLikpt9C
	QBKghvuCoJWWja5aQYhDBjIOwT7c2SAaBzc6O9izMtGdCNDAXI7jlLy1U/hszI3cMQOc
	R5mnw5jA0gJn3NRJpCv+BVgzrfXN8XMiVzQsoT7y9SsvlvobGVEf3jk2F7JHnBW02lvy
	7bKpnimtFpBD5Yu9LfUN3dN50BbV/HHwuhTh8heNjFkMQJ1E1y8nOmkOqqmbUXS8urus
	+6ag==
MIME-Version: 1.0
X-Received: by 10.69.15.67 with SMTP id fm3mr6283025pbd.54.1370628299365; Fri,
	07 Jun 2013 11:04:59 -0700 (PDT)
Received: by 10.70.4.67 with HTTP; Fri, 7 Jun 2013 11:04:59 -0700 (PDT)
Date: Fri, 7 Jun 2013 14:04:59 -0400
Message-ID: <CAEvUa7ki25JDVF_QQnNsVDwWvkpzvd0xBZpTF1EzVqoLvaFx0w@mail.gmail.com>
Subject: [BUG][PATCH] configure.ac: Respect the configured freetype-config
From: David Michael <fedora.dm0@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c01::22e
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
X-List-Received-Date: Fri, 07 Jun 2013 18:05:07 -0000

Hi,

It seems that the configure script detects freetype-config in the
usual manner, but when this command is needed, it will only call a
hard-coded freetype-config.

Can something like this fix be applied to call the configured program?

Thanks.

David


=== modified file 'configure.ac'
--- configure.ac    2013-06-07 14:02:16 +0000
+++ configure.ac    2013-06-07 17:45:34 +0000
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

