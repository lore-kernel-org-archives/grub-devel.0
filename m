Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1mcOvj-0004Kt-Ol
	for mharc-grub-devel@gnu.org; Mon, 18 Oct 2021 05:27:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:47480)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mcOvi-0004FN-81
 for grub-devel@gnu.org; Mon, 18 Oct 2021 05:27:38 -0400
Received: from mout.gmx.net ([212.227.15.18]:57977)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1mcOve-00051t-V9
 for grub-devel@gnu.org; Mon, 18 Oct 2021 05:27:37 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1634549240;
 bh=HqI63Fcyz6u9oMFKV5dhHiqO47RpN6OhoIDA4t9b7DY=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=XppANBZDbs2dge9nAabtWDNMhjASGrvxWvzhnsNhfQGkQxqRyp4im1CJfzrhP6AlM
 IQkOq+NVVzRGMnJ6uLEJo0ObQasrjduugtR4+75o2g6FZwtwwzO7q14x09Xr3QiinE
 7EPIFbreMZHsl/lkq4r9l2tMjVfZXWD2Gm4lZVIQ=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.55] ([88.152.144.157]) by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MRCOE-1mO9IC1nRE-00N9ca; Mon, 18
 Oct 2021 11:27:20 +0200
Message-ID: <8d263d14-861f-9c46-fffe-db602f336ba8@gmx.de>
Date: Mon, 18 Oct 2021 11:27:15 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.1.2
Subject: Re: [PATCH v2 0/7] Add LoadFile2 and riscv Linux loader
Content-Language: en-US
To: Nikita Ermakov <arei@altlinux.org>, Daniel Kiper <daniel.kiper@oracle.com>
Cc: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>,
 Ard Biesheuvel <ard.biesheuvel@arm.com>, Atish Patra <Atish.Patra@wdc.com>,
 Leif Lindholm <leif.lindholm@linaro.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Andreas Schwab <schwab@linux-m68k.org>
References: <20210602211235.377366-1-arei@altlinux.org>
 <5805a009-4476-a76c-6a52-d3367c879ac4@canonical.com>
 <20211014184956.ng2ciztwh3mkexn2@tomti.i.net-space.pl>
 <CANA1cB+SSUybYaECcDoAcLUBy4671nRwRf_2ZgwoxoVATUr+Fg@mail.gmail.com>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
In-Reply-To: <CANA1cB+SSUybYaECcDoAcLUBy4671nRwRf_2ZgwoxoVATUr+Fg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:E2zc6voVZxW0f1rMnEwlty0cVOF0fYMBYMlurnKhRdzCLTHE/65
 IWKCCTJNeZAP7cyUfS74xZLoTnOu24Cv3JXcbIXI7pKEYzziZ/7vUpHR1DDYqKjP8PqZbHQ
 JcbSZZwEt9FfpB4aMkFpsvDukhZDHbvzYyypXqMKWYH3/Qzd4PT4AmfKJ/VKbESVAD2Nscv
 quzxsC4bdOIbc5YatsH3g==
