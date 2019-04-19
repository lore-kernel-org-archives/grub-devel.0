Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHVav-0000FV-1O
	for mharc-grub-devel@gnu.org; Fri, 19 Apr 2019 11:38:29 -0400
Received: from eggs.gnu.org ([209.51.188.92]:43510)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hHVar-0000D5-FN
	for grub-devel@gnu.org; Fri, 19 Apr 2019 11:38:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hHVap-00006J-F3
	for grub-devel@gnu.org; Fri, 19 Apr 2019 11:38:25 -0400
Received: from smtp1-g21.free.fr ([212.27.42.1]:32739)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julien.robin28@free.fr>)
	id 1hHVVl-0003Qu-Gp; Fri, 19 Apr 2019 11:33:09 -0400
Received: from [192.168.28.40] (unknown [86.74.176.27])
	(Authenticated sender: julien.robin28)
	by smtp1-g21.free.fr (Postfix) with ESMTPSA id A0615B00586;
	Fri, 19 Apr 2019 17:32:55 +0200 (CEST)
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
To: Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org, Alexander Graf <agraf@csgraf.de>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
	<83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
	<ed33810b-fb66-8a68-5876-3fd7550bdea9@free.fr>
	<ceb35722-ccfe-af79-13f2-1d9dd0a56b2f@gmx.de>
From: Julien ROBIN <julien.robin28@free.fr>
Message-ID: <408ff89c-3b07-94eb-9db1-3977f02c8c0c@free.fr>
Date: Fri, 19 Apr 2019 17:32:55 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <ceb35722-ccfe-af79-13f2-1d9dd0a56b2f@gmx.de>
Content-Type: multipart/alternative;
	boundary="------------51DB5F3E74F81414A8859813"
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
X-List-Received-Date: Fri, 19 Apr 2019 15:38:27 -0000

This is a multi-part message in MIME format.
--------------51DB5F3E74F81414A8859813
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Thanks Heinrich, so I tested with your approach and u-boot.bin.

The reason why I had no version of arm-efi grub working was because I=20
had to add _/--with-platform=3Defi/_ while playing "./configure [...]"
On arm64-efi it's fine to forgot it but not in arm-efi builds.

Now I can confirm the same problem and confirm also that the suggested=20
RFC about _/grub/include/grub/efi/pe32.h/_ makes it start on arm-efi=20
(with the u-boot method but also with various QEMU-EFI-ARM firmwares I=20
recently found).
Unfortunately, the suggested RFC about _/grub/include/grub/efi/pe32.h/_=20
also breaks compatibility with the Asus NovaGo TP370QL I have here, at=20
least (Qualcomm Snapdragon 835, arm64-efi)

I updated my summary file so anyone can easily drive the arm-efi tests=20
on future modifications, with a simple x86_64 computer, qemu, and some=20
minutes of work. https://sorel.pixconfig.fr/GRUB/commands.txt.

Have a nice week end
Julien


/PS : may be making a summary of all architectures/configurations tests=20
tutorials would be useful ? Even if it's just QEMU (it would even be a=20
lot of work), and used on new releases or wide changes, or just from=20
time to time to see if no accident happened in any recent changes. It=20
would also be an awesome tutorial for people starting to deal with grub/

/
/

