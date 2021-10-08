Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mYtm7-0006Wz-1K
	for mharc-grub-devel@gnu.org; Fri, 08 Oct 2021 13:35:15 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:34696)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mYtm4-0006V3-OA
 for grub-devel@gnu.org; Fri, 08 Oct 2021 13:35:13 -0400
Received: from mout.gmx.net ([212.227.17.21]:48081)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mYtlv-00080w-Qe
 for grub-devel@gnu.org; Fri, 08 Oct 2021 13:35:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1633714494;
 bh=4/MZhIe4QIJWVbwFRT+LHT4LRjZmIJhb3kjPV/uqAyw=;
 h=X-UI-Sender-Class:Date:Subject:From:To:Cc:References:In-Reply-To;
 b=BgvDrhc2QADvkP4PL1HEY+wK2sPBAqK+CcidXmMuta5OssKAVWpSE9arc9mDIgAEU
 NNkC6G15rBIMI4/u+aAqZTnOafrGtzPG/WDwi+USedlxl6RUT2gTeGEhmGPzH9LaOt
 WbfHQPhPOCYp4TO8VtqP3IiNqUmcHBfTKAlSMpvE=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.35] ([88.152.144.157]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MtfJX-1muZHe48eV-00v7GK; Fri, 08
 Oct 2021 19:34:54 +0200
Message-ID: <fec0cb7f-17f0-6c4e-4be9-2efbc8a01f2d@gmx.de>
Date: Fri, 8 Oct 2021 19:34:48 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.2
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
Content-Language: en-US
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
To: Andreas Schwab <schwab@linux-m68k.org>
Cc: GRUB development mailing list <grub-devel@gnu.org>,
 Atish Patra <Atish.Patra@wdc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif.lindholm@linaro.org>, Nikita Ermakov
 <arei@altlinux.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ard Biesheuvel <ardb@kernel.org>
References: <20210602211235.377366-1-arei@altlinux.org>
 <8735t4lct1.fsf@igel.home> <cddb3cba-1e6e-1002-5b21-7489c34ed2e9@gmx.de>
 <87sg13c67o.fsf@igel.home> <203dba3a-97bd-a9ad-ffa4-f4fdbe392dbe@gmx.de>
In-Reply-To: <203dba3a-97bd-a9ad-ffa4-f4fdbe392dbe@gmx.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:CQOKljXFW6wMQjm5dbtTow8a42OoocxjxAj+vB8C4aWREt4iz/G
 slyw9+qgmp5qP7DGvqAfEfPykWPo1ZOc3hYBUePn5qBXLDHohSwMDsSKz4uqL0AMcojhYXU
 HFJ1rQZ4lyy0YmvGC0eIW6sfLcF0tq0KNwE/k0LQN0tzi/OE5a8wDljCRWWbDBsnA4yH7TN
 cbWRJbXus/yHrZuHUYByA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:Sw+YUBiRlFc=:mz8EJdSXxzBpUanI3oowf+
 pZOt54nlT1hEuqmkpQW7zpJZXImvaBIbkfjT0x4xAZnaJ0xJmMDDK8lRx8WUh0jIjnheQTRzs
 nvxa/046zt2i92J643dMHS22U5YRi02zDkihERNYiu5lsHo7NWFA5oN0CvtqiV89Tu9QK2gIK
 wcxt3KenKrJK2VG9Kns7NPfTLg87heuvTaUt6IoOuhNGeyWAUq2yK34tv8Gy6qiDKYfsJZZPQ
 2euGeZYe5Y8Rdd2D5/GR+tnCj5jkKJWe2GEFIMM3s6PAvy5m+7kPd4pe9PLW1dgEg/3aepvxD
 wOnzil7/lR2/ULXVNzsxS1dlAxsht9T7WujEE33qeUS4Zu4uJHkB0F5wMVK7KjlHcgBCXwRjd
 rh75gAYkDW1mZqa+tm3NUOt7TZ/7od+O4Vaep6VvQNleCe33Kyjkv4G1rUYbVuqsWI1QDvgRx
 TKjoIRh7xL0IMD47bAcOuACVjrkjNjtG5N+U72lSllyxsY32P2My6YOIetS0nlAEIRy7wOtg5
 bSyyhDS41SPCWrCcYGRx5sFGaQxd8ObPF7AIUvtfDTU6+3Nfdlq0rLPByXzyXi7oqY8nsElh+
 NRwPct1xw72XY85tTnt5rhU8ulOkmaSWAh7mCg0lHGTlV6TKjLLX3P7gl7rl/NUTeFYMcJJtA
 HlotOrkaBO6aeaexvIrJ4kTjQWk+EgeCoEhv+NZv4X9kYcPqH0YgqqpZ6BBZKB+P9rHrHeb5D
 hsWKXJiBNlZakNCOjT1/n5lSHvppQ9phA3jNk7OMbx3v217kef3pLAvBABJ39mU6Q+o4X32L6
 VEw6qLAqXZKvjyCftgvd4Iwq58Du/6mxPnmHrFmN43j1/chZH/gEIvZY+TQrSn2dXEnkCXSh9
 +0f7xCmekDdMdd+Yb8lKeP59EORcxbGSdfx4facUyHMJeLZHQ899Ytjtzb98dezJQjyULeKoy
 pQJEOjSSZn6ut21OCmgJOjcYWEIKAgma0H+i0yWUtt8K+f8S/2eerPOOE0K2LlSuR/tf3d7xc
 pw35aSWDZi1/wTuUuZZDznO/1P9N2N/GHz+v9tYv9vSmu6JlZLH7wG/ktlP7h6K3hjYtUv6E+
 5ormqhTNMdPYec=
Received-SPF: pass client-ip=212.227.17.21; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: 0
X-Spam_score: -0.0
X-Spam_bar: /
X-Spam_report: (-0.0 / 5.0 requ) DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001, RCVD_IN_MSPIKE_H2=-0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 08 Oct 2021 17:35:14 -0000



On 6/29/21 15:44, Heinrich Schuchardt wrote:
> On 6/28/21 12:07 AM, Andreas Schwab wrote:
>> On Jun 27 2021, Heinrich Schuchardt wrote:
>>
>>> On 6/26/21 8:07 PM, Andreas Schwab wrote:
>>>> On Jun 03 2021, Nikita Ermakov wrote:
>>>>
>>>>> This series contains patches to add support for LoadFile2 protocol
>>>>> to load
>>>>> initrd on EFI systems. Also it contains patches to load Linux
>>>>> kernel with EFI
>>>>> stub on riscv platforms and unites arm and riscv codes together
>>>>> into common
>>>>> loader code for EFI systems.
>>>>
>>>> That doesn't work with a CD image.=C2=A0 When I try to run
>>>> http://download.opensuse.org/ports/riscv/tumbleweed/iso/openSUSE-Tumb=
leweed-NET-riscv64-Media.iso
>>>>
>>>> with qemu, the initrd fails to load.
>>>
>>> Please, indicate how you built u-boot.bin.
>>
>> With qemu-riscv64_smode_defconfig.
>>
>>>> $ qemu-system-riscv64 -M virt -nographic -serial mon:stdio -smp 4 -m
>>>> 8g -kernel u-boot.bin -drive
>>>> format=3Draw,if=3Dvirtio,media=3Dcdrom,file=3DopenSUSE-Tumbleweed-NET=
-riscv64-Media.iso
>>>>
>>>
>>> This command results in an error
>>>
>>> qemu-system-riscv64: warning:
>>> No -bios option specified. Not loading a firmware.
>>
>> Looks like you use an old qemu.=C2=A0 Nowadays it automatically loads o=
pensbi
>> as firmware.
>>
>>> Please, provide a repo with the GRUB code you have been compiling.
>>
>> https://build.opensuse.org/package/show/openSUSE:Factory:RISCV/grub2
>>
>> Andreas.
>>
>
> See
> [PATCH 1/1] RISC-V: load initrd wherever it fits into memory
> https://lore.kernel.org/linux-riscv/20210629134018.62859-1-xypron.glpk@g=
mx.de/
>

With
http://download.opensuse.org/ports/riscv/tumbleweed/iso/openSUSE-Tumblewee=
d-DVD-riscv64-Build809.3-Media.iso
the error does not occur anymore. It uses Linux version 5.14.6 which
contains the aforementioned patch. So we can mark this issue as closed.

Best regards

Heinrich

