Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VkHTf-0005Hv-Dn
	for mharc-grub-devel@gnu.org; Sat, 23 Nov 2013 12:58:43 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47737)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkHTY-0005Fs-DJ
	for grub-devel@gnu.org; Sat, 23 Nov 2013 12:58:41 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkHTT-0007Be-20
	for grub-devel@gnu.org; Sat, 23 Nov 2013 12:58:36 -0500
Received: from mail-qe0-x233.google.com ([2607:f8b0:400d:c02::233]:36758)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsb@berentweb.com>) id 1VkHTS-0007BY-TF
	for grub-devel@gnu.org; Sat, 23 Nov 2013 12:58:30 -0500
Received: by mail-qe0-f51.google.com with SMTP id 1so17024qee.38
	for <grub-devel@gnu.org>; Sat, 23 Nov 2013 09:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=berentweb.com; s=google;
	h=mime-version:reply-to:sender:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=BZpJPHkZ9KqSSDLboTyW3erkL+lC3iqxwzZmDIbVV/Q=;
	b=N23OHaa9i8uW8PTnL39G/2K4RRS2nWhnRG8NbJNYPJIMAk4jeJ33m3IB3L9toBLGTa
	OBCYN4EhdTZ4+FW++i1y7XqRX2lIlIIXsh9cU70NCocFF/d2Ewzn7NrCJlbsnJLvedsH
	diYI1QhABYF04fzQXg1qlj7mgLyghuQi/SyeM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:reply-to:sender:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=BZpJPHkZ9KqSSDLboTyW3erkL+lC3iqxwzZmDIbVV/Q=;
	b=UofgtHPvXBd7HNoJxIwtEVhjcunwD4QH/N2gij7eAMJqZFtmsUnkRwmnGho5vFlulC
	jP+sqBeqGUxw2g19F581k8UPHs7tdo/H4nvgun/mLT5H4w9NOLrAIlB7JeqVE8XVys1B
	76a77i5P6JdlZGqnH2rh6dwI4TAeYOeEFRjnoyVU7LJOMmxyoaqen199TgeP1xCmBJEt
	6KauDCn4dpc7Jyz8Ze/rYV1zEl8ugAz6BTfyy/8Bh4kHk2GEbyearA9GsiI9j9ktLHxn
	KOhLlouoZk2HmUEkf6w2eNvHCGSu7aBi4Mlp7PLouw/IYhW9FGw0QHXeahgV88JrBt+B
	XZUA==
X-Gm-Message-State: ALoCoQmPYgFgez8o6Aj+jUvmX9ZefpmQ1ywpFn7IPipx3HaHoDWFNS219Nsc0PE1v4G+6HgOWmYM
MIME-Version: 1.0
X-Received: by 10.49.15.5 with SMTP id t5mr32332287qec.38.1385229509981; Sat,
	23 Nov 2013 09:58:29 -0800 (PST)
Sender: rsb@berentweb.com
Received: by 10.224.122.19 with HTTP; Sat, 23 Nov 2013 09:58:29 -0800 (PST)
X-Originating-IP: [83.66.209.47]
In-Reply-To: <CAPSTskuxoL6H+41SYsmxiDh4srVF2Lj++yJd70mv6YoUpR+_pg@mail.gmail.com>
References: <CAPSTsksnEsjLfhjzT1+mXhFmwc4DpiAEQq4eg6Aiyxevfdua_A@mail.gmail.com>
	<CAPSTskuZ2nHt6iKHfgFfWeBxpRyuqPmyXHd3AYCr1muaua+H7w@mail.gmail.com>
	<CAPSTskthox0_u0FUsMFZiazwf9MhBBFkgXmK031uOgf+hD6HVA@mail.gmail.com>
	<CAPSTsksdrJGFik68s-GrHPdPyCqo5xPPkn9HMOQPVa67S+-dMw@mail.gmail.com>
	<CAPSTskvHOU2PPfXgH3CE1_QNOfq4LZ6KS8sgeHX7DECwcOUjuA@mail.gmail.com>
	<CAPSTskuxoL6H+41SYsmxiDh4srVF2Lj++yJd70mv6YoUpR+_pg@mail.gmail.com>
