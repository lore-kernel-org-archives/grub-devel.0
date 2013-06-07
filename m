Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ul1VN-0003g7-H3
	for mharc-grub-devel@gnu.org; Fri, 07 Jun 2013 14:35:17 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54756)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Ul1VK-0003fz-7o
	for grub-devel@gnu.org; Fri, 07 Jun 2013 14:35:16 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Ul1VH-0004IV-QE
	for grub-devel@gnu.org; Fri, 07 Jun 2013 14:35:14 -0400
Received: from mail-pb0-x231.google.com ([2607:f8b0:400e:c01::231]:48580)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1Ul1VH-0004IO-K1
	for grub-devel@gnu.org; Fri, 07 Jun 2013 14:35:11 -0400
Received: by mail-pb0-f49.google.com with SMTP id jt11so5026751pbb.36
	for <grub-devel@gnu.org>; Fri, 07 Jun 2013 11:35:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=NWjyIlacmsqXkWBmLHjmfL6XNL/lr+392lW1pN8JPPA=;
	b=knUOXIAUEB9tSDMe3VnS11xAvv0WRcBq5QaqD2oP+qpLS+sxumDbdwsyw3ZgYaaizO
	8O0+O0PE3gbr/OwN/mY3fBUPhbFULWPBHklVFK04cWHmCY51INY+IGbwC3VOMcUp98Hs
	6J3mFjo3Dh5Zg0szbtrDnGoBpAlwvM1XSLjD1MXTp0a+orEnEnhsXyBbmljkfTkPDINb
	09gODPpouMGnx4GeJpZ//P5ASkQ/cc5+g4Zi5+H7pvzRImfr9Fhj7/JPHClwEKsSzkzL
	RarlODn1pxUlZ2BfT0uTZGxZFuIGm8Mot1WK716fx/o2tpMaKTtVtl+3GUtwxeEyUuse
	FdNw==
MIME-Version: 1.0
X-Received: by 10.68.247.101 with SMTP id yd5mr44883906pbc.57.1370630110866;
	Fri, 07 Jun 2013 11:35:10 -0700 (PDT)
Received: by 10.70.4.67 with HTTP; Fri, 7 Jun 2013 11:35:10 -0700 (PDT)
In-Reply-To: <20130607222002.6d37ec61@opensuse.site>
References: <CAEvUa7ki25JDVF_QQnNsVDwWvkpzvd0xBZpTF1EzVqoLvaFx0w@mail.gmail.com>
	<20130607222002.6d37ec61@opensuse.site>
Date: Fri, 7 Jun 2013 14:35:10 -0400
Message-ID: <CAEvUa7knKT=PJoHQMs8SrBDCW9Hi0+fXNTdL1NJ__0+s0tQcOQ@mail.gmail.com>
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
X-List-Received-Date: Fri, 07 Jun 2013 18:35:16 -0000

Hi,

On Fri, Jun 7, 2013 at 2:20 PM, Andrey Borzenkov <arvidjaar@gmail.com> wrote:
> But FREETYPE cannot be anything than freetype-config, can it? Do you
> actually have situation when AC_CHECK_PROGS([FREETYPE],
> [freetype-config]) succeeds but call to freetype-config fails?

In my case, I noticed this issue while attempting to cross-compile
GRUB for another system. It needs to use the cross-compiled freetype
configuration, but the build system has its native freetype-config
installed as well.  Using a variable here allowed me to specify the
correct freetype-config as per the usual AC_CHECK_PROGS behavior.

This isn't a big problem since I am able to build on the target system
as well, but it would be nice to have working out of the box.

Thanks.

David

