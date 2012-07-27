Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Sutqs-0005My-JB
	for mharc-grub-devel@gnu.org; Fri, 27 Jul 2012 19:21:46 -0400
Received: from eggs.gnu.org ([208.118.235.92]:36398)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Sutqq-0005L0-6t
	for grub-devel@gnu.org; Fri, 27 Jul 2012 19:21:45 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Sutqo-0004zF-GZ
	for grub-devel@gnu.org; Fri, 27 Jul 2012 19:21:44 -0400
Received: from mail-wi0-f169.google.com ([209.85.212.169]:58827)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Sutqo-0004yI-A4
	for grub-devel@gnu.org; Fri, 27 Jul 2012 19:21:42 -0400
Received: by wibhm2 with SMTP id hm2so1019306wib.0
	for <grub-devel@gnu.org>; Fri, 27 Jul 2012 16:21:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=Em9sdXJOAZwHaDRtWa8MRu7W5P4jCfQTTbTZK5LxnuY=;
	b=iszyITl9+WEBScjQEOM7LdIlnsEl4sy71VvFUDNaol9XLgL6xmEmAsGK6HTXJadQC2
	+uua4GYbWPsKZUY66es5HCBT2nhWr3iKiUmZt3TpU4eUYX47qp4w0ARRTMto+m38Crva
	z/tFgzBcElmWbr3zEW7k1rfPoKiSzdDkOydbtDCtHil97V/mfBmkXBUoPQ3ostOq+Csj
	HNm/QlBe2W0ROq3VwAE+5BaLLtY3lXhZE6yGuKXLx5jXcbPKw99QiZ+gY9kx6efsNdYM
	qHjVU3J2WqjlXQwluf4O5UsMBJiaCPifsD7LFMV/RwUM+tyBezYZJ0XLdwl2ta/Bg+UY
	Evuw==
Received: by 10.180.79.229 with SMTP id m5mr9823147wix.13.1343431301522;
	Fri, 27 Jul 2012 16:21:41 -0700 (PDT)
Received: from [192.168.1.37] (c2433-1-88-160-112-182.fbx.proxad.net.
	[88.160.112.182])
	by mx.google.com with ESMTPS id ef5sm1296399wib.3.2012.07.27.16.21.40
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 27 Jul 2012 16:21:41 -0700 (PDT)
Message-ID: <50132283.8060907@gmail.com>
Date: Sat, 28 Jul 2012 01:21:39 +0200
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:10.0.4) Gecko/20120510 Icedove/10.0.4
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: [build failure] GCC 4.1.3 support?
References: <501312ED.9050004@gmail.com>
In-Reply-To: <501312ED.9050004@gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.169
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
X-List-Received-Date: Fri, 27 Jul 2012 23:21:45 -0000

More data, this time on Debian GNU/Linux (squeeze) amd64.

- successful build with GCC 4.4.5
- build failure with GCC 4.3.5

The failure with GCC 4.3.5 is:

make[2]: Entering directory `/tmp/grub-2.00'
gcc-4.3 -DHAVE_CONFIG_H -I.   -Wall -W -I./include -DGRUB_UTIL=1 
-DGRUB_LIBDIR=\"/usr/local/lib/grub\" 
-DLOCALEDIR=\"/usr/local/share/locale\" -DGRUB_FILE=\"util/misc.c\" -I. 
-I. -I. -I. -I./include -I./include  -I./grub-core/gnulib 
-I./grub-core/gnulib                -Wall -W -Wshadow 
-Wold-style-definition -Wpointer-arith -Wundef -Wextra -Waddress 
-Wattributes -Wcast-align -Wchar-subscripts -Wcomment 
-Wdeprecated-declarations -Wdisabled-optimization -Wdiv-by-zero 
-Wempty-body -Wendif-labels -Wfloat-equal -Wformat-extra-args 
-Wformat-security -Wformat-y2k -Wimplicit 
-Wimplicit-function-declaration -Wimplicit-int -Winit-self 
-Wint-to-pointer-cast -Winvalid-pch -Wmain -Wmissing-braces 
-Wmissing-field-initializers -Wmissing-format-attribute 
-Wmissing-noreturn -Wmultichar -Wnonnull -Woverflow -Wparentheses 
-Wpointer-arith -Wpointer-to-int-cast -Wreturn-type -Wsequence-point 
-Wshadow -Wsign-compare -Wstrict-aliasing -Wswitch -Wtrigraphs -Wundef 
-Wunknown-pragmas -Wunused -Wunused-function -Wunused-label 
-Wunused-parameter -Wunused-value  -Wunused-variable -Wvariadic-macros 
-Wvolatile-register-var -Wwrite-strings -Wnested-externs 
-Wstrict-prototypes -Wpointer-sign -Werror  -Wno-undef -Wno-sign-compare 
-Wno-unused -Wno-unused-parameter -Wno-redundant-decls 
-Wno-unreachable-code -Wno-conversion -Wno-old-style-definition 
-Wno-unsafe-loop-optimizations               -MT 
util/libgrubkern_a-misc.o -MD -MP -MF 
util/.deps-util/libgrubkern_a-misc.Tpo -c -o util/libgrubkern_a-misc.o 
`test -f 'util/misc.c' || echo './'`util/misc.c
cc1: warnings being treated as errors
cc1: error: -funit-at-a-time is required for inlining of functions that 
are only called once
make[2]: *** [util/libgrubkern_a-misc.o] Error 1
make[2]: Leaving directory `/tmp/grub-2.00'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/tmp/grub-2.00'
make: *** [all] Error 2

Grégoire

