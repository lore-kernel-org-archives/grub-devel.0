Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nwvlc-00014w-JS
	for mharc-grub-devel@gnu.org; Wed, 31 Mar 2010 07:07:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nwvlb-00014H-8i
	for grub-devel@gnu.org; Wed, 31 Mar 2010 07:07:23 -0400
Received: from [140.186.70.92] (port=54923 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NwvlY-000149-Ct
	for grub-devel@gnu.org; Wed, 31 Mar 2010 07:07:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1NwvlV-00022P-O4
	for grub-devel@gnu.org; Wed, 31 Mar 2010 07:07:20 -0400
Received: from mail-pz0-f191.google.com ([209.85.222.191]:41500)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bvk.groups@gmail.com>) id 1NwvlV-00021w-J7
	for grub-devel@gnu.org; Wed, 31 Mar 2010 07:07:17 -0400
Received: by pzk29 with SMTP id 29so5078381pzk.27
	for <grub-devel@gnu.org>; Wed, 31 Mar 2010 04:07:15 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:received:message-id
	:subject:from:to:content-type;
	bh=dDAAxElz2SnyIyWFY6xs0hNdAooDkIx2WLE0fGgw7mQ=;
	b=ovpymj7COdZQ6KEJLg6JAXpBwiNoDhimbRvTl2isQIy87Yme8UXF+0fv19jWynO269
	mCNvlirLXYWKIfcMgWTYQr0csiZOfqLqT9E3aT3w7zwbOxStfoBP3zREwbop9FPUD3lk
	HfVsLR6W/jX6JUIQSPp8BFlfMd4VTG3lWna/g=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=ALh//QLBJfsa5gbJ4I1epyTRGyQ5PvDEAfVYwxJ/Lyfv305nEbaygTpflMWdqeN+be
	430rBpUltEx80TSAp8THoW+D6ROgUz6PnKge9WzwT9cUn/5VQGzZtSaHWDoeY+pEfTl2
	rK7v2cKAqNf5ayRB1F+DoSJiLq99FW0bjsj3E=
MIME-Version: 1.0
Received: by 10.114.133.12 with HTTP; Wed, 31 Mar 2010 04:07:15 -0700 (PDT)
Date: Wed, 31 Mar 2010 16:37:15 +0530
Received: by 10.114.162.25 with SMTP id k25mr74924wae.163.1270033635865; Wed, 
	31 Mar 2010 04:07:15 -0700 (PDT)
Message-ID: <u2td019d53c1003310407o107e730fjbdc23d855c4374ed@mail.gmail.com>
From: BVK Chaitanya <bvk.groups@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: New build system for GRUB
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 31 Mar 2010 11:07:23 -0000

Hi,


New automake based build system for GRUB is now available in
branches/automake branch.  Build system now has new dependency on GNU
Automake and GNU Autogen.  Autogen is used to convert a modules.def
definitions file into an automake makefile (modules.am) which is
included by Makefile.am

This modules.def definitions file is specially tailored to meet the
needs of GRUB requirements.  For example GRUB requirements includes,

1.  Some module FOO should be built only on, say i386-pc, i386-qemu,
i386-coreboot, but not on others.

This can be specified in modules.def file as,

module = {
  name = FOO;
  source = foo.c;
  i386-pc;
  i386-qemu;
  i386-coreboot;
};

There are tags for each platform, and we can have tags for groups of
platforms, like i386 to mean i386-*, x86 to mean i386-* and x86_64-*,
etc.

2.  Some module BAR should be built with files efi/xyz.c efi/bar.c
when built for x86 efi platforms, ieee1275/bar.c for sparc-ieee275,
and bar.c for the rest of platforms.

This can be specified in modules.def file as,

module = {
  name = BAR;
  source = bar.c;

  x86-efi = efi/bar.c;
  x86-efi = efi/xyz.c;

  sparc-ieee1275 = ieee1275/bar.c;

  common;
};


Notice that tags can be used not just to enable the module for a
platform, but also to list the source files too, if necessary.  For
platforms that are enabled without explicit sources (in the example,
common tag enables all platforms), sources listed under "source" name
will be used.

Note that we can have multiple source files embedded in quotes on single line.

3.  Different flags are for different builds.

This is achieved as:

module = {
  name = BAZ;
  source = baz.c;

  cppflags = -Iincludedir;

  i386_cppflags = -Ii386_includes;
};

I believe this is self explanatory.



Though I started for above goals in mind, I ended up extending it for
other GRUB components also (i.e, .img files, scripts, programs,
libraries, test scripts and test programs, man pages).  Please go
through modules.am and grub-core/modules.am files for the examples.

This GNU Autogen definitions is processed with a template file,
Makefile.tpl generated by gentpl.rb script.  Let me know your
comments.




thanks,
-- 
bvk.chaitanya


