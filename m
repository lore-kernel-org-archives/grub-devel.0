Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UmSPk-0001vt-4h
	for mharc-grub-devel@gnu.org; Tue, 11 Jun 2013 13:31:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46374)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmSPf-0001up-Ky
	for grub-devel@gnu.org; Tue, 11 Jun 2013 13:31:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmSPc-0005Ag-CA
	for grub-devel@gnu.org; Tue, 11 Jun 2013 13:31:19 -0400
Received: from mail-pb0-x231.google.com ([2607:f8b0:400e:c01::231]:37365)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1UmSPc-0005Ab-5Y
	for grub-devel@gnu.org; Tue, 11 Jun 2013 13:31:16 -0400
Received: by mail-pb0-f49.google.com with SMTP id jt11so8676087pbb.22
	for <grub-devel@gnu.org>; Tue, 11 Jun 2013 10:31:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=0zi7JoF1FLcKS3BUs4gbmYrs3CSQcAqXWqhbMUtw0xw=;
	b=WHYgxr6U2v9qCr5mHLobVsD1NqTOA3VwREHL2o+5CjfEY7ogFHeQ0DSYOHJjds7eMt
	pdYbWQn68zkAS1GPx16ZQfT8qm9a+0jtPV5SpSkNlv1BhM2R5ueufpJXYn+ixOQsPm8M
	pQDqOQuMlX8O6O4U3fapySCbLR5MU+hZLMIU3V6DZGJaBQbTXhNF+Q9OGOzBWK0eeFVU
	iniDj0NKEoXUC6D7IllFv330n9yyEC5tXPHt+euj2XnuKU90w93LUDmEsa2y7rTikFCo
	2ya+Nyfyd3NgGzU+DqilOnj/ScqJzSjcsLJlqF10IeLVFghHmCGc6/3uEkLknL0i7YrS
	8nTg==
MIME-Version: 1.0
X-Received: by 10.66.119.196 with SMTP id kw4mr11338990pab.164.1370971875379; 
	Tue, 11 Jun 2013 10:31:15 -0700 (PDT)
Received: by 10.70.102.235 with HTTP; Tue, 11 Jun 2013 10:31:15 -0700 (PDT)
In-Reply-To: <20130611194126.1075e13e@opensuse.site>
References: <CAEvUa7ki25JDVF_QQnNsVDwWvkpzvd0xBZpTF1EzVqoLvaFx0w@mail.gmail.com>
	<20130607222002.6d37ec61@opensuse.site>
	<CAEvUa7knKT=PJoHQMs8SrBDCW9Hi0+fXNTdL1NJ__0+s0tQcOQ@mail.gmail.com>
	<20130608080051.26e42526@opensuse.site>
	<CAEvUa7=pycMfFiAw8oUVkQ9LDF2R_X4n_NiEck8PX=0itZ01Hg@mail.gmail.com>
	<CAEvUa7nRmfMv4QF4+BZJh0=Zu4SJ0tQG86SDdifHazrAwrdMSw@mail.gmail.com>
	<20130611184802.7336d060@opensuse.site>
	<CAEvUa7m=X4h-6ECcroZYkQPJfjbevqeVDiHu7Jmqqkn7HxGKzg@mail.gmail.com>
	<20130611194126.1075e13e@opensuse.site>
Date: Tue, 11 Jun 2013 13:31:15 -0400
Message-ID: <CAEvUa7k0AAS1ixmMQO3LJsxc6URonf=i0E7s82ByDRqWHJ40UA@mail.gmail.com>
Subject: Re: [BUG][PATCH] configure.ac: Respect the configured freetype-config
From: David Michael <fedora.dm0@gmail.com>
To: Andrey Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c01::231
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
X-List-Received-Date: Tue, 11 Jun 2013 17:31:22 -0000

Hi,

A patch with a ChangeLog entry follows.  I didn't see very specific
submission guidelines, so let me know if this message needs to be sent
in some more rigid format.

Thanks.

David


=== modified file 'ChangeLog'
--- ChangeLog	2013-06-07 16:36:42 +0000
+++ ChangeLog	2013-06-11 16:28:03 +0000
@@ -1,3 +1,8 @@
+2013-06-11  David Michael  <fedora.dm0@gmail.com>
+
+	* configure.ac (FREETYPE): Change AC_CHECK_PROGS to AC_CHECK_TOOLS.
+	(freetype_cflags,freetype_libs): Change freetype-config to $FREETYPE.
+
 2013-06-07  Andrey Borzenkov <arvidjaar@gmail.com>

 	* grub-core/script/execute.c (grub_script_execute_sourcecode): Split

=== modified file 'configure.ac'
--- configure.ac	2013-06-07 14:02:16 +0000
+++ configure.ac	2013-06-11 13:54:44 +0000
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

