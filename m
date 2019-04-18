Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHF9N-0005a8-6S
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 18:04:57 -0400
Received: from eggs.gnu.org ([209.51.188.92]:41035)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hHF9J-0005VB-Na
	for grub-devel@gnu.org; Thu, 18 Apr 2019 18:04:55 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <julien.robin28@free.fr>) id 1hHF6t-0000g7-HZ
	for grub-devel@gnu.org; Thu, 18 Apr 2019 18:02:24 -0400
Received: from smtp1-g21.free.fr ([212.27.42.1]:10358)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <julien.robin28@free.fr>)
	id 1hHF6r-0000dj-Jy; Thu, 18 Apr 2019 18:02:21 -0400
Received: from [192.168.28.40] (unknown [86.74.176.27])
	(Authenticated sender: julien.robin28)
	by smtp1-g21.free.fr (Postfix) with ESMTPSA id BC357B004E8;
	Fri, 19 Apr 2019 00:02:07 +0200 (CEST)
From: Julien ROBIN <julien.robin28@free.fr>
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
To: Heinrich Schuchardt <xypron.glpk@gmx.de>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org, Alexander Graf <agraf@csgraf.de>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
	<83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
Message-ID: <ed33810b-fb66-8a68-5876-3fd7550bdea9@free.fr>
Date: Fri, 19 Apr 2019 00:02:07 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
Content-Type: multipart/alternative;
	boundary="------------24B5AC340C491474AED984EA"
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
X-List-Received-Date: Thu, 18 Apr 2019 22:04:55 -0000

This is a multi-part message in MIME format.
--------------24B5AC340C491474AED984EA
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi, I don't know if others folks are easily able to test and reproduce=20
the issue and test suggested patch, so I did some builds, and tests=20
based on the EFI file produced by grub-mkstandalone using -O arm-efi :=20
it's a trivial way to test what code version is working or not with=20
qemu-system-arm for example.

Unfortunately, with or without applying the RFC suggested reverting=20
patch, and even with the Grub 2.02 version, using qemu-system-arm and an=20
efi firmware for it, *I can't get any efi version of grub working fine=20
on qemu and arm (32 bits) :*
https://image.noelshack.com/fichiers/2019/16/4/1555617325-screenshot-from=
-2019-04-18-21-51-22.png

I did the comparison by building for

  * --target=3Darm-linux-gnueabihf, grub-mkstandalone using -O arm-efi
    (naming the resulting file bootarm.efi)
    and
  * --target=3Daarch64-linux-gnu, grub-mkstandalone using -O arm64-efi
    (naming the resulting file bootaa64.efi). I also did make sure that
    I wasn't mixing wrong files during the process.

I placed more details here=C2=A0 : https://sorel.pixconfig.fr/GRUB/ (comm=
ands=20
for having everything build and started, qemu EFI firmwares, resulting=20
files with current grub and 2.02 of 32 and 64 bits) for those who=20
quickly want to do their own tests.

Heinrich, did you succeeded to get an arm-efi version of grub booting on=20
some qemu-system-arm machine ? Are you using another qemu arm efi=20
firmware ? I'm using this one : https://efi.akeo.ie/QEMU_EFI/


Also, debian-9.8.0-armhf-netinst.iso and even=20
debian-10-2019-04-18-JR-armhf-NETINST-1.iso (created using easy-build=20
and a local updated mirror), does not seem to contain any EFI boot=20
loader (Debian for armhf isn't using efi) so I wasn't able to confront=20
any debian armhf efi thing.


Finally, I can confirm the qemu efi arm firmware is working at least=20
enough for having this efi file running :=20
https://github.com/pbatard/uefi-simple but it's probably because the=20
qemu efi arm firmware comes from here ;) so it's not very surprising if=20
it work with it.

If I can help with my time for testing things, feel free to ask me!
Best regards,
Julien ROBIN


On 4/18/19 5:14 PM, Heinrich Schuchardt wrote:
> On 4/18/19 12:41 PM, Daniel Kiper wrote:
>> On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
>>> Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
>>> boundary") grubarm.efi crashes. Let's revert it.
>>
>> Everywhere or on a specific machines?
>
> I observed the issue on a TinkerBoard (Rockchip RK3288 CPU) and on
> qemu-arm-system -machine virt with the current Debian Buster GRUB.
>
> Best regards
>
> Heinrich
>
>>
>> Daniel
>>
>

--------------24B5AC340C491474AED984EA
Content-Type: text/html; charset=utf-8
Content-Transfer-Encoding: quoted-printable

<html>
  <head>
    <meta http-equiv=3D"Content-Type" content=3D"text/html; charset=3DUTF=