Date: Sat, 23 Nov 2013 19:58:29 +0200
X-Google-Sender-Auth: R5VscjhymGe0RF6zsWhRy-xqeeI
Message-ID: <CAPSTskv_iBPV=LPnq09yTpUXTjqhZKOcfgjFOCqOEcf34Y+vaA@mail.gmail.com>
Subject: Re: grub2 boot root-on-zfs errors
From: Beeblebrox <zaphod@berentweb.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c02::233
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
X-List-Received-Date: Sat, 23 Nov 2013 17:58:41 -0000

It seems I made a mistake in my previous post. I should have included
a previous warning code as well (just in case.)Correction as to where
compile breaks:

  cc -DHAVE_CONFIG_H  -I../grub-core/efiemu/runtime
-DGRUB_FILE=\"efiemu/runtime/efiemu.S\" -I. -I. -I.. -I.. -I../include
-I../include -I../grub-core/lib/libgcrypt-grub/include
-I../grub-core/lib/libgcrypt-grub/src/ -m64 -Wall -Werror -nostdlib
-O2 -mcmodel=large -mno-red-zone -c -o efiemu64_s.o
efiemu/runtime/efiemu.S || exit 1; \
fi
rm -f efiemu64.o; \
if test "x0" = x1; then \
  rm -f efiemu64.o.bin; \
  cc -m64 -Wl,-r -nostdlib -o efiemu64.o.bin efiemu64_c.o efiemu64_s.o
|| exit 1; \
   -felf64 -nu -nd efiemu64.o.bin efiemu64.o || exit 1; \
  rm -f efiemu64.o.bin; \
else \
  cc -m64 -Wl,-melf_x86_64 -nostdlib -Wl,-r -o efiemu64.o efiemu64_c.o
efiemu64_s.o || exit 1; \
  if test ! -z ""; then  efiemu64.o || (rm -f efiemu64.o; exit 1); fi; \
fi
/usr/bin/ld: unrecognised emulation mode: elf_x86_64
Supported emulations: elf_x86_64_fbsd elf_i386_fbsd
cc: error: linker command failed with exit code 1 (use -v to see invocation)
gmake[3]: [efiemu64.o] Error 1 (ignored)
gmake[3]: Leaving directory `/asp/git/grub/grub-core'
gmake[2]: Leaving directory `/asp/git/grub/grub-core'
Making all in po
gmake[2]: Entering directory `/asp/git/grub/po'
gmake[2]: Leaving directory `/asp/git/grub/po'
Making all in docs
gmake[2]: Entering directory `/asp/git/grub/docs'
Updating ./version.texi
restore=: && backupdir=".am$$" && \
am__cwd=`pwd` && CDPATH="${ZSH_VERSION+.}:" && cd . && \
rm -rf $backupdir && mkdir $backupdir && \
if (/usr/local/bin/makeinfo --version) >/dev/null 2>&1; then \
  for f in grub.info grub.info-[0-9] grub.info-[0-9][0-9] grub.i[0-9]
grub.i[0-9][0-9]; do \
    if test -f $f; then mv $f $backupdir; restore=mv; else :; fi; \
  done; \
else :; fi && \
cd "$am__cwd"; \
if /usr/local/bin/makeinfo   -I . \
 -o grub.info grub.texi; \
then \
  rc=0; \
  CDPATH="${ZSH_VERSION+.}:" && cd .; \
else \
  rc=$?; \
  CDPATH="${ZSH_VERSION+.}:" && cd . && \
  $restore $backupdir/* `echo "./grub.info" | sed 's|[^/]*$||'`; \
fi; \
rm -rf $backupdir; exit $rc
Bus error (core dumped)
Bus error (core dumped)
gmake[2]: *** [grub.info] Error 138
gmake[2]: Leaving directory `/asp/git/grub/docs'
gmake[1]: *** [all-recursive] Error 1
gmake[1]: Leaving directory `/asp/git/grub'
gmake: *** [all] Error 2

