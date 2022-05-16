Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nqgPt-0001Pk-OC
	for mharc-grub-devel@gnu.org; Mon, 16 May 2022 15:30:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1nqgPs-0001ND-Bj
 for grub-devel@gnu.org; Mon, 16 May 2022 15:30:04 -0400
Received: from mout.gmx.net ([212.227.17.20]:37009)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1nqgPq-0001hX-68
 for grub-devel@gnu.org; Mon, 16 May 2022 15:30:04 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1652729397;
 bh=hy7oyv2WRUTM6QbRSK6Dv0zVdLo+sG57w1mn4RSWySU=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=Ne6hzh4+DK8NvJO6YtesEjOVq5b61pnd8M0BfTK6G7oeVsCTFZKWti7OSV2wPyRv3
 r0fOquHXZYwdZSUNmjIs9dgBRxKNSaxUtx148YlIZ+5azfdXuN8xABocDFzUR7sGFd
 eJ9qEw5Moxzfe/tfUmNBZxgWUQy73mP4PNwdeTP8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.55] ([62.143.94.109]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N6bfq-1nowxv0CS6-017zMf; Mon, 16
 May 2022 21:29:57 +0200
Message-ID: <675cc8d8-b461-18ec-12d3-5ca7619c98ac@gmx.de>
Date: Mon, 16 May 2022 21:29:52 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Subject: Re: [PATCH v2] efidisk: pass buffers with higher alignment
Content-Language: en-US
To: Stefan Agner <stefan@agner.ch>
Cc: leif@nuviainc.com, grub-devel@gnu.org
References: <af22b6a914c4aba9cce1e2d210804fcebd6d28e6.1652212718.git.stefan@agner.ch>
 <14a949fc-a96e-852c-a93f-2e84daf9dbab@gmx.de>
 <fdc9357212df40772d4b3d453f1f56d1@agner.ch>
 <3138bd6d0e49e418b25ecbe9c5bd79f3@agner.ch>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <3138bd6d0e49e418b25ecbe9c5bd79f3@agner.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:DhZJ/bC+HkonivLQe37PmBb1abnKyJ6ySZoD68xK70pjtKpNRF6
 cO1Nx5AWSyLw+1m5xNS3ehqLoPZOfTFIZihuHjhbyRo52ukNytGCIaO4qTJumo58H5csVLa
 neJeVWsMJQnCrjAwBxMJgWEmkYkSDzSXGmSqE9KSQIODVS9SKjDQ2mOI2y2cAmiMihfTReY
 YcxI40MHciX1Ps35GBiIg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:EFHqwYTtCAY=:2S5R81O3veVt9pfvBWVhYD
 C9Wcng/TeruSkohB3DiL0cCBE9DqzLs2eXlN2yiW9u8O3E7+muUdSY3Y7ga3FXr/MrJ/5rR0C
 JFeY71wziOvQblNU0sTbrzDK6IWNX2evoj69DqSYHd3t0OZM51Y0cGOWHLvxqH54kTFKY/0hs
 nHbh3WykiEXravt8fw+U0aNGIQT9S232pixxMYMwKFYTA1cAN1jtnv/WSbnMHLEZSqEtDAymb
 4ZaFDYxWoMUrABxbAdFaNYv05vTxF3zxNFwanfA91MI+AdzgD2cdaYKBCWlpBe0Ha+ydDNfR3
 os+Ci5bgyWeN8/CbDTpwqq/myPS1YuL/A1hDmdCY8JaVPBrsDE4BxKtxnUNmh9dLujQvmdrpG
 JBIO2sKOE6Zj+tLVnK2Cp3mK385fgxZqXORiZv2CWR/ephCLYd56YdIlXSLgZYu9juEAKqxAr
 w4oaoJYLqtlHx2XscaVLiMFx1nfRGbonCVgz2M7btBJoS6XEKe4v2srPDvhG57ML1WOk7PJjr
 /0zqwi8OykTrR5p4VHJ61CrFQU6OcHuLC6ZNijf3vhjfMbmc1xR6H7nU+0eDtWXAyQth2QVik
 /gxv26pG+SdGSuDND7o6hRE6KjiZ3zZKnkxvvfkUsaiycVom8KfJixAH6A4WHOP5F93uzn5Pk
 yjRerIzS5diqPEi5HNOEp+GOlszqgFF1+hTdB7X7S1eoSVa6JPqPOlERPvOhA90z9yAI3ArSE
 1hl+v0TFpzaBabw5sOfjlg6dPitYW2762vcQahq3sg7BWoCJTAT5VNvJev6mRUJ+DuV/Rs/09
 cJ959jGKZlb4sVQsVSAedFr2D2mmjM2ctQd7KjTOg3nn6VAjLys3aENzeqO7bZ6z60lMQHWid
 0h91KbGCgTOd6CL3pKYrGaMayTpRTL3B53UyrHGTWk/bPGqF8GRqfdVhbJoW7w/t3KZFb1ZXN
 xVMofW3ybwSncRIGQR7UZprW8wTJ1/2wPPUgiEP+nmdCKTnZd57b7wOUOMnbOfa/02mGXnZ8B
 d8dtrWZH3J9zBWhjq5FSjoo8yR0iS5RXbnmNgZrrmx8wXgswN2P+1tkASaUc8maK55GMKhwMG
 fwbYCDhJsZSVeMqJtHym4vS51QS0mLtkknj/g68YJh1KkcAdqxiqZxP+A==
Received-SPF: pass client-ip=212.227.17.20; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: 7
X-Spam_score: 0.7
X-Spam_bar: /
X-Spam_report: (0.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-0.001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Mon, 16 May 2022 19:30:04 -0000

On 5/16/22 14:22, Stefan Agner wrote:
> Hi Heinrich,
>
> On 2022-05-10 22:40, Stefan Agner wrote:
>> On 2022-05-10 22:26, Heinrich Schuchardt wrote:
>>> On 5/10/22 21:59, Stefan Agner wrote:
>>>> Despite the UEFI specification saying "the requirement is that the
>>>> start address of a buffer must be evenly divisible by IoAlign with
>>>> no remainder.", it seems that a higher alignment requirement is
>>>> neecssary on some system (e.g. a Intel NUC system with NVMe SSD).
>>>> That particular system has IoAlign set to 2, and sometimes returns
>>>> status 7 when buffers with alignment of 2 are passed. Things seem
>>>> to work fine with buffers aligned to 4 bytes.
>>>>
>>>> It seems that some system interpret IoAlign > 1 to mean 2 ^ IoAlign.
>>>> There is also such a hint in an example printed in the Driver Writer'=
s
>>>> Guide:
>>>> ScsiPassThruMode.IoAlign =3D 2; // Data must be alligned on 4-byte bo=
undary
>>>>
>>>> However, some systems (e.g. U-Boot and some drivers in EDK II) do fol=
low
>>>> the UEFI specification.
>>>>
>>>> Work around by using an alignment of at least 512 bytes in case
>>>> alignment is requested. Also make sure that IoAlign is still respecte=
d
>>>> as per UEFI specification if a higher alignment than block size is
>>>> requested.
>>>>
>>>> Note: The problem has only noticed with compressed squashfs. It seems
>>>> that ext4 (and presumably other file system drivers) pass buffers wit=
h
>>>> a higher alignment already.
>>>>
>>>> Signed-off-by: Stefan Agner <stefan@agner.ch>
>>>> ---
>>>>    grub-core/disk/efi/efidisk.c | 18 ++++++++++++++++--
>>>>    1 file changed, 16 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/grub-core/disk/efi/efidisk.c b/grub-core/disk/efi/efidis=
k.c
>>>> index 562543b35..dec4e2e8f 100644
>>>> --- a/grub-core/disk/efi/efidisk.c
>>>> +++ b/grub-core/disk/efi/efidisk.c
>>>> @@ -553,8 +553,22 @@ grub_efidisk_readwrite (struct grub_disk *disk, =
grub_disk_addr_t sector,
>>>>      d =3D disk->data;
>>>>      bio =3D d->block_io;
>>>>
>>>> -  /* Set alignment to 1 if 0 specified */
>>>> -  io_align =3D bio->media->io_align ? bio->media->io_align : 1;
>>>> +  /*
>>>> +   * If IoAlign is > 1, it should represent the required alignment. =
However,
>>>> +   * some UEFI implementation on Intel NUC systems seem to use IoAli=
gn=3D2 but
>>>> +   * require 2^IoAlign.
>>>> +   * Make sure to align to at least block size if IO alignment is re=
quired.
>>>> +   */
>>>> +  if (bio->media->io_align > 1)
>>>> +    {
>>>> +      if (bio->media->io_align < bio->media->block_size)
>>>
>>> block_size is not required to be a power of two (though it typically
>>> is). But io_align should be a power of two. So here some logic is
>>> missing. E.g.
>>>
>>> if (bio->media->io_align < bio->media->block_size &&
>>>      !(bio->media->block_size & (bio->media->block_size - 1))
>>>
>>> Or simply use a fixed value 512 as lower limit.
>>
>> This code in grub_efidisk_open should take care of that:
>>
>>    if (m->block_size & (m->block_size - 1) || !m->block_size)
>>      return grub_error (GRUB_ERR_IO, "invalid sector size %d",
>> 		       m->block_size);
>
> Do you agree with the patch as its stands?
>
> I do have to return a test system which showed the issue. If more
> changes are required I'd like to get them still tested as long as I have
> access to it.

Acked-by: Heinrich Schuchardt <xypron.glpk@gmx.de>
>
> --
> Stefan
>
>>
>> --
>> Stefan
>>
>>>
>>> Best regards
>>>
>>> Heinrich
>>>
>>>> +        io_align =3D bio->media->block_size;
>>>> +      else
>>>> +        io_align =3D bio->media->io_align;
>>>> +    }
>>>> +  else
>>>> +    io_align =3D 1;
>>>> +
>>>>      num_bytes =3D size << disk->log_sector_size;
>>>>
>>>>      if ((grub_addr_t) buf & (io_align - 1))