On 4/19/19 5:29 AM, Heinrich Schuchardt wrote:
> On 4/19/19 12:02 AM, Julien ROBIN wrote:
>> Hi, I don't know if others folks are easily able to test and reproduce
>> the issue and test suggested patch, so I did some builds, and tests
>> based on the EFI file produced by grub-mkstandalone using -O arm-efi :
>> it's a trivial way to test what code version is working or not with
>> qemu-system-arm for example.
>>
>> Unfortunately, with or without applying the RFC suggested reverting
>> patch, and even with the Grub 2.02 version, using qemu-system-arm and =
an
>> efi firmware for it, *I can't get any efi version of grub working fine
>> on qemu and arm (32 bits) :*
>> https://image.noelshack.com/fichiers/2019/16/4/1555617325-screenshot-f=
rom-2019-04-18-21-51-22.png=20
>>
>>
>> I did the comparison by building for
>>
>> =C2=A0 * --target=3Darm-linux-gnueabihf, grub-mkstandalone using -O ar=
m-efi
>> =C2=A0=C2=A0=C2=A0 (naming the resulting file bootarm.efi)
>> =C2=A0=C2=A0=C2=A0 and
>> =C2=A0 * --target=3Daarch64-linux-gnu, grub-mkstandalone using -O arm6=
4-efi
>> =C2=A0=C2=A0=C2=A0 (naming the resulting file bootaa64.efi). I also di=
d make sure that
>> =C2=A0=C2=A0=C2=A0 I wasn't mixing wrong files during the process.
>>
>> I placed more details here=C2=A0 : https://sorel.pixconfig.fr/GRUB/ (c=
ommands
>> for having everything build and started, qemu EFI firmwares, resulting
>> files with current grub and 2.02 of 32 and 64 bits) for those who
>> quickly want to do their own tests.
>>
>> Heinrich, did you succeeded to get an arm-efi version of grub booting =
on
>> some qemu-system-arm machine ? Are you using another qemu arm efi
>> firmware ? I'm using this one : https://efi.akeo.ie/QEMU_EFI/
>
> The firmware I am using is U-Boot which is available as
>
> git clone git://git.denx.de/u-boot-efi.git
> cd u-boot
> make qemu_arm_defconfig
> make
>
> To use it with QEMU:
>
> qemu-system-arm -bios u-boot.bin -machine virt -cpu cortex-a15 ...
>
>>
>>
>> Also, debian-9.8.0-armhf-netinst.iso and even
>> debian-10-2019-04-18-JR-armhf-NETINST-1.iso (created using easy-build
>> and a local updated mirror), does not seem to contain any EFI boot
>> loader (Debian for armhf isn't using efi) so I wasn't able to confront
>> any debian armhf efi thing.
> You will need a FAT formatted partition mounted at /boot/efi
>
> sudo -s
> apt-get install qemu-arm-efi
> grub-install --target=3Darm-efi
> update grub
>
> To boot with GRUB you can use these commands on the U-Boot console:
>
> load mmc 0:2 ${fdt_addr_r} dtb
> load mmc 0:1 ${kernel_addr_r} EFI/debian/grubarm.efi
> bootefi ${kernel_addr_r} ${fdt_addr_r}
>
> If you want to build the Debian packages yourself on your 32bit ARM=20
> system:
>
> wget
> http://deb.debian.org/debian/pool/main/g/grub2/grub2_2.02+dfsg1.orig.ta=
r.xz=20
>
> wget
> http://deb.debian.org/debian/pool/main/g/grub2/grub2_2.02+dfsg1-16.debi=
an.tar.xz=20
>
> tar -xJf grub2_2.02+dfsg1.orig.tar.xz
> tar -xJf grub2_2.02+dfsg1-16.debian.tar.xz
> cp -R debian grub-2.02+dfsg1/
> cd grub-2.02+dfsg1/
> sudo apt-get install \
> debhelper patchutils python flex bison po-debconf help2man texinfo \
> gcc-8 xfonts-unifont libfreetype6-dev gettext libdevmapper-dev \
> libsdl1.2-dev xorriso cpio parted libfuse-dev ttf-dejavu-core \
> liblzma-dev wamerican pkg-config bash-completion
> dpgk-buildpackage
> cd ..
> ls *.deb
>
> You can install the built packages with
> sudo dpkg -i \
> grub2-common_2.02+dfsg1-16_armhf.deb \
> grub-common_2.02+dfsg1-16_armhf.deb \
> grub-efi-arm_2.02+dfsg1-16_armhf.deb \
> grub-efi-arm-bin_2.02+dfsg1-16_armhf.deb
>
> Best regards
>
> Heinrich
>
>>
>>
>> Finally, I can confirm the qemu efi arm firmware is working at least
>> enough for having this efi file running :
>> https://github.com/pbatard/uefi-simple but it's probably because the
>> qemu efi arm firmware comes from here ;) so it's not very surprising i=
f
>> it work with it.
>>
>> If I can help with my time for testing things, feel free to ask me!
>> Best regards,
>> Julien ROBIN
>>
>>
>> On 4/18/19 5:14 PM, Heinrich Schuchardt wrote:
>>> On 4/18/19 12:41 PM, Daniel Kiper wrote:
>>>> On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
>>>>> Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
>>>>> boundary") grubarm.efi crashes. Let's revert it.
>>>>
>>>> Everywhere or on a specific machines?
>>>
>>> I observed the issue on a TinkerBoard (Rockchip RK3288 CPU) and on
>>> qemu-arm-system -machine virt with the current Debian Buster GRUB.
>>>
>>> Best regards
>>>
>>> Heinrich
>>>
>>>>
>>>> Daniel
>>>>
>>>
>

