Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gx5mu-0005VJ-Em
	for mharc-grub-devel@gnu.org; Fri, 22 Feb 2019 03:02:28 -0500
Received: from eggs.gnu.org ([209.51.188.92]:37076)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gx5mp-0005SN-HI
	for grub-devel@gnu.org; Fri, 22 Feb 2019 03:02:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@suse.de>) id 1gx5mn-0000H3-5d
	for grub-devel@gnu.org; Fri, 22 Feb 2019 03:02:23 -0500
Received: from mx2.suse.de ([195.135.220.15]:55232 helo=mx1.suse.de)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <agraf@suse.de>) id 1gx5md-000061-3q
	for grub-devel@gnu.org; Fri, 22 Feb 2019 03:02:15 -0500
X-Virus-Scanned: by amavisd-new at test-mx.suse.de
Received: from relay2.suse.de (unknown [195.135.220.254])
	by mx1.suse.de (Postfix) with ESMTP id 80A39B016;
	Fri, 22 Feb 2019 08:02:04 +0000 (UTC)
Subject: Re: [PATCH v3] Add travis-ci config file
To: Daniel Kiper <dkiper@net-space.pl>
Cc: grub-devel@gnu.org, leif.lindholm@linaro.org,
	Paul Menzel <pmenzel@molgen.mpg.de>
References: <20190219153408.43505-1-agraf@suse.de>
	<20190220204621.ofygndgpddvoao6r@tomti.i.net-space.pl>
	<C3ADC942-4E2B-4C44-8BBD-3D2A5059189D@suse.de>
	<20190221151621.35lbc3225oxqs5fu@tomti.i.net-space.pl>
From: Alexander Graf <agraf@suse.de>
Openpgp: preference=signencrypt
Autocrypt: addr=agraf@suse.de; prefer-encrypt=mutual; keydata=
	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
Message-ID: <1a488866-f108-a1c8-75e1-14b81cae00f6@suse.de>
Date: Fri, 22 Feb 2019 09:02:03 +0100
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.5.1
MIME-Version: 1.0
In-Reply-To: <20190221151621.35lbc3225oxqs5fu@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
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
X-List-Received-Date: Fri, 22 Feb 2019 08:02:27 -0000



