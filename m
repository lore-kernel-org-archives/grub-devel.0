Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YFhqz-0003ZW-Tl
	for mharc-grub-devel@gnu.org; Mon, 26 Jan 2015 06:29:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47658)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YFhqy-0003VR-2V
	for grub-devel@gnu.org; Mon, 26 Jan 2015 06:29:13 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YFhqx-00072E-At
	for grub-devel@gnu.org; Mon, 26 Jan 2015 06:29:12 -0500
Received: from mail-qc0-x22b.google.com ([2607:f8b0:400d:c01::22b]:35323)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1YFhqx-000728-76
	for grub-devel@gnu.org; Mon, 26 Jan 2015 06:29:11 -0500
Received: by mail-qc0-f171.google.com with SMTP id s11so6390728qcv.2
	for <grub-devel@gnu.org>; Mon, 26 Jan 2015 03:29:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=mI8ZfmxswzFuax+qIYHcv8aFwbMQ8AyMycUmKsk7bCo=;
	b=UuQiIDqIot8r1MgpNlzZiVvcMpb3IsQUVX0ib/Inxl+aK8YuR3ros7yh/tLVSTiH0H
	L7582CgkxZVuhxix2xnr7ih46Lmi/sAhPDBTOSi+f1OaedwNG4mdSCnKcUAGIiHSS4Ah
	/y8bbmQGWtFIt8DaaEewP8JUKP/VHuTwpu9gYjUorMtWkB/E6NgNENPqESdaZ4350K8t
	kyqRYK2KzJ/lLWiWHigbh3Rm1HbG2gQvtwfgOU8YdfyzGXxw6k4StYi3AqaEIwHkZy0Q
	/ebUzkO8p8f3N/3Jd/SU5JHdOQVAlre1FhdV9BNZcbpGuWxP5a4qvinuGWr6DcKerDp9
	YKww==
MIME-Version: 1.0
X-Received: by 10.140.18.131 with SMTP id 3mr38100217qgf.50.1422271750650;
	Mon, 26 Jan 2015 03:29:10 -0800 (PST)
Received: by 10.140.142.206 with HTTP; Mon, 26 Jan 2015 03:29:10 -0800 (PST)
Date: Mon, 26 Jan 2015 14:29:10 +0300
Message-ID: <CAA91j0WwdvBfzPGvh3ioycGC9SqVShtinkd26xMN7mZ_WAdnFQ@mail.gmail.com>
Subject: configure.ac: Always add -D_FILE_OFFSET_BITS=64.
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::22b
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
X-List-Received-Date: Mon, 26 Jan 2015 11:29:13 -0000

> +CPPFLAGS="$CPPFLAGS -D_FILE_OFFSET_BITS=64"
> +HOST_CPPFLAGS="$HOST_CPPFLAGS -D_FILE_OFFSET_BITS=64"


We already have them unconditionally in config.h. This is confusing;
may be remove them from this file. OTOH we have AC_LARGEFILES that is
expected to figure out proper options (although I believe for now
there is just one system that needs it).


This all looks rather messy.