--------------51DB5F3E74F81414A8859813
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body bgcolor=3D"#FFFFFF" text=3D"#000000">
    <p>Thanks Heinrich, so I tested with your approach and u-boot.bin.<br=
>
      <br>
      The reason why I had no version of arm-efi grub working was
      because I had to add <u><i>--with-platform=3Defi</i></u> while
      playing "./configure [...]" <br>
      On arm64-efi it's fine to forgot it but not in arm-efi builds.<br>
    </p>
    <p>Now I can confirm the same problem and confirm also that the
      suggested RFC about <u><i>grub/include/grub/efi/pe32.h</i></u>
      makes it start on arm-efi (with the u-boot method but also with
      various QEMU-EFI-ARM firmwares I recently found).<br>
      Unfortunately, the suggested RFC about <u><i>grub/include/grub/efi/=
pe32.h</i></u>
      also breaks compatibility with the Asus NovaGo TP370QL I have
      here, at least (Qualcomm Snapdragon 835, arm64-efi)<br>
    </p>
    <p> I updated my summary file so anyone can easily drive the arm-efi
      tests on future modifications, with a simple x86_64 computer,
      qemu, and some minutes of work. <a class=3D"moz-txt-link-freetext"
        href=3D"https://sorel.pixconfig.fr/GRUB/commands.txt">https://sor=
el.pixconfig.fr/GRUB/commands.txt</a>.</p>
    <p>Have a nice week end<br>
      Julien</p>
    <p><br>
    </p>
    <p><i>PS : may be making a summary of all
        architectures/configurations tests tutorials would be useful ?
        Even if it's just QEMU (it would even be a lot of work), and
        used on new releases or wide changes, or just from time to time
        to see if no accident happened in any recent changes. It would
        also be an awesome tutorial for people starting to deal with
        grub</i></p>
    <p><i><br>
      </i></p>
    <div class=3D"moz-cite-prefix">On 4/19/19 5:29 AM, Heinrich Schuchard=
t
      wrote:<br>
    </div>
    <blockquote type=3D"cite"
      cite=3D"mid:ceb35722-ccfe-af79-13f2-1d9dd0a56b2f@gmx.de">On 4/19/19
      12:02 AM, Julien ROBIN wrote:
      <br>
      <blockquote type=3D"cite">Hi, I don't know if others folks are
        easily able to test and reproduce
        <br>
        the issue and test suggested patch, so I did some builds, and
        tests
        <br>
        based on the EFI file produced by grub-mkstandalone using -O
        arm-efi :
        <br>
        it's a trivial way to test what code version is working or not
        with
        <br>
        qemu-system-arm for example.
        <br>
        <br>
        Unfortunately, with or without applying the RFC suggested
        reverting
        <br>
        patch, and even with the Grub 2.02 version, using
        qemu-system-arm and an
        <br>
        efi firmware for it, *I can't get any efi version of grub
        working fine
        <br>
        on qemu and arm (32 bits) :*
        <br>
