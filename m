Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PaxbB-0006eM-5i
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 16:42:21 -0500
Received: from [140.186.70.92] (port=42921 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Paxb8-0006Zl-Q7
	for grub-devel@gnu.org; Thu, 06 Jan 2011 16:42:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Paxb7-00066Z-6l
	for grub-devel@gnu.org; Thu, 06 Jan 2011 16:42:18 -0500
Received: from mail-wy0-f169.google.com ([74.125.82.169]:51169)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Paxb7-00066Q-1F
	for grub-devel@gnu.org; Thu, 06 Jan 2011 16:42:17 -0500
Received: by wyj26 with SMTP id 26so17593523wyj.0
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 13:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type; bh=Q8Y34xVspOsz8VrUdcuR/9brIlBCVd7Tv97dKdSUlWM=;
	b=pnWDiFoH76kCc89FsxSl5yh/cbFjFtDaRmyHgGdFdSDIR4gX681+Pza4S43wyQL69g
	jv4UW0ih3UCASD5UvWWqVysVjWhhhhWHXLjoXdBNVAtXiBVlMwWsdCTDQiFjOD0MSDtn
	JQU8V45mw0GiAQCjkwjP9qdCZ4/+pYNHmcR5Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type;
	b=HcyKW2Sy+OF+ZY11tRqEViTuhOIvh5tywecI2lUrJey4tDpxUdB5tLj4s5Mk5UylWp
	LhIKhFnwgkYjtqyzU7NOqKreLX1iGYmasBxUskJTsKp2JnounHFrBPhSDwS/FmONJtfv
	bbbaqF2ztZP5wMCTtEYfmEsW0EhfIn4JXdfrk=
Received: by 10.227.129.76 with SMTP id n12mr15217694wbs.83.1294350136235;
	Thu, 06 Jan 2011 13:42:16 -0800 (PST)
Received: from [192.168.1.50] (c2433-1-88-160-112-182.fbx.proxad.net
	[88.160.112.182])
	by mx.google.com with ESMTPS id 11sm17138044wbi.12.2011.01.06.13.42.14
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 13:42:15 -0800 (PST)
Message-ID: <4D263735.2020109@gmail.com>
Date: Thu, 06 Jan 2011 22:42:13 +0100
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.1.16) Gecko/20101226 Iceowl/1.0b1 Icedove/3.0.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4D25FEC8.7020500@gmail.com>
	<4D260132.4050607@gmail.com>	<4D26077C.1060106@gmail.com>
	<4D261342.1000204@gmail.com>
In-Reply-To: <4D261342.1000204@gmail.com>
Content-Type: multipart/mixed; boundary="------------080005040803050002090109"
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Build failure on NetBSD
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
X-List-Received-Date: Thu, 06 Jan 2011 21:42:20 -0000

This is a multi-part message in MIME format.
--------------080005040803050002090109
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

> Looks like you actualy do have libdevmapper (I'm surprised it exists for
> NetBSD) but not the headers.

I'm not sure what it's for (I don't use LVM).  The utility dmsetup(8)
(ported from Linux?) requires it.

 > We should check for headers too.

Attached patch adds this.

Grégoire

--------------080005040803050002090109
Content-Type: text/x-patch;
 name="devmapper-header-check.diff"
Content-Transfer-Encoding: 8bit
Content-Disposition: attachment;
 filename="devmapper-header-check.diff"

=== modified file 'ChangeLog'
--- ChangeLog	2011-01-06 13:24:38 +0000
+++ ChangeLog	2011-01-06 21:27:31 +0000
@@ -1,3 +1,7 @@
+2011-01-06  Grégoire Sutre  <gregoire.sutre@gmail.com>
+
+	* configure.ac: Check for libdevmapper header.
+
 2011-01-06  Colin Watson  <cjwatson@ubuntu.com>
 
 	* tests/util/grub-shell.in: Set serial terminfo type to `dumb', to

=== modified file 'configure.ac'
--- configure.ac	2010-11-16 15:50:20 +0000
+++ configure.ac	2011-01-06 21:31:21 +0000
@@ -867,6 +867,12 @@ if test x"$enable_device_mapper" = xno ;
 fi
 
 if test x"$device_mapper_excuse" = x ; then
+  # Check for device-mapper header.
+  AC_CHECK_HEADER([libdevmapper.h], [],
+               [device_mapper_excuse="need libdevmapper header"])
+fi
+
+if test x"$device_mapper_excuse" = x ; then
   # Check for device-mapper library.
   AC_CHECK_LIB([devmapper], [dm_task_create], [],
                [device_mapper_excuse="need devmapper library"])


--------------080005040803050002090109--

