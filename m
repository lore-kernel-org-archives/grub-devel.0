Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lAUZy-0005wx-Mc
	for mharc-grub-devel@gnu.org; Fri, 12 Feb 2021 04:17:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:50880)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1lAUZx-0005wU-Iz
 for grub-devel@gnu.org; Fri, 12 Feb 2021 04:17:33 -0500
Received: from mout.gmx.net ([212.227.17.21]:58045)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ml.lawnick@gmx.de>) id 1lAUZq-0002Vf-38
 for grub-devel@gnu.org; Fri, 12 Feb 2021 04:17:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1613121442;
 bh=4e+QIY+cuHdIzsgk+gg5YHIbAH5C+aJoxppoX9bqVhE=;
 h=X-UI-Sender-Class:From:Subject:To:References:Date:In-Reply-To;
 b=i0PIe65n6jfVCYMEl8b56/5tN/kYb//v/55h0EcFcev3c0TbUVSFc3wzVS6pugyGn
 FNZYoUSM9YwD0eefYjmPxTSY0mScs6C37GVNPAFT9PaXIPLO4CDnBHDTXsFfBca8tA
 TMXxJLySG7um6BJi/LhVwdnpJehtgk17tNPiF0A8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [172.30.9.7] ([131.228.32.167]) by mail.gmx.net (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N2mBQ-1lthEc0p8m-0132aQ; Fri, 12
 Feb 2021 10:17:22 +0100
From: Michael Lawnick <ml.lawnick@gmx.de>
Subject: Re: [PATCH v2 1/2] efi: SPI NOR flash support
To: Heinrich Schuchardt <xypron.glpk@gmx.de>,
 The development of GNU GRUB <grub-devel@gnu.org>
References: <dbb0132e-54d1-f1ca-4d42-fbf81d8e9c86@gmx.de>
 <521ca300-6d1e-94ed-c87d-f4005a1f7870@gmx.de>
 <f121d27b-7ad0-bde2-11f8-25f7e2099dd5@gmx.de>
 <60272707-3e9c-2f7c-ceed-3ce1337f65b2@gmx.de>
 <ab9f7368-d882-1114-7bab-935a56dba529@gmx.de>
 <573c30ce-cc77-4188-d769-f7db636cfef6@gmx.de>
 <e651d634-18e1-7586-797d-a1fde270f1d4@gmx.de>
Message-ID: <056bd2c3-33d8-19d9-8f17-0364add76228@gmx.de>
Date: Fri, 12 Feb 2021 10:17:21 +0100
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.1
MIME-Version: 1.0
In-Reply-To: <e651d634-18e1-7586-797d-a1fde270f1d4@gmx.de>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:UR4FKf/FqFBA2kCxnidv/vtw++MnOnS3pkKQ26TEDb03RzXKdaj
 B/7TGW/8OVovFBtnk4Wi6l20cPOzdxijGF2Kcnc+X4dLmiCMDOlWIUxCugw3YQq9YTU9RAm
 BLn4mT6uaie+0SJu4QixqfdZgFWLIhmLmJByaZj7EdX8DOxXMo/STyG2VhUW4/YRXHLKxCx
 Zs9JffFJJBHuoiGWE7VGA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:dD/L4vbxXXs=:M5BPYtA70ue7lEAwA2EbLf
 Fi1UvEQ060YBFlYTelsKMj0dEt8zYVNpvQOXSvc8LTpVAJF19a0FqaaXL7PCHwq//qlcebL0U
 XGeXySBqgvGZW/0agXLlNlcgP49PMZKJUwgaoEQXWGyMNrw/xB44sBEj/z0gvkoGu4Wd/vFqH
 5JxWzC3UkWo4FbCogkYrV56ENKbprYJ/nw7PHxIzn2i9zwdPxphI023o1i1oElCxxToE4YWPc
 cZoZy8+QDYbs+/o2WEjW3mg9Va5ll7ooUS0jMI6thjaZJDlRU+w8Uru+PXDn3iR6DUnG/Ra92
 SC+1+pb5koEydy9FB4G2DhTDtylxU5hUg/tSsS6Vl0uLIziDyidNgeW/iPkeYHC0Kht7gSp/G
 kT+kwhEMovA9wzJhCN718r9Syt1sBfHC3hTO6D6TjeNdmUIRN3gkE2+wmepRAXX3V5j9Dh22Z
 PC/xcQLpicEpas8+pud8XxEPogSzvi0HqtX1U3yMZqk9IvXAB/+wxnOpt3K9tNx9HI5RBWF2E
 v9cQrn99dSzAqX0mXx40qJvXf8Akq6Zml7mlJF/nHNfFqgENnDJn4ki2uoPIRiLiwj6vfkzf1
 9C3pvCLCvBN6POLs9lzbo6HH5AtRK+WVHojWIoHSwMksa5XkzBPgbZlEnwre9z802GpK8MBV1
 bgw1bax2ctjAWH+K2PhIzalycH1Ewd3xaxTShv0IQ4BNYN2qOcyMWph7kv5Douw7BFiHI2er9
 i0O1Hq/P+fzyokEGbpqUW7XpB+QrfQoQCuwz36G9rTW39vHzUNgwKCwxzn/AD1dzP9u1ZU3lt
 rhlEWNe+W9goqlUdIuy+tUvBzjTZmH9iYJdQMI/zy0OH8ATaxHDx88/0QCDr2HPQ+px1S7BOe
 jtB8EhtCIED334Hc4dkg==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=ml.lawnick@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.119,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 12 Feb 2021 09:17:33 -0000

Am 11.02.2021 um 18:16 schrieb Heinrich Schuchardt:
> On 11.02.21 17:01, Michael Lawnick wrote:
>> Am 11.02.2021 um 15:04 schrieb Heinrich Schuchardt:
>>> On 11.02.21 13:50, Michael Lawnick wrote:
>>>> Hi,
>>>> Several boot parameters are stored in our SPI flash to configure the
>>>> systems for different use cases.
>>>
>>> I still do not understand why you need access in GRUB. You can read an=
d
>>> write the SPI flash in U-Boot on your embedded system.
>>
>> In our latest system we get U-Boot from vendor. We try to change nothin=
g
>> in it. To execute our boot management we let start GRUB as an EFI app.
>> The boot management needs configuration information which depends on
>> customer deployment scenario saved in SPI flash. It is our boot
>> management S/W which uses the EFI_SPI_NOR interface.
>
> You should consider upstreaming your board to mainline U-Boot.

This is in responsibility of the SoC vendor and as far as I know part of
contract.

>>
>>> Maybe you could provide a short example script showing how the new
>>> command would fit into the GRUB boot flow.
>>
>> The spi_nor command is more intended as an example application and for
>> test, not intended for real use. I have no problem to deactivate it by
>> default (put it to separate config module) or even completely remove it=
.
>> My real point is the driver to abstract away the H/W and take EFI into
>> use if available.
>
> U-Boot does not provide the EFI_SPI_NOR_FLASH_PROTOCOL. How will you
> ever use the spi_nor command?

After upstreaming of current version it will be.

> How about creating a UEFI application that can run
>
> * in the UEFI shell
> * directly from the UEFI boot manager
> * from GRUB EFI
>
> and upstreaming that utility to Tianocore EDK II which already has the
> protocol that you want to consume?

Even Tianocore depends on support by underlying boot software.
No gain.

All in all you vote against adding more EFI support to make GRUB more
H/W independent?
Whats about EFI-PCI which exists only in form of *.h files?

KR
Michael