<a class=3D"moz-txt-link-freetext" href=3D"https://image.noelshack.com/fi=
chiers/2019/16/4/1555617325-screenshot-from-2019-04-18-21-51-22.png">http=
s://image.noelshack.com/fichiers/2019/16/4/1555617325-screenshot-from-201=
9-04-18-21-51-22.png</a>
        <br>
        <br>
        I did the comparison by building for
        <br>
        <br>
        =C2=A0 * --target=3Darm-linux-gnueabihf, grub-mkstandalone using =
-O
        arm-efi
        <br>
        =C2=A0=C2=A0=C2=A0 (naming the resulting file bootarm.efi)
        <br>
        =C2=A0=C2=A0=C2=A0 and
        <br>
        =C2=A0 * --target=3Daarch64-linux-gnu, grub-mkstandalone using -O
        arm64-efi
        <br>
        =C2=A0=C2=A0=C2=A0 (naming the resulting file bootaa64.efi). I al=
so did make
        sure that
        <br>
        =C2=A0=C2=A0=C2=A0 I wasn't mixing wrong files during the process=
.
        <br>
        <br>
        I placed more details here=C2=A0 : <a class=3D"moz-txt-link-freet=
ext" href=3D"https://sorel.pixconfig.fr/GRUB/">https://sorel.pixconfig.fr=
/GRUB/</a>
        (commands
        <br>
        for having everything build and started, qemu EFI firmwares,
        resulting
        <br>
        files with current grub and 2.02 of 32 and 64 bits) for those
        who
        <br>
        quickly want to do their own tests.
        <br>
        <br>
        Heinrich, did you succeeded to get an arm-efi version of grub
        booting on
        <br>
        some qemu-system-arm machine ? Are you using another qemu arm
        efi
        <br>
        firmware ? I'm using this one : <a class=3D"moz-txt-link-freetext=
