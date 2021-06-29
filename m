Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lyE2Q-0005gc-Qv
	for mharc-grub-devel@gnu.org; Tue, 29 Jun 2021 09:44:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:41964)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lyE2P-0005as-8J
 for grub-devel@gnu.org; Tue, 29 Jun 2021 09:44:29 -0400
Received: from mout.gmx.net ([212.227.17.21]:48131)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1lyE2H-0006u8-VK
 for grub-devel@gnu.org; Tue, 29 Jun 2021 09:44:25 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1624974254;
 bh=5w5HIWqifQTS334uNmupeADeX8jp7Rwmqf7lcimrBs8=;
 h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
 b=gyb1eJAHB8y1itLuTgWxlXGqnLY9W1l8VipZpVraVwrMHEOGttTSdOkwu7+DP2pIq
 TjzLERBHb/fnXwU0+xyfY2gBturBrZOMgGDdMwk1ODz53+CKm2CxAUc2W74nKltx4p
 M08AH0e040k66hC+50f5p9L9eusvAbJRkSfOpVd4=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.35] ([88.152.144.157]) by mail.gmx.net (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1N2E1G-1lElCy2Oq6-013gZX; Tue, 29
 Jun 2021 15:44:14 +0200
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
To: Andreas Schwab <schwab@linux-m68k.org>
Cc: GRUB development mailing list <grub-devel@gnu.org>,
 Atish Patra <Atish.Patra@wdc.com>, Daniel Kiper <dkiper@net-space.pl>,
 Leif Lindholm <leif.lindholm@linaro.org>, Nikita Ermakov
 <arei@altlinux.org>, Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Ard Biesheuvel <ardb@kernel.org>
References: <20210602211235.377366-1-arei@altlinux.org>
 <8735t4lct1.fsf@igel.home> <cddb3cba-1e6e-1002-5b21-7489c34ed2e9@gmx.de>
 <87sg13c67o.fsf@igel.home>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <203dba3a-97bd-a9ad-ffa4-f4fdbe392dbe@gmx.de>
Date: Tue, 29 Jun 2021 15:44:13 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.11.0
MIME-Version: 1.0
In-Reply-To: <87sg13c67o.fsf@igel.home>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:hqkkuXUCyQ/CqmfteUNooijUZyyRLvwyY+tcpNenfxL+Yx5QdBD
 VSocTywqRi8LKMfBHukjR2WXa7F71aKR4M4/ERtqh77cFp6Xpjt1CKsz1aJhEm4Crt1YzvV
 AcBv86bPLM5/A/JJGXylE8jygswlIQZJYR8P0fwsSV5CYomqtrDeRWBEMPgaDqvSJSTRK54
 Ykq2uJ8kO8+X5cpX6Ddcw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:iuXwEhXJsi4=:vanQDlMY2LtO0OVfkkAQDN
 I2kPApXQGc5op8r9Miq5JeZnwavEMTtggSMiFXvLAcAXV5xMAhWxGDWthPwa/6/Wbr45CUvI7
 Cc0yCQVrTyNhqNrg6F9x4xAS4ToEX0uywtXQGBJEJSvKwSmqHA44r0unpW/FA3A/wU6CYCEIt
 AUST0ChmbK2HhhJ1mOacFeIoWXV93Ov7kK7m8UfbFC/rKr0HWUG/Cb6/jjYwhOevBSXqnfeNH
 YL0Pap1EdZmw/lnzHttnkS2ya6bncHAqW29nqSo76bn2pKlL6qaSHdMLVloXujSUteIjKGoSU
 J1bsmL6iYXN2u8WUIeSyXW244oNV2qcQMBiTn3WmrKnu7ThDD4bhAUqrTcul8ERTwM3736VIe
 DmLaanhCkYKE/4xWwKKlw/2c0hmdcUyPTLnznn0FGc8B3SbFZ/bww2CDRwt0qHL57jOShOgd/
 KeZZC3VnAHxTwuNWYJUFQTcpYIJyxOlbZ9NvSK+CxsmGLU2xIUNeCb9Ch4XS3qZLwKoLREnaB
 jNx0eCFtnumqX3/no7WIjRa1eClZYxzhXqD/hY3dt8gLLRIlmbxGF17OM3ZhPP3cNphWfTCH3
 pCh82sNFXcbojetbV+MnPOKCo2nBwu+4ggTMwHd4p03dwpMPpsqAAIo0mhRpRg06KYUCoe7aP
 wjEw6ea73qKB5hQsm++DqrQLu/P15GmOByvjxlVBnQKOKIpjxrlWSkPJ0H9TGJ3OdWNPxgue/
 wYQyuec8EFwaCyMTlERu7CbRGbchTbVylqdTVQu0JR7MOliVSSp/R/8Us/7NtZ93W+HgaC3zC
 XSDXoN8AKZXG9cq2Kyz6KGMN7RySctrSCtbLsitdgvY6f5wwZ0dYdU6DObw224sLiVnhskMDF
 cfpv1/9Mp18tmz6jUMO8lTB8FLBKq+XlB21rM4JQQrdCa2TtOqFpEqGrLKzGap6YQv8plXyLg
 KFSlou2Y6Kr1N0Sj75xaDLbkLIq/+BdTt2w6IUD10I5xhfYz2ZRmGqi2JWps9tsImIPZkHOX9
 KoxN5iIBSRgr9dfAbcQQzw+nHmjjGsb5a9FuZz7AEsBdKMTCih6fgfsFW/iW7FWmLCZZu0qTR
 hYe3FTGgj/spIbh6AuRgjyrO0T0jHpyXAHi
Received-SPF: pass client-ip=212.227.17.21; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 29 Jun 2021 13:44:29 -0000

On 6/28/21 12:07 AM, Andreas Schwab wrote:
> On Jun 27 2021, Heinrich Schuchardt wrote:
>
>> On 6/26/21 8:07 PM, Andreas Schwab wrote:
>>> On Jun 03 2021, Nikita Ermakov wrote:
>>>
>>>> This series contains patches to add support for LoadFile2 protocol to=
 load
>>>> initrd on EFI systems. Also it contains patches to load Linux kernel =
with EFI
>>>> stub on riscv platforms and unites arm and riscv codes together into =
common
>>>> loader code for EFI systems.
>>>
>>> That doesn't work with a CD image.  When I try to run
>>> http://download.opensuse.org/ports/riscv/tumbleweed/iso/openSUSE-Tumbl=
eweed-NET-riscv64-Media.iso
>>> with qemu, the initrd fails to load.
>>
>> Please, indicate how you built u-boot.bin.
>
> With qemu-riscv64_smode_defconfig.
>
>>> $ qemu-system-riscv64 -M virt -nographic -serial mon:stdio -smp 4 -m 8=
g -kernel u-boot.bin -drive format=3Draw,if=3Dvirtio,media=3Dcdrom,file=3D=
openSUSE-Tumbleweed-NET-riscv64-Media.iso
>>
>> This command results in an error
>>
>> qemu-system-riscv64: warning:
>> No -bios option specified. Not loading a firmware.
>
> Looks like you use an old qemu.  Nowadays it automatically loads opensbi
> as firmware.
>
>> Please, provide a repo with the GRUB code you have been compiling.
>
> https://build.opensuse.org/package/show/openSUSE:Factory:RISCV/grub2
>
> Andreas.
>

See
[PATCH 1/1] RISC-V: load initrd wherever it fits into memory
https://lore.kernel.org/linux-riscv/20210629134018.62859-1-xypron.glpk@gmx=
.de/

