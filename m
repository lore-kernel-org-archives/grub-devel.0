Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mXh1m-00073D-RW
	for mharc-grub-devel@gnu.org; Tue, 05 Oct 2021 05:46:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:42052)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mXh1V-00070n-0S
 for grub-devel@gnu.org; Tue, 05 Oct 2021 05:46:14 -0400
Received: from mout.gmx.net ([212.227.15.19]:52023)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mXh1S-0007EJ-7p
 for grub-devel@gnu.org; Tue, 05 Oct 2021 05:46:08 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1633427153;
 bh=KzkJqAPQ7wep+fVCM6sQzReoNRkpa0PDvWdCKcEG3XA=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=hUWWRAugjHiOS9ZWUd+43JM32UNE111s/wU/U1NvtAsEgn7bJo5vfnEdkMCL+6xcI
 NGBMq7v+cDhgHzZutFsStwLLXdIgXAWdAZziFaiwNGyJ2Gh21gapj0mQHkXEyRuh7g
 Kb96F6Q44f35VHnSnjIIziPNhvmPMjUck9O0wz28=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.55] ([88.152.144.157]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MaJ3n-1mJkdo0tN7-00WDUb; Tue, 05
 Oct 2021 11:45:53 +0200
Message-ID: <2cd1f905-8b96-131d-ccbb-34e535a030c5@gmx.de>
Date: Tue, 5 Oct 2021 11:45:48 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.2
Subject: Re: [PATCH v2 3/7] efi: implemented LoadFile2 initrd loading protocol
 for Linux
Content-Language: en-US
To: Andreas Schwab <schwab@linux-m68k.org>, Nikita Ermakov <arei@altlinux.org>
Cc: GRUB development mailing list <grub-devel@gnu.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Daniel Kiper <dkiper@net-space.pl>, Leif Lindholm <leif.lindholm@linaro.org>
References: <20210602211235.377366-1-arei@altlinux.org>
 <20210602211235.377366-4-arei@altlinux.org> <87zgs3h4de.fsf@igel.home>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <87zgs3h4de.fsf@igel.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:kdbcMCyPkbEIdsOox77rVflY/v2+flFv2q5RcgZntSZHRqI1C5t
 YkvIZ1d+7tVs3qrCvTDVVyys0Nq0PmkdSqSyToqrAgBMud5Qusyjv3tj9KenV+XBf1rLrAQ
 dWTpCDln/1B4HagQWfQQ//Ske6X/+ZcQkGD6x5xByeDNhVlCgUtY3Y8yga7q5xPFLht/3pp
 H3APokM16gwicaJYe5/wg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:N1OEIIS2YLk=:L8UbKkc33Uhr1enNQNOSS6
 q6BIDh2rsK9D7PbZW7hkmb5uiigpcI0QBKZT1Zr3yqUYbttbd8ZDHVcaibKDGmPFQK5I9NW6z
 lzrTD3dYJ3tnxaKeeX/1wLwbaW6tcwcIB4TxDAquby2xRfsfOVSkZgYOeIAdYZKVdayoqcYWL
 TDF5Ii5ekm6tY3UjTtaij41bQBPt12WnP61D9AWloxWcWUSxd4gIddQ/dj7d/c314B0x+t5Ql
 cJwhR2TvY+Ph8x/RL5rJFchLof/PkkxMh3depoMMW9YgLF91WFW06GZNp1q4bZvPigdSlqj+D
 xtI7MxMFB+Z5Cr6zwgzIcQsC/fiT1eE0O4/BGQ6+DeSjbqgU59PLXGftDMdNV4sea/ohucBUF
 gfNC7QqOzgPmGrGDy3r0Jokf1BSTFBMU17LA8LS/ogTKSLNcl3ly7iSsymfgEyGOLlOs39Beu
 itxMLQoRxwMIErSbXt48JapSw+j2j0qIXbJ4Mym+QHNAdgVEP/NLqK44swvxcKA/7ekKh5wpK
 UOguL+3zE5JnosXpWspnOqa5l7qB2rexe41ZVEk1zWP/CwF0JUhtAyaL14akBMKnx7wT2uFlu
 AphICwi6I8rW6UN2ZjHZmDNvv89AhfxQyhvmG0Yhp/gA0KDVpSLL8OW9mCfHU8NcLS3bCgfAW
 bvAShVEbQAsjOzwHvKmSmHCGVibaG6RseQI5TvpsjpyG8bsMk9jya+XUQeQnW5kxOa1uXkXmz
 y/Wtx0zGCHAGBMiR1WXJ43gt6kwiLK1J00VJ84YESyz5wUHwkuUEVgOE1FYqESq7n6XCoKwK5
 OzgxjH+ANvizEXrnDNCv/dgrsE/RYV8SD/LIU+A0XRfl7vI7QRVyF92tojeVPWzKjTlqEk6xf
 c9aRv4uuzpWQ1yPiPSinWVPf00+geW2wjhKRPKtxUAZDH0aTkbVPe8nBmYV1TAEC9yrl6cniX
 bkU2NdYtCVQkoVDpR3zdRS47hCxk6e2XCVeP5W9T+bGwtZ21I4JxWWdDSqlVoU8mMHwl7164k
 AwPUBhcBlpVEdP89mYDAa1/JgJhDI6ygx5Uf8CULExom+EPsTfxsYGrnKODARqA643Eu3fU+H
 UsLHt94PuaP+ls=
Received-SPF: pass client-ip=212.227.15.19; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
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
X-List-Received-Date: Tue, 05 Oct 2021 09:46:14 -0000



On 9/23/21 14:18, Andreas Schwab wrote:
> That appears to have issues with loading the initrd over network.  I can
> see the RRQ packet for the initrd arriving at the tftp server, the first
> DATA packet sent out by the sever, which is acknowleged by the client.
> But all subsequent DATA packages are never acknowleged by the client,
> which just times out.  The kernel is loaded without problem.
>
> Loading kernel ...
> Loading initial ramdisk ...
> EFI stub: Booting Linux Kernel...
> EFI stub: Using DTB from configuration table
> error: ../../grub-core/net/drivers/efi/efinet.c:81:couldn't send network
> packet.
> EFI stub: Loaded initrd from LINUX_EFI_INITRD_MEDIA_GUID device path
> EFI stub: Exiting boot services and installing virtual address map...
>
> Andreas.
>

Hello Andreas,

Do you think this problem is RISC-V specific and related to the series?
Cf. https://gist.github.com/kvaps/4a61233e4427740c636a0cbd885e54cd

Should the problem in the network driver stop merging this series?

Booting on RISC-V works fine on block devices with this series. I would
be happy if this series were merged as is.

Best regards

Heinrich