" href=3D"https://efi.akeo.ie/QEMU_EFI/">https://efi.akeo.ie/QEMU_EFI/</a=
>
        <br>
      </blockquote>
      <br>
      The firmware I am using is U-Boot which is available as
      <br>
      <br>
      git clone git://git.denx.de/u-boot-efi.git
      <br>
      cd u-boot
      <br>
      make qemu_arm_defconfig
      <br>
      make
      <br>
      <br>
      To use it with QEMU:
      <br>
      <br>
      qemu-system-arm -bios u-boot.bin -machine virt -cpu cortex-a15 ...
      <br>
      <br>
      <blockquote type=3D"cite">
        <br>
        <br>
        Also, debian-9.8.0-armhf-netinst.iso and even
        <br>
        debian-10-2019-04-18-JR-armhf-NETINST-1.iso (created using
        easy-build
        <br>
        and a local updated mirror), does not seem to contain any EFI
        boot
        <br>
        loader (Debian for armhf isn't using efi) so I wasn't able to
        confront
        <br>
        any debian armhf efi thing.
        <br>
      </blockquote>
      You will need a FAT formatted partition mounted at /boot/efi
      <br>
      <br>
      sudo -s
      <br>
      apt-get install qemu-arm-efi
      <br>
      grub-install --target=3Darm-efi
      <br>
      update grub
      <br>
      <br>
      To boot with GRUB you can use these commands on the U-Boot
      console:
      <br>
      <br>
      load mmc 0:2 ${fdt_addr_r} dtb
      <br>
      load mmc 0:1 ${kernel_addr_r} EFI/debian/grubarm.efi
      <br>
      bootefi ${kernel_addr_r} ${fdt_addr_r}
      <br>
      <br>
      If you want to build the Debian packages yourself on your 32bit
      ARM system:
      <br>
      <br>
      wget
      <br>
<a class=3D"moz-txt-link-freetext" href=3D"http://deb.debian.org/debian/p=
ool/main/g/grub2/grub2_2.02+dfsg1.orig.tar.xz">http://deb.debian.org/debi=
an/pool/main/g/grub2/grub2_2.02+dfsg1.orig.tar.xz</a>
      <br>
      wget
      <br>
<a class=3D"moz-txt-link-freetext" href=3D"http://deb.debian.org/debian/p=
ool/main/g/grub2/grub2_2.02+dfsg1-16.debian.tar.xz">http://deb.debian.org=
/debian/pool/main/g/grub2/grub2_2.02+dfsg1-16.debian.tar.xz</a>
      <br>
      tar -xJf grub2_2.02+dfsg1.orig.tar.xz
      <br>
      tar -xJf grub2_2.02+dfsg1-16.debian.tar.xz
      <br>
      cp -R debian grub-2.02+dfsg1/
      <br>
      cd grub-2.02+dfsg1/
      <br>
      sudo apt-get install \
      <br>
      debhelper patchutils python flex bison po-debconf help2man texinfo
      \
      <br>
      gcc-8 xfonts-unifont libfreetype6-dev gettext libdevmapper-dev \
      <br>
      libsdl1.2-dev xorriso cpio parted libfuse-dev ttf-dejavu-core \
      <br>
      liblzma-dev wamerican pkg-config bash-completion
      <br>
      dpgk-buildpackage
      <br>
      cd ..
      <br>
      ls *.deb
      <br>
      <br>
      You can install the built packages with
      <br>
      sudo dpkg -i \
      <br>
      grub2-common_2.02+dfsg1-16_armhf.deb \
      <br>
      grub-common_2.02+dfsg1-16_armhf.deb \
      <br>
      grub-efi-arm_2.02+dfsg1-16_armhf.deb \
      <br>
      grub-efi-arm-bin_2.02+dfsg1-16_armhf.deb
      <br>
      <br>
      Best regards
      <br>
      <br>
      Heinrich
      <br>
      <br>
      <blockquote type=3D"cite">
        <br>
        <br>
        Finally, I can confirm the qemu efi arm firmware is working at
        least
        <br>
        enough for having this efi file running :
        <br>
        <a class=3D"moz-txt-link-freetext" href=3D"https://github.com/pba=
tard/uefi-simple">https://github.com/pbatard/uefi-simple</a> but it's pro=
bably because
        the
        <br>
        qemu efi arm firmware comes from here ;) so it's not very
        surprising if
        <br>
        it work with it.
        <br>
        <br>
        If I can help with my time for testing things, feel free to ask
        me!
        <br>
        Best regards,
        <br>
        Julien ROBIN
        <br>
        <br>
        <br>
        On 4/18/19 5:14 PM, Heinrich Schuchardt wrote:
        <br>
        <blockquote type=3D"cite">On 4/18/19 12:41 PM, Daniel Kiper wrote=
:
          <br>
          <blockquote type=3D"cite">On Wed, Apr 17, 2019 at 07:50:09AM
            +0200, Heinrich Schuchardt wrote:
            <br>
            <blockquote type=3D"cite">Since this commit a51f953f4ee8
              ("mkimage: Align efi sections on 4k
              <br>
              boundary") grubarm.efi crashes. Let's revert it.
              <br>
            </blockquote>
            <br>
            Everywhere or on a specific machines?
            <br>
          </blockquote>
          <br>
          I observed the issue on a TinkerBoard (Rockchip RK3288 CPU)
          and on
          <br>
          qemu-arm-system -machine virt with the current Debian Buster
          GRUB.
          <br>
          <br>
          Best regards
          <br>
          <br>
          Heinrich
          <br>
          <br>
          <blockquote type=3D"cite">
            <br>
            Daniel
            <br>
            <br>
          </blockquote>
          <br>
        </blockquote>
      </blockquote>
      <br>
    </blockquote>
  </body>
</html>

--------------51DB5F3E74F81414A8859813--

