Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gdd6s-0005cP-3v
	for mharc-grub-devel@gnu.org; Sun, 30 Dec 2018 10:34:38 -0500
Received: from eggs.gnu.org ([208.118.235.92]:41287)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1gdd6p-0005bT-3N
	for grub-devel@gnu.org; Sun, 30 Dec 2018 10:34:37 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1gdd6l-00028g-1H
	for grub-devel@gnu.org; Sun, 30 Dec 2018 10:34:35 -0500
Received: from smtp1-g21.free.fr ([212.27.42.1]:49143)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julien.robin28@free.fr>)
	id 1gdd6k-00027L-Nc
	for grub-devel@gnu.org; Sun, 30 Dec 2018 10:34:30 -0500
Received: from [192.168.28.30] (unknown [86.74.176.27])
	(Authenticated sender: julien.robin28)
	by smtp1-g21.free.fr (Postfix) with ESMTPSA id C9164B0051B
	for <grub-devel@gnu.org>; Sun, 30 Dec 2018 16:34:27 +0100 (CET)
From: Julien ROBIN <julien.robin28@free.fr>
Subject: GRUB rebuild without -fno-PIC and -fno-pie / -fno-PIE options for ARM
	64 (Qualcomm EFI)
To: grub-devel@gnu.org
Message-ID: <c4587c8a-e924-f0a4-acdd-57b74c09b8a4@free.fr>
Date: Sun, 30 Dec 2018 16:34:24 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; WOW64; rv:60.0) Gecko/20100101
	Thunderbird/60.4.0
MIME-Version: 1.0
Content-Type: multipart/alternative;
	boundary="------------27CFE34BDA8D0295D5B7B8E5"
Content-Language: en-US
X-detected-operating-system: by eggs.gnu.org: Windows NT kernel [generic]
	[fuzzy]
X-Received-From: 212.27.42.1
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 30 Dec 2018 15:34:37 -0000

This is a multi-part message in MIME format.
--------------27CFE34BDA8D0295D5B7B8E5
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hello everybody,

I feel sorry to mail everyone and I hope this won't disturb too much=20
people. But I'm stuck and I'm pretty sure your help will be valuable.


_*First I would like to give all the information :*_

I have a laptop computer (Asus Novago, TP370QL) running on an ARM64=20
platform (Qualcomm Snapragon 835), with UEFI support, Secure Boot=20
disabled, and "Boot USB First" enabled. It's a laptop shaped smart-phone=20
that has the same features that a standard x86_64-efi computer.

It's delivered with Windows 10 Pro on it, installed in the exact same=20
way that on a x86_64-efi computer (same partitions scheme, ESP,=20
recovery, same files etc... just it's aarch64 built instead of x86_64).

I have a working USB re-installation media (that can be booted trough=20
EFI) and I already successfully cleared the entire disk (like dd=20
if=3D/dev/zero of=3D/dev/sda but with Windows "diskpart" and "clean"=20
commands). And of course the re-installation media is working - if not I=20
would have been really disappointed ;)

I'm also able to boot EFI files on it, I just have to ensure the USB=20
disk (or SD card) has GPT partitionning, at least 1 partition that is=20
ESP type, and FAT32 formatted, containing a "/efi/boot/bootaa64.efi"=20
file that the computer will execute at startup.

Is some of you are interested in seeing what it looks like :=20
http://image.noelshack.com/fichiers/2018/52/6/1546083005-infact.png


_*My problem :*__*
*_

GRUB doesn't work (it freezes on the "Asus" logo and I have to force=20
shutdown the computer by pressing the power button 5 seconds). Same=20
problem for GRUB versions used in Debian, Ubuntu, even Buster and 18.10=20
versions (using 4.18 kernel, where all the Qualcomm things are now=20
mainlined).

And by seeing what are the gcc used options for GRUB, and comparing=20
those options with the ones that are used for the working "UEFI-SIMPLE"=20
(https://github.com/pbatard/uefi-simple), I found that the -fno-PIE,=20
-fno-pie, and -fno-pic and -fno-PIC options shouldn't be used ! The=20
default compiler behavior is the right one (-fPIC and -fPIE are enabled=20
by default) but grub Makefiles are disabling it. And it does not work on=20
this computer when disabled. If one of the "-fno-PIE -fno-pie -fno-pic=20
-fno-PIC" are used, the computer won't be able to start the resulting=20
UEFI-SIMPLE efi file.

The "-no-pie" option, however, isn't causing any problem (and can be=20
used in parallel of -fPIC and -fPIE option, even if it sound pretty=20
strange : the resulting UEFI-SIMPLE efi file is still working that way).=20
As I understand, those options are dealing with Global Offset Tables=20
(GOT) with more information here :=20
https://en.wikipedia.org/wiki/Position-independent_code


_*What I did and where I'm stuck :*_

