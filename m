Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VciWq-0003Ul-Cq
	for mharc-grub-devel@gnu.org; Sat, 02 Nov 2013 17:14:44 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38102)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VciWo-0003UZ-1e
	for grub-devel@gnu.org; Sat, 02 Nov 2013 17:14:42 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VciWm-0008W6-Rp
	for grub-devel@gnu.org; Sat, 02 Nov 2013 17:14:41 -0400
Received: from mail-vb0-x235.google.com ([2607:f8b0:400c:c02::235]:57871)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VciWm-0008Vz-MW
	for grub-devel@gnu.org; Sat, 02 Nov 2013 17:14:40 -0400
Received: by mail-vb0-f53.google.com with SMTP id i11so516745vbh.40
	for <grub-devel@gnu.org>; Sat, 02 Nov 2013 14:14:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=U16YJqM5FkuXVUTmLfLYQdipVKxaDIDoPg7tVP22uok=;
	b=b1fLW8nBf+8M8tV9KlXuBjCrk+RxKn5TFC7R0ig5LKmsB9tL0CIikAkIP1DnRQ3YFl
	gIohNjoszRxgPcIIxs05AXW/ubBc4u4ITLctjAqkl3sMPaIFX4aAQ6bUTBatET6d5sZo
	IvNK/inJfbTMLQL8dRp3RgagbmrE8ub+mRFtl3h5jdu7Goul5S3LzC65YWVoi0/T8bAe
	PB3AG0tHfjRlpBb8D2qtFcxBWwQivLCdu0wfL5FjYU+e4QPC8xr8n0DvtIOiJ5YsZsvI
	+ZjhYPutgtzDUD7EfUouFesXm2pETnO7nrrOKdeQy0skSWIIIeeP1Vsk9IA81ynB0w1C
	hx5Q==
MIME-Version: 1.0
X-Received: by 10.58.216.74 with SMTP id oo10mr5820117vec.0.1383426880246;
	Sat, 02 Nov 2013 14:14:40 -0700 (PDT)
Received: by 10.220.214.73 with HTTP; Sat, 2 Nov 2013 14:14:40 -0700 (PDT)
In-Reply-To: <CALUrRGd-rh9JLaWeMxnPpOXZP0ujyc9MFhAijEjxLtB-zh82=A@mail.gmail.com>
References: <CALUrRGd-rh9JLaWeMxnPpOXZP0ujyc9MFhAijEjxLtB-zh82=A@mail.gmail.com>
Date: Sat, 2 Nov 2013 15:14:40 -0600
Message-ID: <CALUrRGdLZxmvp_4R_eB=Ox0d7nJcegvz_LOrCi3U3K1qJyqH8g@mail.gmail.com>
Subject: Fwd: [grub-devel] error when compiling getroot
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c02::235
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
X-List-Received-Date: Sat, 02 Nov 2013 21:14:43 -0000

I'm getting the following error when compiling from latest git repo
(e7b66a28de17b085a9b71d6c500b0b139e94d818) on mipsel (loongson-2f):

gcc -DHAVE_CONFIG_H -I.          -Wall -W -I./include -DGRUB_UTIL=1
-DGRUB_LIBDIR=\"/usr/lib/grub\" -DLOCALEDIR=\"/usr/share/locale\"
-DGRUB_FILE=\"grub-core/osdep/getroot.c\" -I. -I. -I. -I. -I./include
-I./include -I./grub-core/lib/libgcrypt-grub/include
-I./grub-core/lib/libgcrypt-grub/src/  -I./grub-core/gnulib
-I./grub-core/gnulib                  -Wall -W -Wshadow
-Wold-style-definition -Wpointer-arith -Wundef -Wextra -Wattributes
-Wcast-align -Wchar-subscripts -Wcomment -Wdeprecated-declarations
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
-Wstrict-prototypes -Wpointer-sign -Werror  -Wno-undef
-Wno-sign-compare -Wno-unused -Wno-unused-parameter
-Wno-redundant-decls -Wno-unreachable-code -Wno-conversion
-Wno-old-style-definition -Wno-unsafe-loop-optimizations          -MT
grub-core/osdep/libgrubkern_a-getroot.o -MD -MP -MF
grub-core/osdep/.deps-util/libgrubkern_a-getroot.Tpo -c -o
grub-core/osdep/libgrubkern_a-getroot.o `test -f
'grub-core/osdep/getroot.c' || echo './'`grub-core/osdep/getroot.c
In file included from grub-core/osdep/getroot.c:2:0:
grub-core/osdep/linux/getroot.c: In function ?get_btrfs_fs_prefix?:
grub-core/osdep/linux/getroot.c:317:10: error: cast increases required
alignment of target type [-Werror=cast-align]
    nid = (grub_uint64_t *) (sargs.buf + 16);
          ^
grub-core/osdep/linux/getroot.c:319:9: error: cast increases required
alignment of target type [-Werror=cast-align]
    br = (struct grub_btrfs_root_backref *) (sargs.buf + 32);
         ^
grub-core/osdep/linux/getroot.c:345:10: error: cast increases required
alignment of target type [-Werror=cast-align]
    nid = (grub_uint64_t *) (sargs.buf + 16);
          ^
grub-core/osdep/linux/getroot.c:348:9: error: cast increases required
alignment of target type [-Werror=cast-align]
    ir = (struct grub_btrfs_inode_ref *) (sargs.buf + 32);
         ^
cc1: all warnings being treated as errors
make[2]: *** [grub-core/osdep/libgrubkern_a-getroot.o] Error 1
make[2]: Leaving directory
`/home/general/download/grub/grub-e7b66a28de17b085a9b71d6c500b0b139e94d818'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory
`/home/general/download/grub/grub-e7b66a28de17b085a9b71d6c500b0b139e94d818'
make: *** [all] Error 2

Any idea?

--
Javier.

