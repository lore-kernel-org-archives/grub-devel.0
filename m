Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1noAKI-00060z-U3
	for mharc-grub-devel@gnu.org; Mon, 09 May 2022 16:49:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:50768)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1noAKH-00060p-39
 for grub-devel@gnu.org; Mon, 09 May 2022 16:49:53 -0400
Received: from mout.gmx.net ([212.227.17.22]:52711)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1noAKE-0003iB-U2
 for grub-devel@gnu.org; Mon, 09 May 2022 16:49:52 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1652129385;
 bh=Nc/oh1Er4a57wZmSWKTlFb5kTYrrxZqo/W/M3R8R4qg=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=UTOSlSdDqK7pKNmAT80lLPsZRkB/Ncg34wn/PjG9R78jIV8uabuiKU+XIWKil54J6
 jx6BZMoHmcGR/YbuLU9c2/AELrnsYYhggORe5xvB53LLKhwgatCHg9CdqtsQW5SvhN
 e7yFUraQFGlrdJjDR8tihocXJPMFNUpYzsk5+ERY=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.94] ([62.143.94.109]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MnJhU-1oFlMr0Zs4-00jKIt; Mon, 09
 May 2022 22:49:45 +0200
Message-ID: <bf9aba6e-28e8-994e-846b-70448e955cf5@gmx.de>
Date: Mon, 9 May 2022 22:49:43 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.8.1
Subject: Re: [PATCH] efidisk: pass buffers with higher alignment
Content-Language: en-US
To: Stefan Agner <stefan@agner.ch>
Cc: leif@nuviainc.com, The development of GNU GRUB <grub-devel@gnu.org>,
 G Edhaya Chandran <Edhaya.Chandran@arm.com>
References: <a1f9fe773450de25258e1e3aa3d2625d85a929b9.1651758823.git.stefan@agner.ch>
 <28588620-7141-eeaa-4fc7-a871143d1431@gmx.de>
 <a83accf3990296cb4bcd1bfbbb455ebc@agner.ch>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <a83accf3990296cb4bcd1bfbbb455ebc@agner.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Dd4n0coCfS8eUxBkG0F6j8SpNnOQwUXqCDcf1XrOAvSPT5ucB3o
 Ix3axaeoSi3QoPWSBwl38z72wdoK7OvR/iZ3auSo5dfQ3HB+/UaDVfmO6GX6G+v78rWq+aS
 imw6RTeh9L8nPyJe6PGiYgfiDg/yuulvotPubphn1ZKRBW2DA9WQ7GNZzh/7arNh1gTKHIH
 s8pwUXE6/AOC7/TIrPzDg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:OUHG71mfU+U=:Cqzg1NdF1rQjk9N8sARabw
 eQPBAy+jhlHgTr2fXZvKqqRNFkhOGKsHz3L8na9odUZyS+oMRDckpAA4fEOyxmoyOxmA/clLX
 4x6ZyuHEsk4LSOIQHanNgbpFXFbSF15Tar2noH8tbPn/OkKO8mMs5RpEVgWkXVJ8UwM29c42u
 c4oTEG2ZUt9Rizh10JMnn6YF31D76RVnnOwOCqrKiz7PRUxC2gKIlpSqOAUZ6B1k3dwLc+nKw
 7wnzQzkMIyCVQPRk+IIyJkJO0A9tgIqnAQwIbKBwRirV7+zE1FJCqNXvz8BykeXBkTe2BFY9i
 gokhhKuTRYIIyGevrn/uaTC35UDjad7vJ+H4WsIesFYm7jukXuSrO/uLNsMPMVmkgrGr3gzbm
 6tVvGkg2p3HqwwpSWI8uClrsjEtVI+GOAWzX9HeRNMfCnqfh1ueL1tk/eQCpBZB1zOWu3Rn9g
 fE8HUwtmkLw+NPVpHOawGQMMtPQSaY1v45L/tfTz5Dv06uzfvJ1+ZfBwzZx2CS7DE/JXQOtSX
 ZZSKiGenBgFBe/VlAuBF38xpXIKRncuE1A3nRph+IhikeSmOU401xhfeJiTl396EwHVO3k3Y8
 lKZFwxCrc1Lnq3HOSdamEUrV2WER8nu7JX63d7HMUrRx6pd67SSgUu805wOHJVWQ/l3ynfmjS
 sIXDi94JrERMyQHRAXlPX9HIXnYlunnESSiZniwC4xBgNMTkFiwuyB29RDVv82sh+6ObevgwJ
 qmZucVOYHox2tmgoB1ZeE9YmqoFn6sFKjC2UAOjyb6GtGi71ghU8bg27hCkQX0b8rH9vPxNqv
 iiJ0H39Bd/8XZ4p/4/37D12UVN3r2ipvFi4Wska2SNBJUN7AW3jGOZZZWnbG2JYfMXZWo3hk0
 ytuHcZQVKlZIr6mL+fzrQrcOhGCL9Au6n3k8y+w1GIxEfz0nCIEqmYVfHWoW2aZLrHAz8tekt
 LYGO2ulo375A9W3EykCfR8BRNlaY2NqqDQoVWbVjyrCBU5ZWSQpt/LFPZ3iEwb+mElwEbSHrr
 SVzBkl22dSm3OoTI+B0j0iN6ISfeedeRNw3ZneCMquhO2t4pp/ICgAQsCXBY9M9LLF0qDkMqQ
 bamJpPv5M3bz8A=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 May 2022 20:49:53 -0000

On 5/9/22 21:45, Stefan Agner wrote:
> On 2022-05-09 21:19, Heinrich Schuchardt wrote:
>> On 5/5/22 15:54, Stefan Agner wrote:
>>> Despite the UEFI specification saying "the requirement is that the
>>> start address of a buffer must be evenly divisible by IoAlign with
>>> no remainder.", it seems that a higher alignment requirement is
>>> neecssary on some system (e.g. a Intel NUC system with NVMe SSD).
>>> That particular system has IoAlign set to 2, and sometimes returns
>>> status 7 when buffers with alignment of 2 are passed. Things seem
>>> to work fine with buffers aligned to 4 bytes.
>>>
>>> It seems that IoAlign > 1 means 2 ^ IoAlign. There is also such a hint
>>> in an example printed in the Driver Writer's Guide:
>>> ScsiPassThruMode.IoAlign =3D 2; // Data must be alligned on 4-byte bou=
ndary
>>>
>>> Pass 2 ^ IoAlign aligned buffers to make sure GRUB2 works properly on
>>> all systems.
>>>
>>> Note: The problem has only noticed with compressed squashfs. It seems
>>> that ext4 (and presumably other file system drivers) pass buffers with
>>> a higher alignment already.
>>>
>>> Signed-off-by: Stefan Agner <stefan@agner.ch>
>>> ---
>>>    grub-core/disk/efi/efidisk.c | 12 ++++++++++--
>>>    1 file changed, 10 insertions(+), 2 deletions(-)
>>>
>>> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidisk=
.c
>>> index f077b5f55..0fc2f0826 100644
>>> --- a/grub-core/disk/efi/efidisk.c
>>> +++ b/grub-core/disk/efi/efidisk.c
>>> @@ -553,8 +553,16 @@ grub_efidisk_readwrite (struct grub_disk *disk, g=
rub_disk_addr_t sector,
>>>      d =3D disk->data;
>>>      bio =3D d->block_io;
>>>
>>> -  /* Set alignment to 1 if 0 specified */
>>> -  io_align =3D bio->media->io_align ? bio->media->io_align : 1;
>>> +  /*
>>> +   * If IoAlign is > 1, it means alignment by 2^IoAlign
>>
>> The UEFI specification unambiguously says:
>>
>> "IoAlign must be a power of 2, and the requirement is that the start
>> address of a buffer must be evenly divisible by IoAlign with no remaind=
er."
>
> I know.
>
> What are your thoughts about the comment in the UEFI Driver Writer's
> Guide?
>
>>
>> For instance U-Boot will set this value to the sector size (typically
>> 512). As
>>
>>    0 =3D=3D (int)(1 << 512)
>>
>> with your code below you would set the alignment to 0 for U-Boot which
>> is obviously wrong.
>
> Ugh I see. I wonder if there are other system which have such high
> alignment requirement. The systems I looked at had it set to 0 or 2.
>
>> There may be UEFI implementations that are broken. To support these you
>> might want to set the alignment value to the maximum of sector size and
>> media->io_align.
>
> Hm, how can we detect those implementations?

UEFI firmware vendors try to pass the UEFI Self Certification Tests. But
only for the Ata Pass Thru Protocol I could find a check for IoAlign.

A test of IoAlign for the IO block protocol is missing. It should both
test that IoAlign is a power of two and that a buffer which has no
greater alignment then IoAlign is usable. You could file a bug report at
https://bugzilla.tianocore.org/ for product 'EDK2 Test' to have such a
test added.

A typical constraint for alignment is given by DMA transfer which often
requires 32byte or larger alignment.

Here are some alignment values used by EDK II:

OvmfPkg/VirtioScsiDxe/VirtioScsi.c:1172:
Dev->PassThruMode.IoAlign =3D 0;

NetworkPkg/IScsiDxe/IScsiMisc.c:1793:
Private->ExtScsiPassThruMode.IoAlign    =3D 4;

Platform/ARM/JunoPkg/Drivers/SataSiI3132Dxe/SataSiI3132.c:108:
AtaPassThruMode->IoAlign =3D 0x1000;

Silicon/Hisilicon/Drivers/SasV1Dxe/SasV1Dxe.c:920:
SasV1Info->ExtScsiPassThruMode.IoAlign  =3D 64; //cache line align

There is no easy way for GRUB to identify misbehaving UEFI
implementations. Therefore I would not use an alignment that is smaller
than the sector size when allocating buffers.

Best regards

Heinrich

>
> Maybe we could just add a work around for the number 2 (as this is what
> the drivers writing guide was claiming to cause an alignment of 4, and
> seems to be the actual problematic value in practice).
>
> It seems that multiple Intel system are affected, but also Hyper-V based
> virtual machines. This came up when we switched to GRUB2 with Home
> Assistant OS during rc phase.
> https://github.com/home-assistant/operating-system/issues/1830
>
> --
> Stefan
>
>>
>> Best regards
>>
>> Heinrich
>>
>>> +   * Note: UEFI spec claims alignment by IoAlign. But there are syste=
ms
>>> +   * with IoAlign=3D2 which return status 7 if 2 bytes aligned buffer=
s are
>>> +   * passed.
>>> +   */
>>> +  if (bio->media->io_align > 1)
>>> +    io_align =3D 1 << bio->media->io_align;
>>> +  else
>>> +    io_align =3D 1;
>>>      num_bytes =3D size << disk->log_sector_size;
>>>
>>>      if ((grub_addr_t) buf & (io_align - 1))


