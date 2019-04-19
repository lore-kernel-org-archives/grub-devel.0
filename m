Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hHKPP-0007Up-Ug
	for mharc-grub-devel@gnu.org; Thu, 18 Apr 2019 23:41:51 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60101)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hHKPO-00071D-2E
	for grub-devel@gnu.org; Thu, 18 Apr 2019 23:41:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <xypron.glpk@gmx.de>) id 1hHKED-0006T3-GG
	for grub-devel@gnu.org; Thu, 18 Apr 2019 23:30:19 -0400
Received: from mout.gmx.net ([212.227.15.18]:36701)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <xypron.glpk@gmx.de>)
	id 1hHKED-0006So-6y; Thu, 18 Apr 2019 23:30:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
	s=badeba3b8450; t=1555644609;
	bh=dGsj8cqDespX3OOnu45+PiUYlPyNOHVI6fA3aXsRYJY=;
	h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
	b=cAsnJL2+r228Fxou0AQlQNNMKXHWza+1GgkMxL3TjrSQtHasmn1z4k8D85KvTxsbQ
	7Wctri2/gMAbSSM4r5EO0YTrEo0MpdMo8/rgCAh4ed8WsHTtPZSAg4AF2RIh7y1PQY
	3oviXGWuasHZd+Vq3b2pnVpcwzhXbLh/royd6lf4=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.60] ([84.118.159.3]) by mail.gmx.com (mrgmx005
	[212.227.17.190]) with ESMTPSA (Nemesis) id 1N0FxV-1gwnJ800Bj-00xHZ1;
	Fri, 19 Apr 2019 05:30:09 +0200
Subject: Re: [RFC 1/1] mkimage: revert "Align efi sections on 4k boundary"
To: Julien ROBIN <julien.robin28@free.fr>,
	Daniel Kiper <daniel.kiper@oracle.com>
Cc: Leif Lindholm <leif.lindholm@linaro.org>, grub-devel@gnu.org,
	bug-grub@gnu.org, Alexander Graf <agraf@csgraf.de>
References: <20190417055009.3449-1-xypron.glpk@gmx.de>
	<20190418104118.nriveb7oyamizrby@tomti.i.net-space.pl>
	<83355d4f-efde-ba13-2480-22fbc4786940@gmx.de>
	<ed33810b-fb66-8a68-5876-3fd7550bdea9@free.fr>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <ceb35722-ccfe-af79-13f2-1d9dd0a56b2f@gmx.de>
Date: Fri, 19 Apr 2019 05:29:53 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:60.0) Gecko/20100101
	Thunderbird/60.6.1
MIME-Version: 1.0
In-Reply-To: <ed33810b-fb66-8a68-5876-3fd7550bdea9@free.fr>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:IuokjxcZvCMZ7x6m66x8UDVp3+VXuNdV3EAf/xViNwUS+C703So
	Y5+YA3Y8HLwGWuDRFLNeSQWE/EgSCT5Lt3qQLaaNZmh8+cxZozGX/dVSQW9vWxtSWMwc82u
	PQgDdQWiBvV7kUXyv2J41IJLDve7/RyAnWTUtNYOVr25eBRGZKkIgDMXYBPuEgT9mdurRC1
	Eqy//x9RV3MB3GasSjSGA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:n4R7Z9i4Pg0=:6uSpZbq546TNc/2dlFsG0x
	jCNJxi1juLnvOsqSanaaEke6YGHa/0hx2qOIzkQDnO3qtdJ3vvoXf30qbOOuMasMwLbkTGMb7
	X+V9nDOEk37mdKJ1vyYq/Y0W4jsOb/b8dy6ndKdFT2Duowe0BZTu5mRQauvd707bBfP99yZvL
	3ITM7cyjRAcGKWG7veT0W58OO0FIAuxPXT1r2KU8hq5zPkgQjkv+fx7eBsLxsTZxv2XMkQSMh
	qdsDBmk5JFzKkOua7yn6kNgiG74KU1kPKFAW7S9t1pE5/sDlEhZAjNC+B/5YxSvpIiTf14XP1
	4srlsT2QdPxUiMo3QbRdapncK/h5RpsbZbH6Qu8Czlu8wbSpyPGmBCfW+ATbIRvj5rF+Qls3N
	uF3gdJSYDvGunTH4ne3gZn0Gg+6sTfr5kDeNY9qm491fWTlPALRIUrPmOa44imPAT7f7P/T2l
	cElvHChxEnhf8jLC6jApYTk0UDWUc5/qM7l75pQ8C4T7evdBJWN1eB8BBnrtPzokXdLsry3S7
	RAZtTVmjstfC8b3slRhcIqqHeeIvpkfm4CVTXP88J76/WodOqBCdNWYNA0UAguHjPgdU2g11M
	6VOcqQWNJZw3uVZiLFZIFkrDKVfg3Cz8fQr1bphvqJ243JJgXH7um97q/sbHUappI90undpqx
	mtkcOzXuYcV8WzMvGxo01wTC183ljq78w9TGpkClUHluDULZ/P6+9LUXT3MhdN6FIoDNYBBOW
	Zy6UtkYGpjE22C4ouUvXlkBauI4eJi1A1Sa8+h4YphW+jta9TQ6yNo5a97LYqm4sA5a2oUaUQ
	LWe+oqsxdZyplew1uYElNIYuaKEZ4czx1GkIYj3WFbzO7bq8EQy1q6XjEmZ5Xyy4jSqd3G00i
	5Z66c8haou2Ew76YxqLnA4e06fsJNq72+Qj4yYVZlkW3K5HRIiejqQTBnv0/Ig4ohKn4HzCgT
	Rg01kw6HWZg==
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.18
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
X-List-Received-Date: Fri, 19 Apr 2019 03:41:51 -0000