X-UI-Out-Filterresults: notjunk:1;V03:K0:9QtGKzDQLT8=:4wKEekVJu8JH4fA+fser59
 E5xFN/4yeDHtJUnsgpjTx9r6Khn8+IBT6BjGx8L0GJBibA66oKgf/R8osb5r2hLHiLGFRCMzw
 vxK1KehTVLpKr1zC7MHRVSOD5xbUYHRWiQlzzVla2dGj/ZF8/zKAWGhu8rhSm4hnGMxaPDlSb
 +QWTp5AH3nOLGetPNNocegGe7/yO6S7ptsgrF1fuG7iK2luHTMuz5PSogbNlOOVEfM74qllMO
 RLu6kqZy7UAAx0jMI3aKpcLxRRICWZ/dK7GBIhmruFoybMITD0HABeGhhlsK+feD7WHuIcH+J
 /KCl0x2ej1FLdF6LazwlECyr0/Gn+C+YMFiFejIFLQAz0W8SqjothX/hfQOx7vk7g9bqbMn5n
 emwRoHCXnqMqXFzFcdx1H+Q4PqQoTq8hyvLq27rZYNonAn4Z3aqi2ZZlMg5nT6Or4I7Omg3H4
 p9iebt1akftXSdD3tEA4kNSWBAA5txfq99D+r0xNM7dGbXwSm4xpYBMJvaubFJBFCq7QeK/2s
 MYi4sl1I3Dm+jRb6tc+2KOTSU17HQqJhOwVdQ3+iAd9jKSlou22dBW9h3LCfL+zsJnLM1Cri9
 8kzaUw6735bVDjq026faoPZskjIG6O1Yw19tn8MxFhliaa+Ycx/Q9U0TJPH4ZWL0KJ/r/ICJ1
 SCbtL5DSvCfA0ZiNTla1c+uzqZesmBwa8YV91ONr2SCBx/YTaiWkY78ZcQ+YvvqIo3fW9ecTW
 za5tIjwf2nOAfUt6XzOKfk4UsMJ411peJflgOxCfaO2lcem9Cq8yyRax5aPePaHYAMwkokhWE
 B+Tzgyah1JUYrxtOR3qku74N8xuZpvhUXfFrwnraoNIu1OFFAAiXj9GMYNgakfXqMgMbpqcUa
 EwjHVmcVH9k+M/gu8TKkPL2W0WAH2rntdn8nfF2sNPwCTfjig6ANR4CR2arAnNFZLXzequv1d
 irrNKtuMC7nEoMy8C7mcEx/cGsaQb8QSaAf/n8F0K+2eun8XthL2gBiT/+88w5FGJMgN18f4I
 I0X/tgMSlMSDLmKDGxKbUPFllmImAjD0tHf+wLdihxYkqPuG4692PUIRdb5BpncwskkwPUAgd
 5es1xDppJ5yO9Q=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-Spam_score_int: -25
X-Spam_score: -2.6
X-Spam_bar: --
X-Spam_report: (-2.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Mon, 18 Oct 2021 09:27:38 -0000



On 10/16/21 15:39, Nikita Ermakov wrote:
>
> Hi Daniel, all,
>
>
> On Thu, 14 Oct 2021, 21:50 Daniel Kiper, <daniel.kiper@oracle.com
> <mailto:daniel.kiper@oracle.com>> wrote:
>
>     On Fri, Oct 08, 2021 at 07:46:17PM +0200, Heinrich Schuchardt wrote:
>      > On 6/2/21 23:12, Nikita Ermakov wrote:
>      > > Hello,
>      > >
>      > > This is the second version of the patch series. The patch
>     series is almost the
>      > > same as the previous one except that the Heinrich's suggestions
>     were
>      > > implemented.
>      > >
>      > > This series contains patches to add support for LoadFile2
>     protocol to load
>      > > initrd on EFI systems. Also it contains patches to load Linux
>     kernel with EFI
>      > > stub on riscv platforms and unites arm and riscv codes together
>     into common
>      > > loader code for EFI systems.
>      >
>      > Dear Daniel,
>      >
>      > as all open questions regarding this series have been resolved,
>     please,
>      > consider the series for inclusion into GRUB.
>      >
>      > The RISC-V platform specification requires support for booting
>     via UEFI.
>      > Redhat/Fedora, SUSE, Debian, Ubuntu are all working on RISC-V and=
 are
>      > therefore in need of this change.
>
>     Nikita, may I ask you to rebase this patch series on latest master?
>
> Sure, I'll do it in a couple of days.
> I'm sorry, currently I'm a bit busy, I started to work on the Heinrich's
> suggestion to use EFI to update devicetree but didn't finish it yet.
> Probably we can add this part later in the other patch(set). What do you
> think?

Enabling support for the the EFI Device Tree Fixup Protocol is
independent of RISC-V support. For me RISC-V would have priority.

Best regards

Heinrich

>
>     When it is
>
>     ready I will take a look at it in a week or two. Sorry,
>     I should do this earlier but I am plowing through backlog and trying=
 to
>     not get more stalled patches.
>
>     Daniel
>
>
> --
> Thanks,
> Nikita
> B8 4C 00 CD 21
>

