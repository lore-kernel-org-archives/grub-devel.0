Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hW0hZ-00035w-1l
	for mharc-grub-devel@gnu.org; Wed, 29 May 2019 11:41:17 -0400
Received: from eggs.gnu.org ([209.51.188.92]:53436)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hW0hW-00034l-PK
	for grub-devel@gnu.org; Wed, 29 May 2019 11:41:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hW0hV-0002Ba-SI
	for grub-devel@gnu.org; Wed, 29 May 2019 11:41:14 -0400
Received: from mail.csgraf.de ([188.138.100.120]:32814
	helo=zulu616.server4you.de) by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <agraf@csgraf.de>) id 1hW0hV-0002Ar-Ls
	for grub-devel@gnu.org; Wed, 29 May 2019 11:41:13 -0400
Received: from macbook-2.local (x5f75450f.dyn.telefonica.de [95.117.69.15])
	by csgraf.de (Postfix) with ESMTPSA id 0F16139002BA;
	Wed, 29 May 2019 17:41:09 +0200 (CEST)
Subject: Re: [PATCH v2 7/8] travis: Add ARM thumb target to tests
To: Leif Lindholm <leif.lindholm@linaro.org>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <20190502065537.25636-1-agraf@csgraf.de>
	<20190502065537.25636-8-agraf@csgraf.de>
	<20190514100504.glgnspe26wkf3vet@bivouac.eciton.net>
	<b3ea0618-ffa4-1f1d-cd71-29c7e68848cf@csgraf.de>
	<20190514140644.iadjsveqw2bfcjqn@bivouac.eciton.net>
From: Alexander Graf <agraf@csgraf.de>
Message-ID: <d9326cf6-8b6c-7365-0f09-4c50118d04a7@csgraf.de>
Date: Wed, 29 May 2019 17:41:07 +0200
User-Agent: Mozilla/5.0 (Macintosh; Intel Mac OS X 10.14; rv:60.0)
	Gecko/20100101 Thunderbird/60.7.0
MIME-Version: 1.0
In-Reply-To: <20190514140644.iadjsveqw2bfcjqn@bivouac.eciton.net>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 188.138.100.120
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
X-List-Received-Date: Wed, 29 May 2019 15:41:15 -0000


On 14.05.19 16:06, Leif Lindholm wrote:
> On Tue, May 14, 2019 at 06:32:06AM -0700, Alexander Graf wrote:
>>> But, wait...
>>> arm-linux-gnueabi is the softfloat (v5te) toolchain - if we want to
>>> test that, fine - but we definitely need to test arm-linux-gnueabihf.
>>>
>>> First of all, I would expect that this toolchain will not use T32
>>> (Thumb-2) instructions by default, so much of the code will end up
>>> being compiled as A32 anyway.
>>
>> Yeah, that's why we don't need to pass in -marm I guess. But I also
>> don't see an explicit hardfloat cross gcc on kernel.org?
>>
>> =C2=A0 https://mirrors.kernel.org/pub/tools/crosstool/files/bin/x86_64=
/8.1.0/
> Urgh.
> Yeah, so the default output of that toolchain gives
>   File Attributes
>   Tag_CPU_name: "5T"
>   Tag_CPU_arch: v5T
>   Tag_ARM_ISA_use: Yes
>   Tag_THUMB_ISA_use: Thumb-1
>
> In theory, you should be OK just adding
> "-mfloat-abi=3Dhard -march=3Darmv7-a+vfpv3-d16" to CFLAGS, since we're =
not
> using any toolchain-provided libraries:


In configure we're already forcing soft float, so there's little point
in adding these cflags :). In fact, when I do add them, I only get
configure errors because setting both -mhard-float and -msoft-float at
the same time confuses gcc.


Alex



