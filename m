Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VbqDc-00081K-EP
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2013 07:15:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40277)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VbqDU-0007sZ-L9
	for grub-devel@gnu.org; Thu, 31 Oct 2013 07:15:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VbqDP-0006ri-Ha
	for grub-devel@gnu.org; Thu, 31 Oct 2013 07:15:08 -0400
Received: from mail-qa0-x236.google.com ([2607:f8b0:400d:c00::236]:54079)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VbpdH-00087v-5f
	for grub-devel@gnu.org; Thu, 31 Oct 2013 06:37:43 -0400
Received: by mail-qa0-f54.google.com with SMTP id j15so1538815qaq.6
	for <grub-devel@gnu.org>; Thu, 31 Oct 2013 03:37:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:date:message-id:subject:from:to
	:content-type; bh=ucyzTo1uLwrsP5AvGrgNwf4gpRdCu2HaO5vvEQeVBJQ=;
	b=kk4VrIRq92+uDv1QnTvuOEQJL4hNlRYbuq9ldxvqPvC+V/s4r39z+JkqNqAQ1EJlK3
	kkawvaTSLTOHS07mRhm4VRQHioJDWDioGop+c37P8+RDK6JD51ifEQ9dBULQLfbp16e8
	oS1BsBwdln3toWes6S1nONNUve4z+BWc/R2Bw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:date:message-id
	:subject:from:to:content-type;
	bh=ucyzTo1uLwrsP5AvGrgNwf4gpRdCu2HaO5vvEQeVBJQ=;
	b=ceJ6a/Td9qMACGq9RhGIPikizAQONNkU2DIN9TCSGpYP7MyoTdqcnq1hH0Vq8gznbB
	ZbfMGJ5HxE/EwwTP6vASCSTaycC2oa5MYqDpiZ5f4rItZCR0PiinN5SWXt+/MrBkdUIc
	pSBonPUt8N4bTC4qFJwliDbwPvtx3hxAxFqOPwqJnkC2hCrKPdIDrAqvwcAIF/SnIsiw
	ekQDCcVF99PYv+X6OitBLxN4K5Sf1SyfpuaK+XHEEwdRg/8cDBKKio8MzhXn52+tb9vO
	CUue0I5foMqRGKAnQcJ/ZMtFT9FdNpJVAzj6OAFtiRvt0+/HupB1PCdau56wpAMTJXyR
	fF4g==
X-Gm-Message-State: ALoCoQmbtLaquIYUwpH6veZC3zMtnL5txC5hs7pHH1Gstsb+3jSpYNA4l+Nsmh6lVYUTBl+2mDXB
MIME-Version: 1.0
X-Received: by 10.224.12.207 with SMTP id y15mr3838057qay.101.1383215861814;
	Thu, 31 Oct 2013 03:37:41 -0700 (PDT)
Sender: rsb@berentweb.com
Received: by 10.224.42.79 with HTTP; Thu, 31 Oct 2013 03:37:41 -0700 (PDT)
X-Originating-IP: [83.66.211.57]
Date: Thu, 31 Oct 2013 12:37:41 +0200
X-Google-Sender-Auth: 7y-bEAjcmYvlnBVvkNc5KcOGCOA
Message-ID: <CAPSTskuvM_-jYXgr=Biu4VRApHmsaaAjeMo5ZR-XMdN4Qrge8Q@mail.gmail.com>
Subject: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c00::236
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
X-List-Received-Date: Thu, 31 Oct 2013 11:15:14 -0000

I did not have time to play around with trunk/grub for a while so was
not able to follow-up on the discussion. Continuing from last month's
topic:

> Flex version 2.5.4 is less than 2.3.35.
2.5 is > 2.3
The problem was answered by the port maintainer for me:
"FreeBSD includes an older version of Flex in the base system. You
will need that the compilation should use the version installed in
/usr/local/bin instead. Either by putting this directory in your $PATH
earlier than /usr/bin or by specifying the location on the command
line."
Was solved by editing $PATH to look in /usr/local/bin first.

The new problem is that after autogen and configure complete without
errors, gmake fails (gcc version is 4.6):
gcc -DHAVE_CONFIG_H -I.   -Wall -W -I./include -DGRUB_UTIL=1
-DGRUB_LIBDIR=\"/usr/local/lib/grub\"
-DLOCALEDIR=\"/usr/local/share/locale\"
-DGRUB_FILE=\"grub_script.yy.c\" -I. -I. -I. -I. -I./include
-I./include -I./grub-core/lib/libgcrypt-grub/include
-I./grub-core/lib/libgcrypt-grub/src/  -I./grub-core/lib/minilzo
-I./grub-core/lib/xzembed -DMINILZO_HAVE_CONFIG_H
-I/usr/local/include  -Wall -W -Wshadow -Wold-style-definition
-Wpointer-arith -Wundef -Wextra -Wattributes -Wcast-align
-Wchar-subscripts -Wcomment -Wdeprecated-declarations
-Wdisabled-optimization -Wdiv-by-zero -Wendif-labels -Wfloat-equal
-Wformat-extra-args -Wformat-security -Wformat-y2k -Wimplicit
-Wimplicit-function-declaration -Wimplicit-int -Winit-self
-Wint-to-pointer-cast -Winvalid-pch -Wmain -Wmissing-braces
-Wmissing-field-initializers -Wmissing-format-attribute -Wmultichar
-Wnonnull -Woverflow -Wparentheses -Wpointer-arith
-Wpointer-to-int-cast -Wreturn-type -Wsequence-point -Wshadow
-Wsign-compare -Wstrict-aliasing -Wswitch -Wtrigraphs -Wundef
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label
-Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macros
-Wvolatile-register-var -Wwrite-strings -Wnested-externs
-Wstrict-prototypes -Wpointer-sign -Werror  -fno-builtin -Wno-undef
             -MT libgrubmods_a-grub_script.yy.o -MD -MP -MF
.deps-util/libgrubmods_a-grub_script.yy.Tpo -c -o
libgrubmods_a-grub_script.yy.o `test -f 'grub_script.yy.c' || echo
'./'`grub_script.yy.c
cc1: warnings being treated as errors
grub_script.yy.c: In function 'yy_scan_bytes':
grub_script.yy.c:2298: warning: comparison between signed and unsigned
gmake[2]: *** [libgrubmods_a-grub_script.yy.o] Error 1
gmake[2]: Leaving directory `/asp/git/grub'
gmake[1]: *** [all-recursive] Error 1
gmake[1]: Leaving directory `/asp/git/grub'
gmake: *** [all] Error 2

Any ideas how to move forward? I assume I'm on the right branch:
bzr info -v .
Standalone tree (format: 2a)
Related branches:   parent branch:
http://bzr.savannah.gnu.org/r/grub/trunk/grub/
Branch history:       5210 revisions       1946 days old
   first revision: Wed 2008-07-02 19:22:35 +0000
  latest revision: Sat 2013-09-28 03:06:04 +0200
Repository:        7726 revisions