I'm trying to create a GRUB efi file that my ARM64 computer will be able=20
to execute, even if the first result is a working error message ! I=20
would then be happy because I will then manage to reconfigure things in=20
order to make the debian installer to start with this grub file. Having=20
grub to work on this computer is my quest, today. In order to test what=20
should happen when it will be working, I already did that on a=20
x86_64-efi computer (and I got an error message and a grub-rescue line=20
but that's fine).

I downloaded the grub source code here :=20
ftp://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz

And I found an ARM64 computer already working on Linux (Debian 9) on=20
"Scaleway" provider, in order to build things in an easy way.

By running ./configure command, then make -j 4, and by playing with=20
grub-install, it's giving an EFI file that my arm64 computer won't boot=20
(freeze). So I tried to modify the "configure" file by commenting lines=20
26055, 26056, 26057, then 26116, 26117.

    # Need that, because some distributions ship compilers that include
    # `-fPIE' or '-fpie' and '-pie' in the default specs.
    # if [ x"$pie_possible" =3D xyes ]; then
    #=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -fno-PIE -fno-pie"
    # fi


    if ( test x$target_cpu =3D xmips || test x$target_cpu =3D xmipsel ||
    test x$target_cpu =3D xarm64 ) && test "x$grub_cv_cc_target_clang" =3D
    xyes ; then
     =C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -fPIC"
    #elif [ x"$pic_possible" =3D xyes ]; then
    #=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -fno-PIC"
    fi

Disabling those options are making, by default, the -fPIE and -fPIC=20
flags active. This is not compatible with the mcmodel=3Dlarge flag, so I=20
disabled it too, in conf/Makefile.common : 17, 18, 19

    #if COND_arm64
    #=C2=A0 CFLAGS_PLATFORM +=3D -mcmodel=3Dlarge
    #endif

However, disabling only the -mcmodel=3Dlarge flag, with no other=20
modification, is already giving an error at the end of the build=20
process, when trying to transform the xxx.module files into xxx.mod files=
.

    TARGET_OBJ2ELF=3D sh genmod.sh moddep.lst disk.module
    build-grub-module-verifier disk.mod
    build-grub-module-verifier: error: relocation 0x113 is not module-loc=
al.

Removing the -fno-PIC, -fno-PIE and -fno-pie flags then leads to a=20
different error, at the end too.

    TARGET_OBJ2ELF=3D sh genmod.sh moddep.lst acpi.module
    build-grub-module-verifier acpi.mod
    build-grub-module-verifier: error: LD64_GOT_LO12_NC without matching
    ADR_GOT_PAGE.

Enabling the -fpic and -fpie flags (lower case) is leading to another=20
error :

    _GLOBAL_OFFSET_TABLE_ in acpi is not defined
    _GLOBAL_OFFSET_TABLE_ in affs is not defined
    _GLOBAL_OFFSET_TABLE_ in afs is not defined
    _GLOBAL_OFFSET_TABLE_ in [...] is not defined
    [...]

I also tried to remove the -no-pie flag but it makes another flag=20
(-Wl,-r) incompatible. When I removed the -r flag to the linker, I got=20
sooner build errors when trying to create *.module files from *.o files

    gcc [...] -o disk.module lib/disk_module-disk.o

    /usr/bin/ld: warning: cannot find entry symbol _start; defaulting to
    00000000004004e0

    lib/disk_module-disk.o: In function `grub_disk_cache_invalidate':
    /home/debian/grub-2.02/grub-core/lib/disk.c:42: undefined reference
    to `grub_disk_cache_table'
    /home/debian/grub-2.02/grub-core/lib/disk.c:48: undefined reference
    to `grub_free'

    [...and lot of others 'undefined reference' errors...]

So here I'm stuck ! Despite the days I spent on this, I'm definitely not=20
able to deal with those flags as finely as you, developers, seemed to=20
enable it or disable it in different portions of the grub's code.

Can someone help me in this quest of having grub working on those=20
Qualcomm ARM64 laptops ? I think the initial mission is to re-enable the=20
-fPIC and -fPIE flags but it's like this missions implies others=20
missions to succeed.

Thank you (very) much in advance for your help !

Best regards,
Julien ROBIN


--------------27CFE34BDA8D0295D5B7B8E5
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"content-type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body text=3D"#000000" bgcolor=3D"#FFFFFF">
    <p>Hello everybody,</p>
    <p>I feel sorry to mail everyone and I hope this won't disturb too
      much people. But I'm stuck and I'm pretty sure your help will be
      valuable.<br>
    </p>
    <p><br>
    </p>
    <p><u><b>First I would like to give all the information :</b></u><br>
    </p>
    <p>I have a laptop computer (Asus Novago, TP370QL) running on an
      ARM64 platform (Qualcomm Snapragon 835), with UEFI support, Secure
      Boot disabled, and "Boot USB First" enabled. It's a laptop shaped
      smart-phone that has the same features that a standard x86_64-efi
      computer.<br>
    </p>
    <p>It's delivered with Windows 10 Pro on it, installed in the exact
      same way that on a x86_64-efi computer (same partitions scheme,
      ESP, recovery, same files etc... just it's aarch64 built instead
      of x86_64). <br>
    </p>
    <p>I have a working USB re-installation media (that can be booted
      trough EFI) and I already successfully cleared the entire disk
      (like dd if=3D/dev/zero of=3D/dev/sda but with Windows "diskpart" a=
nd
      "clean" commands). And of course the re-installation media is
      working - if not I would have been really disappointed ;)<br>
    </p>
    <p>I'm also able to boot EFI files on it, I just have to ensure the
      USB disk (or SD card) has GPT partitionning, at least 1 partition
      that is ESP type, and FAT32 formatted, containing a
      "/efi/boot/bootaa64.efi" file that the computer will execute at
      startup.</p>
    <p>Is some of you are interested in seeing what it looks like : <a
        class=3D"moz-txt-link-freetext"
href=3D"http://image.noelshack.com/fichiers/2018/52/6/1546083005-infact.p=
ng">http://image.noelshack.com/fichiers/2018/52/6/1546083005-infact.png</=
a><br>
    </p>
    <p><br>
    </p>
    <p><u><b>My problem :</b></u><u><b><br>
        </b></u></p>
    <p>GRUB doesn't work (it freezes on the "Asus" logo and I have to
      force shutdown the computer by pressing the power button 5
      seconds). Same problem for GRUB versions used in Debian, Ubuntu,
      even Buster and 18.10 versions (using 4.18 kernel, where all the
      Qualcomm things are now mainlined).<br>
    </p>
    <p>And by seeing what are the gcc used options for GRUB, and
      comparing those options with the ones that are used for the
      working "UEFI-SIMPLE" (<a class=3D"moz-txt-link-freetext"
        href=3D"https://github.com/pbatard/uefi-simple">https://github.co=
m/pbatard/uefi-simple</a>),
      I found that the -fno-PIE, -fno-pie, and -fno-pic and -fno-PIC
      options shouldn't be used ! The default compiler behavior is the
      right one (-fPIC and -fPIE are enabled by default) but grub
      Makefiles are disabling it. And it does not work on this computer
      when disabled. If one of the "-fno-PIE -fno-pie -fno-pic -fno-PIC"
      are used, the computer won't be able to start the resulting
      UEFI-SIMPLE efi file. <br>
    </p>
    <p>The "-no-pie" option, however, isn't causing any problem (and can
      be used in parallel of -fPIC and -fPIE option, even if it sound
      pretty strange : the resulting UEFI-SIMPLE efi file is still
      working that way). As I understand, those options are dealing with
      Global Offset Tables (GOT) with more information here : <a
        class=3D"moz-txt-link-freetext"
        href=3D"https://en.wikipedia.org/wiki/Position-independent_code">=
https://en.wikipedia.org/wiki/Position-independent_code</a><br>
    </p>
    <p><br>
    </p>
    <p><u><b>What I did and where I'm stuck :</b></u><br>
    </p>
    <p>I'm trying to create a GRUB efi file that my ARM64 computer will
      be able to execute, even if the first result is a working error
      message ! I would then be happy because I will then manage to
      reconfigure things in order to make the debian installer to start
      with this grub file. Having grub to work on this computer is my
      quest, today. In order to test what should happen when it will be
      working, I already did that on a x86_64-efi computer (and I got an
      error message and a grub-rescue line but that's fine).<br>
    </p>
    <p>I downloaded the grub source code here : <a
        class=3D"moz-txt-link-freetext"
        href=3D"ftp://ftp.gnu.org/gnu/grub/grub-2.02.tar.gz">ftp://ftp.gn=
u.org/gnu/grub/grub-2.02.tar.gz</a></p>
    <p>And I found an ARM64 computer already working on Linux (Debian 9)
      on "Scaleway" provider, in order to build things in an easy way.<br=
>
    </p>
    <p>By running ./configure command, then make -j 4, and by playing
      with grub-install, it's giving an EFI file that my arm64 computer
      won't boot (freeze). So I tried to modify the "configure" file by
      commenting lines 26055, 26056, 26057, then 26116, 26117.<br>
    </p>
    <blockquote>
      <p><tt># Need that, because some distributions ship compilers that
          include</tt><tt><br>
        </tt><tt># `-fPIE' or '-fpie' and '-pie' in the default specs.</t=
t><tt><br>
        </tt><tt># if [ x"$pie_possible" =3D xyes ]; then</tt><tt><br>
        </tt><tt>#=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -fno-PIE -=
fno-pie"</tt><tt><br>
        </tt><tt># fi</tt></p>
      <p><br>
        <tt>if ( test x$target_cpu =3D xmips || test x$target_cpu =3D
          xmipsel || test x$target_cpu =3D xarm64 ) &amp;&amp; test
          "x$grub_cv_cc_target_clang" =3D xyes ; then</tt><tt><br>
        </tt><tt>=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -fPIC"</tt>=
<tt><br>
        </tt><tt>#elif [ x"$pic_possible" =3D xyes ]; then</tt><tt><br>
        </tt><tt>#=C2=A0=C2=A0 TARGET_CFLAGS=3D"$TARGET_CFLAGS -fno-PIC"<=
/tt><tt><br>
        </tt><tt>fi</tt></p>
    </blockquote>
    <p>Disabling those options are making, by default, the -fPIE and
      -fPIC flags active. This is not compatible with the mcmodel=3Dlarge
      flag, so I disabled it too, in conf/Makefile.common : 17, 18, 19</p=
>
    <blockquote>
      <p><tt>#if COND_arm64</tt><tt><br>
        </tt><tt>#=C2=A0 CFLAGS_PLATFORM +=3D -mcmodel=3Dlarge</tt><tt><b=
r>
        </tt><tt>#endif</tt></p>
    </blockquote>
    <p>However, disabling only the -mcmodel=3Dlarge flag, with no other
      modification, is already giving an error at the end of the build
      process, when trying to transform the xxx.module files into
      xxx.mod files.</p>
    <blockquote>
      <p><tt>TARGET_OBJ2ELF=3D sh genmod.sh moddep.lst disk.module
          build-grub-module-verifier disk.mod</tt><tt><br>
        </tt><tt>build-grub-module-verifier: error: relocation 0x113 is
          not module-local.</tt><br>
      </p>
    </blockquote>
    <p>Removing the -fno-PIC, -fno-PIE and -fno-pie flags then leads to
      a different error, at the end too.<br>
    </p>
    <blockquote>
      <p><tt>TARGET_OBJ2ELF=3D sh genmod.sh moddep.lst acpi.module
          build-grub-module-verifier acpi.mod</tt><tt><br>
        </tt><tt>build-grub-module-verifier: error: LD64_GOT_LO12_NC
          without matching ADR_GOT_PAGE.</tt></p>
    </blockquote>
    <p>Enabling the -fpic and -fpie flags (lower case) is leading to
      another error :</p>
    <blockquote>
      <p><tt>_GLOBAL_OFFSET_TABLE_ in acpi is not defined</tt><tt><br>
        </tt><tt>_GLOBAL_OFFSET_TABLE_ in affs is not defined</tt><tt><br=
>
        </tt><tt>_GLOBAL_OFFSET_TABLE_ in afs is not defined</tt><tt><br>
        </tt><tt>_GLOBAL_OFFSET_TABLE_ in [...] is not defined</tt><tt><b=
r>
        </tt><tt>[...]</tt><br>
      </p>
    </blockquote>
    <p>I also tried to remove the -no-pie flag but it makes another flag
      (-Wl,-r) incompatible. When I removed the -r flag to the linker, I
      got sooner build errors when trying to create *.module files from
      *.o files<br>
    </p>
    <blockquote>
      <p><tt>gcc [...] -o disk.module lib/disk_module-disk.o</tt><tt><br>
        </tt><tt><br>
        </tt><tt>/usr/bin/ld: warning: cannot find entry symbol _start;
          defaulting to 00000000004004e0</tt><tt><br>
        </tt><tt><br>
        </tt><tt>lib/disk_module-disk.o: In function
          `grub_disk_cache_invalidate':</tt><tt><br>
        </tt><tt>/home/debian/grub-2.02/grub-core/lib/disk.c:42:
          undefined reference to `grub_disk_cache_table'</tt><tt><br>
        </tt><tt>/home/debian/grub-2.02/grub-core/lib/disk.c:48:
          undefined reference to `grub_free'</tt><tt><br>
        </tt><tt><br>
        </tt><tt>[...and lot of others 'undefined reference' errors...]</=
tt></p>
    </blockquote>
    <p>So here I'm stuck ! Despite the days I spent on this, I'm
      definitely not able to deal with those flags as finely as you,
      developers, seemed to enable it or disable it in different
      portions of the grub's code.</p>
    <p>Can someone help me in this quest of having grub working on those
      Qualcomm ARM64 laptops ? I think the initial mission is to
      re-enable the -fPIC and -fPIE flags but it's like this missions
      implies others missions to succeed.<br>
    </p>
    <p>Thank you (very) much in advance for your help !<br>
    </p>
    <p>Best regards,<br>
      Julien ROBIN<br>
    </p>
  </body>
</html>

--------------27CFE34BDA8D0295D5B7B8E5--

