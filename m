Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mY1pe-00020V-Ey
	for mharc-grub-devel@gnu.org; Wed, 06 Oct 2021 03:59:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51892)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mY1pd-00020H-2u
 for grub-devel@gnu.org; Wed, 06 Oct 2021 03:59:17 -0400
Received: from mout.gmx.net ([212.227.15.18]:38835)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mY1pX-0006oX-Ii
 for grub-devel@gnu.org; Wed, 06 Oct 2021 03:59:16 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1633507142;
 bh=5xGB9zM4kQLrccpEJQ5yZIqY4NuTFM8KzDLlYPmiQEQ=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=WvRr1QfAx6z8W1xnzFmFa7A0pon+Cze0vHW7IS0fMDIaCuEdGm9L6op0eubpQEgD4
 7DZoe9Z49vhYOjaRTfcgYKR4V9UkTbg4xS/P+esn6vbtciHfJ7w+zHHafHExW0qtel
 KCwdVuEBxsezG5KqAmZqS8jmjO00YPxq+huUFF+4=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.55] ([88.152.144.157]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N49h5-1myFpH0mH3-0104TK; Wed, 06
 Oct 2021 09:59:02 +0200
Message-ID: <94bf1f95-c9a8-fd91-2473-dcbb452db835@gmx.de>
Date: Wed, 6 Oct 2021 09:58:47 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.2
Subject: Re: [PATCH v2 3/7] efi: implemented LoadFile2 initrd loading protocol
 for Linux
Content-Language: en-US
To: Andreas Schwab <schwab@linux-m68k.org>
Cc: Nikita Ermakov <arei@altlinux.org>,
 GRUB development mailing list <grub-devel@gnu.org>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Daniel Kiper <dkiper@net-space.pl>, Leif Lindholm <leif.lindholm@linaro.org>
References: <20210602211235.377366-1-arei@altlinux.org>
 <20210602211235.377366-4-arei@altlinux.org> <87zgs3h4de.fsf@igel.home>
 <2cd1f905-8b96-131d-ccbb-34e535a030c5@gmx.de> <87ee8zkcry.fsf@igel.home>
 <e4ee1eca-46ff-6b95-a9b9-7190369c9f60@gmx.de> <871r4zjxqb.fsf@igel.home>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <871r4zjxqb.fsf@igel.home>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:HqwU8iAp4eflmE/67ijfzUirKyAGUdIh2Fx7QPENRRm/DNW+9EC
 uLUe5d9fGD0Os6REbuWMw9wWsxt9MKzRL7MSs+ZIGOAGzvT5pOJXLXrDT+vRbC1SW4zLS0t
 8ZglzA0UypTJ9Bd+McVJ2+5szhi0aNTzS25iJkbjTf0AHAvpRcuXXwwOiRVPKP0fUFvXMjk
 RKjuH8B6eugHTPoQgkj3w==
X-UI-Out-Filterresults: notjunk:1;V03:K0:83birM7coG4=:Tu2Zawo9C9gjn7SDM+D7fB
 qkDop5NLJD0t/O6uY0RB8xb8dLTQRbaRaXBxG1Pm6UdXTEU6NMhvyUmrp0rlANI7DUYInUzaG
 HvlQjUZmvkPsGOqgiKT2ZX7N9IuZui623M4u1cRmIbq4eP+cD1V8V4eai1l0jlKgkr6nP0OgJ
 ojlmFHG40kmjG2cUYrJaDDuikrga4ZnKNIwJNMGxxSRvdVlJRd2EGDRKEWMjVQnxJHlw7EfH2
 BEK+yoTewBQgeU2VxSWwMSXWWVFHpYUplABEzuGHln1u7mKwQHOII+DU2G0VC0dznHi6giFq1
 siax40joYD7eC9poe9sWHsQZ6VjJCwRyTzomHADkzU1G6P0fO/Xr+JpInrumCvlWVpq/xy4Cn
 0pjQf0cM6MNiCpPUUA/wZq77zxJjWF0F7D2cWhwBZYzzJgi7hZRqK7ylJmjNoSUIfAmYzzCLm
 dZ+shbKd6TIwbUyTTC/ZYPkF8CzT32W8Pzk8393ULqMoxTffzZaC6tMX/MmvDjIxuUIPWlOFd
 A3Xokne0raGf3IMXohsf+sYoENtqfwvHqr70Sev2TVYXschY2mfiRSSieDO3OQuwxLwYcLQJQ
 X5MHFX6tt/VYlVuDm6sTSL5cvsX6Gw1FSHl8sgvUGAoNdrPkrP0lGuqUe2losT+3BAWxXRU77
 NBLJab7EgszD+xM+qUhSn3kuXqOZWDd+KK0UJSaYwpPvs83dp64nW5D6fEAnVg/m2wAPVPzGo
 zKPuoImUesygt+nf/BJ2dy9UH6QPXmux3bWdS5ENyiTpg2KPb23zATDxdz4BTPiFlVg5SFIS8
 AsZHhX07Ih7im/e6QaTx2Mk2yZm/wxBNAYmgM23soH3rsWf6mloV3fSEsXNhPpHFttikn/P7Z
 9YHBruQRgf68vIIv+OuunlCT5mcNGUVWZTc82ICUXf20meI2DMxQjANrZOjmU2yBpn9gj3Pik
 qaJfVM2BQCwkGwuY4zl+Lsn+MJPsQVdS4puP+NvGYk1FHimIbtOjk13ngtGrKl8u5mzrwgGKx
 YLDgDiH6APozLs5hWQJ7K+HFeHX/vgwACJf89DSJP1rcPpU3eMcx24L9CKq2XK1Umovo46ZuK
 TKjaDvliSmUhZE=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Wed, 06 Oct 2021 07:59:17 -0000



On 10/5/21 17:30, Andreas Schwab wrote:
> On Okt 05 2021, Heinrich Schuchardt wrote:
>
>> Before the 'boot' command the communication via TFTP seems to work fine=
.
>> The init command can identify which file exists on the TFTP server.
>>
>> The boot command calls ShutDown() and Stop() on the SNP protocol and
>> closes it. And then tries to open it again for the LOAD_FILE2 protocol.
>>
>> The question remains why the protocol cannot be reopened. It is unclear
>> if this is a GRUB or a U-Boot issue.
>
> The strange thing is that the first two packets+ACK still get through.
> Maybe related to the size of the following DATA packet?

When the initrd command is issued it checks that the file exists. It is
after the boot command that things run awry.

There are multiple bugs in efinet.c. I am working on a patch.

Best regards

Heinrich

