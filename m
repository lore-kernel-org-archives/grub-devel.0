Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Xe2Bg-0007mT-Ou
	for mharc-grub-devel@gnu.org; Tue, 14 Oct 2014 09:30:52 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40459)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xe2BZ-0007m8-1H
	for grub-devel@gnu.org; Tue, 14 Oct 2014 09:30:50 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xe2BU-0001Hk-MP
	for grub-devel@gnu.org; Tue, 14 Oct 2014 09:30:44 -0400
Received: from mail-qc0-x236.google.com ([2607:f8b0:400d:c01::236]:53245)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Xe2BU-0001Hf-CP
	for grub-devel@gnu.org; Tue, 14 Oct 2014 09:30:40 -0400
Received: by mail-qc0-f182.google.com with SMTP id i17so6681067qcy.13
	for <grub-devel@gnu.org>; Tue, 14 Oct 2014 06:30:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=Yaton68xRKj+TTqISFqm4yg+H9As52XACURMjLtDo1Q=;
	b=zUurhx7ThOpWhZX7oqq/3qhiHk56YtXGXTExVhgzP5HMzt2BGURtT3plCXYXCZJyQu
	sHkgoHdqtXe2iyqE9L/ti/DHywZnlrVLHnt5msjsz+H1VABhzrW0bjlRdKoke7xsXri0
	u/dLccJIrzsiiDBnarRmGPijh73gKQA47YDXgqMduPgZk1EmFaOyM/C3BmlULbnl/GxQ
	mhqqSDhhFpwuScx0G72Y2VABLlB0RHh7kK1NRT23CSnfLx+7GmM+WHEe6nivRxMpGIVB
	nSlOMYXF/Vmw/ffiZoOJiDVKnMm/9ORbpm32h3n9Z2z32duKPC/f8mIIZqJCm5fMBCoM
	IYxw==
MIME-Version: 1.0
X-Received: by 10.140.22.165 with SMTP id 34mr8894442qgn.16.1413293439889;
	Tue, 14 Oct 2014 06:30:39 -0700 (PDT)
Received: by 10.140.225.136 with HTTP; Tue, 14 Oct 2014 06:30:39 -0700 (PDT)
In-Reply-To: <20141014141443.10bac3ac@rsbsd.rsb>
References: <20141014141443.10bac3ac@rsbsd.rsb>
Date: Tue, 14 Oct 2014 17:30:39 +0400
Message-ID: <CAA91j0XXPx5OFYMqsw2gr5bZFdvE3kuShfsk=AO80YaPRvW8qA@mail.gmail.com>
Subject: Re: grub-core compile error on FreeBSD
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::236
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
X-List-Received-Date: Tue, 14 Oct 2014 13:30:51 -0000

On Tue, Oct 14, 2014 at 3:14 PM, Beeblebrox <zaphod@berentweb.com> wrote:
> Git repo is at latest head. compile fails due to "missing field 'componen=
ts' initializer":
>

And your compiler and version is ... ?

> gmake[2]: Entering directory '/asp/git/grub/grub-core'
> gmake  all-am
> gmake[3]: Entering directory '/asp/git/grub/grub-core'
> cc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include  -DGRUB_M=
ACHINE_PCBIOS=3D1 -DGRUB_MACHINE=3DI386_PC -m32 -nostdinc -isystem /usr/lib=
/include -DGRUB_FILE=3D\"loader/i386/pc/linux.c\" -I. -I. -I.. -I.. -I../in=
clude -I../include -I../grub-core/lib/libgcrypt-grub/src/     -Os -Wall -W =
-Wshadow -Wpointer-arith -Wundef -Wchar-subscripts -Wcomment -Wdeprecated-d=
eclarations -Wdisabled-optimization -Wdiv-by-zero -Wfloat-equal -Wformat-ex=
tra-args -Wformat-security -Wformat-y2k -Wimplicit -Wimplicit-function-decl=
aration -Wimplicit-int -Wmain -Wmissing-braces -Wmissing-format-attribute -=
Wmultichar -Wparentheses -Wreturn-type -Wsequence-point -Wshadow -Wsign-com=
pare
> -Wswitch -Wtrigraphs -Wunknown-pragmas -Wunused -Wunused-function -Wunuse=
d-label -Wunused-parameter -Wunused-value  -Wunused-variable -Wwrite-string=
s -Wnested-externs -Wstrict-prototypes -g -Wredundant-decls -Wmissing-proto=
types -Wmissing-declarations
>  -Wextra -Wattributes -Wendif-labels -Winit-self -Wint-to-pointer-cast -W=
invalid-pch -Wmissing-field-initializers -Wnonnull -Woverflow -Wvla -Wpoint=
er-to-int-cast -Wstrict-aliasing -Wvariadic-macros -Wvolatile-register-var =
-Wpointer-sign -Wmissing-include-dirs -Wmissing-prototypes -Wmissing-declar=
ations -Wformat=3D2 -march=3Di386 -m32 -freg-struct-return -mno-mmx -mno-ss=
e -mno-sse2 -mno-3dnow -fno-dwarf2-cfi-asm -fno-asynchronous-unwind-tables =
-fno-stack-protector -Werror     -ffreestanding   -MT loader/i386/pc/linux1=
6_module-linux.o -MD -MP -MF loader/i386/pc/.deps-core/linux16_module-linux=
.Tpo -c -o loader/i386/pc/linux16_module-linux.o `test -f 'loader/i386/pc/l=
inux.c' || echo './'`loader/i386/pc/linux.c
> loader/i386/pc/linux.c:391:54: error: missing field 'components' initiali=
zer
>       [-Werror,-Wmissing-field-initializers]
>   struct grub_linux_initrd_context initrd_ctx =3D { 0, };
>                                                      ^
> 1 error generated.
> Makefile:33097: recipe for target 'loader/i386/pc/linux16_module-linux.o'=
 failed
> gmake[3]: *** [loader/i386/pc/linux16_module-linux.o] Error 1
> gmake[3]: Leaving directory '/asp/git/grub/grub-core'
> Makefile:22888: recipe for target 'all' failed
> gmake[2]: *** [all] Error 2
> gmake[2]: Leaving directory '/asp/git/grub/grub-core'
> Makefile:11537: recipe for target 'all-recursive' failed
> gmake[1]: *** [all-recursive] Error 1
> gmake[1]: Leaving directory '/asp/git/grub'
> Makefile:3933: recipe for target 'all' failed
> gmake: *** [all] Error 2
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