-8">
  </head>
  <body bgcolor=3D"#FFFFFF" text=3D"#000000">
    <p>Hi, I don't know if others folks are easily able to test and
      reproduce the issue and test suggested patch, so I did some
      builds, and tests based on the EFI file produced by
      grub-mkstandalone using -O arm-efi : it's a trivial way to test
      what code version is working or not with qemu-system-arm for
      example.<br>
    </p>
    <p>Unfortunately, with or without applying the RFC suggested
      reverting patch, and even with the Grub 2.02 version, using
      qemu-system-arm and an efi firmware for it, <b>I can't get any
        efi version of grub working fine on qemu and arm (32 bits) :</b><=
br>
      <a class=3D"moz-txt-link-freetext"
href=3D"https://image.noelshack.com/fichiers/2019/16/4/1555617325-screens=
hot-from-2019-04-18-21-51-22.png">https://image.noelshack.com/fichiers/20=
19/16/4/1555617325-screenshot-from-2019-04-18-21-51-22.png</a></p>
    <p>I did the comparison by building for <br>
    </p>
    <ul>
      <li>--target=3Darm-linux-gnueabihf, grub-mkstandalone using -O
        arm-efi (naming the resulting file bootarm.efi)<br>
        and</li>
      <li> --target=3Daarch64-linux-gnu, grub-mkstandalone using -O
        arm64-efi (naming the resulting file bootaa64.efi). I also did
        make sure that I wasn't mixing wrong files during the process.<br=
>
      </li>
    </ul>
    <p> I placed more details here=C2=A0 : <a class=3D"moz-txt-link-freet=
ext"
        href=3D"https://sorel.pixconfig.fr/GRUB/">https://sorel.pixconfig=
.fr/GRUB/</a>
      (commands for having everything build and started, qemu EFI
      firmwares, resulting files with current grub and 2.02 of 32 and 64
      bits) for those who quickly want to do their own tests.</p>
    <p>Heinrich, did you succeeded to get an arm-efi version of grub
      booting on some qemu-system-arm machine ? Are you using another
      qemu arm efi firmware ? I'm using this one : <a
        class=3D"moz-txt-link-freetext"
        href=3D"https://efi.akeo.ie/QEMU_EFI/">https://efi.akeo.ie/QEMU_E=
FI/</a><br>
      <br>
      <br>
      Also, debian-9.8.0-armhf-netinst.iso and even
      debian-10-2019-04-18-JR-armhf-NETINST-1.iso (created using
      easy-build and a local updated mirror), does not seem to contain
      any EFI boot loader (Debian for armhf isn't using efi) so I wasn't
      able to confront any debian armhf efi thing.<br>
      <br>
      <br>
      Finally, I can confirm the qemu efi arm firmware is working at
      least enough for having this efi file running : <a
        class=3D"moz-txt-link-freetext"
        href=3D"https://github.com/pbatard/uefi-simple">https://github.co=
m/pbatard/uefi-simple</a>
      but it's probably because the qemu efi arm firmware comes from
      here ;) so it's not very surprising if it work with it.<br>
    </p>
    <p>If I can help with my time for testing things, feel free to ask
      me!<br>
      Best regards,<br>
      Julien ROBIN<br>
    </p>
    <p><br>
    </p>
    <div class=3D"moz-cite-prefix">On 4/18/19 5:14 PM, Heinrich Schuchard=
t
      wrote:<br>
    </div>
    <blockquote type=3D"cite"
      cite=3D"mid:83355d4f-efde-ba13-2480-22fbc4786940@gmx.de">On 4/18/19
      12:41 PM, Daniel Kiper wrote: <br>
      <blockquote type=3D"cite">On Wed, Apr 17, 2019 at 07:50:09AM +0200,
        Heinrich Schuchardt wrote: <br>
        <blockquote type=3D"cite">Since this commit a51f953f4ee8
          ("mkimage: Align efi sections on 4k <br>
          boundary") grubarm.efi crashes. Let's revert it. <br>
        </blockquote>
        <br>
        Everywhere or on a specific machines? <br>
      </blockquote>
      <br>
      I observed the issue on a TinkerBoard (Rockchip RK3288 CPU) and on
      <br>
      qemu-arm-system -machine virt with the current Debian Buster GRUB.
      <br>
      <br>
      Best regards <br>
      <br>
      Heinrich <br>
      <br>
      <blockquote type=3D"cite"> <br>
        Daniel <br>
        <br>
      </blockquote>
      <br>
    </blockquote>
  </body>
</html>

--------------24B5AC340C491474AED984EA--