On 4/19/19 12:02 AM, Julien ROBIN wrote:
> Hi, I don't know if others folks are easily able to test and reproduce
> the issue and test suggested patch, so I did some builds, and tests
> based on the EFI file produced by grub-mkstandalone using -O arm-efi :
> it's a trivial way to test what code version is working or not with
> qemu-system-arm for example.
>
> Unfortunately, with or without applying the RFC suggested reverting
> patch, and even with the Grub 2.02 version, using qemu-system-arm and an
> efi firmware for it, *I can't get any efi version of grub working fine
> on qemu and arm (32 bits) :*
> https://image.noelshack.com/fichiers/2019/16/4/1555617325-screenshot-fro=
m-2019-04-18-21-51-22.png
>
> I did the comparison by building for
>
>   * --target=3Darm-linux-gnueabihf, grub-mkstandalone using -O arm-efi
>     (naming the resulting file bootarm.efi)
>     and
>   * --target=3Daarch64-linux-gnu, grub-mkstandalone using -O arm64-efi
>     (naming the resulting file bootaa64.efi). I also did make sure that
>     I wasn't mixing wrong files during the process.
>
> I placed more details here=C2=A0 : https://sorel.pixconfig.fr/GRUB/ (com=
mands
> for having everything build and started, qemu EFI firmwares, resulting
> files with current grub and 2.02 of 32 and 64 bits) for those who
> quickly want to do their own tests.
>
> Heinrich, did you succeeded to get an arm-efi version of grub booting on
> some qemu-system-arm machine ? Are you using another qemu arm efi
> firmware ? I'm using this one : https://efi.akeo.ie/QEMU_EFI/

The firmware I am using is U-Boot which is available as

git clone git://git.denx.de/u-boot-efi.git
cd u-boot
make qemu_arm_defconfig
make

To use it with QEMU:

qemu-system-arm -bios u-boot.bin -machine virt -cpu cortex-a15 ...

>
>
> Also, debian-9.8.0-armhf-netinst.iso and even
> debian-10-2019-04-18-JR-armhf-NETINST-1.iso (created using easy-build
> and a local updated mirror), does not seem to contain any EFI boot
> loader (Debian for armhf isn't using efi) so I wasn't able to confront
> any debian armhf efi thing.
You will need a FAT formatted partition mounted at /boot/efi

sudo -s
apt-get install qemu-arm-efi
grub-install --target=3Darm-efi
update grub

To boot with GRUB you can use these commands on the U-Boot console:

load mmc 0:2 ${fdt_addr_r} dtb
load mmc 0:1 ${kernel_addr_r} EFI/debian/grubarm.efi
bootefi ${kernel_addr_r} ${fdt_addr_r}

If you want to build the Debian packages yourself on your 32bit ARM system=
:

wget
http://deb.debian.org/debian/pool/main/g/grub2/grub2_2.02+dfsg1.orig.tar.x=
z
wget
http://deb.debian.org/debian/pool/main/g/grub2/grub2_2.02+dfsg1-16.debian.=
tar.xz
tar -xJf grub2_2.02+dfsg1.orig.tar.xz
tar -xJf grub2_2.02+dfsg1-16.debian.tar.xz
cp -R debian grub-2.02+dfsg1/
cd grub-2.02+dfsg1/
sudo apt-get install \
debhelper patchutils python flex bison po-debconf help2man texinfo \
gcc-8 xfonts-unifont libfreetype6-dev gettext libdevmapper-dev \
libsdl1.2-dev xorriso cpio parted libfuse-dev ttf-dejavu-core \
liblzma-dev wamerican pkg-config bash-completion
dpgk-buildpackage
cd ..
ls *.deb

You can install the built packages with
sudo dpkg -i \
grub2-common_2.02+dfsg1-16_armhf.deb \
grub-common_2.02+dfsg1-16_armhf.deb \
grub-efi-arm_2.02+dfsg1-16_armhf.deb \
grub-efi-arm-bin_2.02+dfsg1-16_armhf.deb

Best regards

Heinrich

>
>
> Finally, I can confirm the qemu efi arm firmware is working at least
> enough for having this efi file running :
> https://github.com/pbatard/uefi-simple but it's probably because the
> qemu efi arm firmware comes from here ;) so it's not very surprising if
> it work with it.
>
> If I can help with my time for testing things, feel free to ask me!
> Best regards,
> Julien ROBIN
>
>
> On 4/18/19 5:14 PM, Heinrich Schuchardt wrote:
>> On 4/18/19 12:41 PM, Daniel Kiper wrote:
>>> On Wed, Apr 17, 2019 at 07:50:09AM +0200, Heinrich Schuchardt wrote:
>>>> Since this commit a51f953f4ee8 ("mkimage: Align efi sections on 4k
>>>> boundary") grubarm.efi crashes. Let's revert it.
>>>
>>> Everywhere or on a specific machines?
>>
>> I observed the issue on a TinkerBoard (Rockchip RK3288 CPU) and on
>> qemu-arm-system -machine virt with the current Debian Buster GRUB.
>>
>> Best regards
>>
>> Heinrich
>>
>>>
>>> Daniel
>>>
>>


