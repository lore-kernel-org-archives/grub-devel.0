Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gwbRV-0004Cl-D6
	for mharc-grub-devel@gnu.org; Wed, 20 Feb 2019 18:38:21 -0500
Received: from eggs.gnu.org ([209.51.188.92]:46902)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gwbRR-0004BU-CG
	for grub-devel@gnu.org; Wed, 20 Feb 2019 18:38:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gwbRQ-0000p8-0s
	for grub-devel@gnu.org; Wed, 20 Feb 2019 18:38:17 -0500
Received: from mx2.suse.de ([195.135.220.15]:53184 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gwbRP-0000UV-J7
	for grub-devel@gnu.org; Wed, 20 Feb 2019 18:38:15 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 854B7AB48;
	Wed, 20 Feb 2019 23:38:10 +0000 (UTC)
Content-Type: text/plain;
	charset=us-ascii
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v3] Add travis-ci config file
From: Alexander Graf <agraf@suse.de>
X-Mailer: iPhone Mail (16D57)
In-Reply-To: <20190220204621.ofygndgpddvoao6r@tomti.i.net-space.pl>
Date: Thu, 21 Feb 2019 00:38:09 +0100
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
Content-Transfer-Encoding: quoted-printable
Message-Id: <C3ADC942-4E2B-4C44-8BBD-3D2A5059189D@suse.de>
References: <20190219153408.43505-1-agraf@suse.de>
	<20190220204621.ofygndgpddvoao6r@tomti.i.net-space.pl>
To: Daniel Kiper <dkiper@net-space.pl>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x (no
	timestamps) [generic]
X-Received-From: 195.135.220.15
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
X-List-Received-Date: Wed, 20 Feb 2019 23:38:19 -0000



> Am 20.02.2019 um 21:46 schrieb Daniel Kiper <dkiper@net-space.pl>:
>=20
>> On Tue, Feb 19, 2019 at 04:34:08PM +0100, Alexander Graf wrote:
>> There is a really convenient service for open source project from Travis
>> CI: They allow for free CI testing using their infrastructure.
>>=20
>> Grub has had issues with broken builds for various targets for a long tim=
e
>> already. The main reason is a lack of CI to just do smoke tests on whethe=
r
>> all targets still at least compile.
>>=20
>> This patch adds a travis config file which builds (almost) all currently
>> available targets.
>>=20
>> On top of that, this travis config also runs a small execution test on th=
e
>> x86_64-efi target.
>>=20
>> All of this config file can easily be extended further on. It probably ma=
kes
>> sense to do something similar to the u-boot test infrastructure that
>> communicates with the payload properly. Going forward, we also will want t=
o
>> do more qemu runtime checks for other targets.
>>=20
>> Currently, with this config alone, I already see about half of the availa=
ble
>> targets as broken. So it's definitely desperately needed :).
>>=20
>> Signed-off-by: Alexander Graf <agraf@suse.de>
>>=20
>> ---
>>=20
>> v1 -> v2:
>>=20
>>  - Fix comment about toolchain variable
>>=20
>> v2 -> v3:
>>=20
>>  - s/grub/GRUB/
>>  - remove unneeded packages
>>  - comment fixes
>>  - determine number of jobs dynamically
>>  - sort targets alphabetically
>> ---
>> .travis.yml | 117 +++++++++++++++++++++++++++++++++++++++++++++++++++++++=
+++++
>> 1 file changed, 117 insertions(+)
>> create mode 100644 .travis.yml
>>=20
>> diff --git a/.travis.yml b/.travis.yml
>> new file mode 100644
>> index 000000000..9a6f58ff6
>> --- /dev/null
>> +++ b/.travis.yml
>> @@ -0,0 +1,117 @@
>> +# SPDX-License-Identifier: GPL-3.0+
>> +# Originally Copyright Roger Meier <r.meier@siemens.com>
>> +# Adapted for GRUB by Alexander Graf <agraf@suse.de>
>> +
>> +# build GRUB on Travis CI - https://travis-ci.org/
>> +
>> +dist: xenial
>> +
>> +language: c
>> +
>> +addons:
>> +  apt:
>> +    packages:
>> +    - cppcheck
>> +    - bc
>> +    - build-essential
>> +    - libsdl1.2-dev
>> +    - python
>> +    - python-virtualenv
>> +    - swig
>> +    - libpython-dev
>> +    - wget
>> +    - device-tree-compiler
>> +    - lzop
>> +    - liblz4-tool
>> +    - libisl15
>> +    - qemu-system
>> +    - ovmf
>> +    - unifont
>=20
> Still have an itching to ask you to trim it down... Just build one
> target to reduce your wait time to minimum.  If everything works
> then re-enable all of them.

Why? Installing the packages takes a few seconds of ghe build time at most. A=
lso, I don't see anything obviously superfluous.

>=20
>> +env:
>> +  global:
>> +    # Include all cross toolchain paths, so we can just call them later d=
own
>> +    - PATH=3D/tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin:/tmp/cros=
s/gcc-8.1.0-nolibc/aarch64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/arm-linux-g=
nueabi/bin:/tmp/cross/gcc-8.1.0-nolibc/ia64-linux/bin:/tmp/cross/gcc-8.1.0-n=
olibc/mips64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/powerpc64-linux/bin:/tmp/=
cross/gcc-8.1.0-nolibc/riscv32-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv64=
-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/sparc64-linux/bin
>=20
> Should not you put /usr/bin:/bin at the end of the PATH? Or even
> /tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin? Otherwise you
> may use during build not these tools which you expect.

The cross tools only install prefixed binaries (aarch64-linux-gcc) - and eve=
n if something unprefixed did sneak in, we really only ever want to use the p=
refixed ones :). So the end of PATH is definitely correct.

Alex