On 21.02.19 16:16, Daniel Kiper wrote:
> On Thu, Feb 21, 2019 at 12:38:09AM +0100, Alexander Graf wrote:
>>> Am 20.02.2019 um 21:46 schrieb Daniel Kiper <dkiper@net-space.pl>:
>>>> On Tue, Feb 19, 2019 at 04:34:08PM +0100, Alexander Graf wrote:
>>>> There is a really convenient service for open source project from Travis
>>>> CI: They allow for free CI testing using their infrastructure.
>>>>
>>>> Grub has had issues with broken builds for various targets for a long time
>>>> already. The main reason is a lack of CI to just do smoke tests on whether
>>>> all targets still at least compile.
>>>>
>>>> This patch adds a travis config file which builds (almost) all currently
>>>> available targets.
>>>>
>>>> On top of that, this travis config also runs a small execution test on the
>>>> x86_64-efi target.
>>>>
>>>> All of this config file can easily be extended further on. It probably makes
>>>> sense to do something similar to the u-boot test infrastructure that
>>>> communicates with the payload properly. Going forward, we also will want to
>>>> do more qemu runtime checks for other targets.
>>>>
>>>> Currently, with this config alone, I already see about half of the available
>>>> targets as broken. So it's definitely desperately needed :).
>>>>
>>>> Signed-off-by: Alexander Graf <agraf@suse.de>
>>>>
>>>> ---
>>>>
>>>> v1 -> v2:
>>>>
>>>>  - Fix comment about toolchain variable
>>>>
>>>> v2 -> v3:
>>>>
>>>>  - s/grub/GRUB/
>>>>  - remove unneeded packages
>>>>  - comment fixes
>>>>  - determine number of jobs dynamically
>>>>  - sort targets alphabetically
>>>> ---
>>>> .travis.yml | 117 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++++++
>>>> 1 file changed, 117 insertions(+)
>>>> create mode 100644 .travis.yml
>>>>
>>>> diff --git a/.travis.yml b/.travis.yml
>>>> new file mode 100644
>>>> index 000000000..9a6f58ff6
>>>> --- /dev/null
>>>> +++ b/.travis.yml
>>>> @@ -0,0 +1,117 @@
>>>> +# SPDX-License-Identifier: GPL-3.0+
>>>> +# Originally Copyright Roger Meier <r.meier@siemens.com>
>>>> +# Adapted for GRUB by Alexander Graf <agraf@suse.de>
>>>> +
>>>> +# build GRUB on Travis CI - https://travis-ci.org/
>>>> +
>>>> +dist: xenial
>>>> +
>>>> +language: c
>>>> +
>>>> +addons:
>>>> +  apt:
>>>> +    packages:
>>>> +    - cppcheck
>>>> +    - bc
>>>> +    - build-essential
>>>> +    - libsdl1.2-dev
>>>> +    - python
>>>> +    - python-virtualenv
>>>> +    - swig
>>>> +    - libpython-dev
>>>> +    - wget
>>>> +    - device-tree-compiler
>>>> +    - lzop
>>>> +    - liblz4-tool
>>>> +    - libisl15
>>>> +    - qemu-system
>>>> +    - ovmf
>>>> +    - unifont
>>>
>>> Still have an itching to ask you to trim it down... Just build one
>>> target to reduce your wait time to minimum.  If everything works
>>> then re-enable all of them.
>>
>> Why? Installing the packages takes a few seconds of ghe build time at
> 
> It is confusing at least. INSTALL file does not require all of them. And
> a few seconds multiplied by thousands times gives you a few thousands of
> seconds lost from your/our lives...
> 
>> most. Also, I don't see anything obviously superfluous.
> 
>>>> +    - cppcheck
>>>> +    - bc
> 
> Both are not needed.
> 
>>>> +    - build-essential
> 
> Only needed if you plan to build Debian packages.
> So, not needed.
> 
>>>> +    - libsdl1.2-dev
>>>> +    - python
> 
> OK.
> 
>>>> +    - python-virtualenv
>>>> +    - swig
>>>> +    - libpython-dev
> 
> All that stuff is not needed.
> 
>>>> +    - wget
> 
> Is not it provided with default distro?

It is indeed.

> 
>>>> +    - device-tree-compiler
> 
> Not needed.
> 
>>>> +    - lzop
> 
> OK.
> 
>>>> +    - liblz4-tool
>>>> +    - libisl15
> 
> Not needed.
> 
>>>> +    - qemu-system
>>>> +    - ovmf
> 
> OK.
> 
>>>> +    - unifont
> 
> In real you need ttf-unifont but I can live with unifont too.
> 
> And of course I would sort the list of packages alphabetically...
> 
> Yeah, I am boring, I know... :-)))
> 
>>>> +env:
>>>> +  global:
>>>> +    # Include all cross toolchain paths, so we can just call them later down
>>>> +    - PATH=/tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin:/tmp/cross/gcc-8.1.0-nolibc/aarch64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/arm-linux-gnueabi/bin:/tmp/cross/gcc-8.1.0-nolibc/ia64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/mips64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/powerpc64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv32-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/riscv64-linux/bin:/tmp/cross/gcc-8.1.0-nolibc/sparc64-linux/bin
>>>
>>> Should not you put /usr/bin:/bin at the end of the PATH? Or even
>>> /tmp/qemu-install/bin:/tmp/grub/bin:/usr/bin:/bin? Otherwise you
>>> may use during build not these tools which you expect.
>>
> 
>> The cross tools only install prefixed binaries (aarch64-linux-gcc) -
>> and even if something unprefixed did sneak in, we really only ever
>> want to use the prefixed ones :). So the end of PATH is definitely
>> correct.
> 
> Prefixed versions can also be installed in the system. And you do not
> have full control on the system. So, I would move all stuff mentioned
> above to the end of the PATH. However, I am not going to insist much
> here.

That's not quite true - we *do* have full control of the system. Travis
takes exactly the "travis xenial" docker image and then runs scripts
that install exatly the packages we list.

So I don't think we need to be scared of cross compilers in the path.


Alex

