Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1EuQ-0006VQ-CF
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2020 16:12:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:38294)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1k1EuP-0006VF-HW
 for grub-devel@gnu.org; Thu, 30 Jul 2020 16:12:09 -0400
Received: from mout.gmx.net ([212.227.15.18]:37725)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1k1EuM-00021R-KW
 for grub-devel@gnu.org; Thu, 30 Jul 2020 16:12:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1596139903;
 bh=tEtWEGdDvS4mC6yOj6QKvMpTC+QO+45kvnhQZ8a01Ok=;
 h=X-UI-Sender-Class:Date:In-Reply-To:References:Subject:To:CC:From;
 b=fPVeKTXmXbTfbzMkREqQssUwuJRtnja1hhxmRl98ZIntGT+ZpwBZtIka2+LcMms85
 Mk/JW7mU+v2eSY+f5ukCXErXd3myExgoF9LCZws9q2QiLietIOU3p9rCTv9OqZikzA
 Brf4QhVXN1bcz9ghGdNHmaR5rI7HSFszb+iABNPk=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from android-b664705e52a26415.fritz.box ([178.202.41.107]) by
 mail.gmx.com (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1N2E1M-1km9k83Qly-013h8Y; Thu, 30 Jul 2020 22:11:42 +0200
Date: Thu, 30 Jul 2020 22:11:39 +0200
User-Agent: K-9 Mail for Android
In-Reply-To: <CAOnJCUJFsfJ0cPpZ0FSsOSX8qBCgT=kBLRZU5AUw7_a1vktmig@mail.gmail.com>
References: <7f999242-4c12-620d-1198-20a197d4c801@gmx.de>
 <c83bf752-5cc4-81b2-5b4f-59fef4b86e54@gmail.com>
 <941aa434-47fe-0456-54d0-4a2d70c02d08@gmx.de>
 <CAOnJCUJFsfJ0cPpZ0FSsOSX8qBCgT=kBLRZU5AUw7_a1vktmig@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: efi_loader/RISC-V: misaligned load when running grubriscv64.efi
To: Atish Patra <atishp@atishpatra.org>
CC: Sean Anderson <seanga2@gmail.com>, Leif Lindholm <leif@nuviainc.com>,
 Alexander Graf <agraf@csgraf.de>, U-Boot Mailing List <u-boot@lists.denx.de>,
 Rick Chen <rick@andestech.com>, Daniel Kiper <daniel.kiper@oracle.com>,
 GRUB mailing list <grub-devel@gnu.org>,
 Ard Biesheuvel <ard.biesheuvel@linaro.org>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <2BABE4D2-D37E-497B-8EE1-618D260716BE@gmx.de>
X-Provags-ID: V03:K1:D5r1mQnF0OGglTwH+2Zv7Jd7IuQTUaBqdF3yzUgMzf+1DR/MUJH
 /g9+p4QNtmExN1/BiCWvzGGrAKLpCrB/4lvMWa3Ucogf4BWwGu4g6XVSgy4bSTTYAdjlNrr
 TLURGk2sUJk9bA5Atzy4bQVs+gUz8CtfPR6OnAcoaN0IquhiBGUg+7Us7PKr2YZX8Y5GthL
 iDjbnwG8aAHTSTJgN0q8g==
X-UI-Out-Filterresults: notjunk:1;V03:K0:fI/JwYq0tH4=:D3NIq39jW7kJWcosSgQGuG
 ZORxWWJE/IA2NTbMgAPa/hfaxr/UwLNEvZPotfVw9mhyjqqWm2gJzmcE2fzvW8kyn/gBHInZR
 8QYDg79254501EPNuMYLbWUroGg8CQnB9V4SFd8iIp46ukN8KIS0wgWKHwYRqVtwqas7ZutR+
 LloYr1Kks9B/n7diCKECc0Wtl0jeVFr7j/mIzpS87DWZD0PvwUoJu/Wux6A73M+pPxLeIgh9U
 gC15WmgbJhlzsiZouIaF8AhtPiNVD2esB9flWvIcgPVt4mAAZ9NrOiATqejCH+1aunLo0OlAA
 CVC9DuLMcGWw873wkGudq0EorfHaTzuGRcFbrOiki5NCmTcoRrA31P7naMwnhzOSfnmafOs+B
 btyqe3TQfEb7UGIN3Yzaad81Wh8U4C36sy2VAeq+zqFhvzUMecL2Tk919M7nVhMuwYVE9RiPY
 /5GLWaciJk4erhKWbxE/nDRKaBTydb9d4nPZUumuwwTdbyxSzoS6wh7cJ3cwxOWOvgky7gq4m
 1uY0OBQRS9wE6r7HcLjk9rTsJK2eGIe8hKwUOf75VGVnkWuo4Mgq/EYWkvKT/A+jnyL70EuM0
 OlagJzhukmSM8ghsYCnOL3WR8G2/zUPKc5FYnSxe14nKLCkPmk+6qKlrSbOeH7P/iTZj3E5Si
 1yyMPTUW3zC3Gppaw5MdruUDP1aAiLP1yk38NW0LfTkL9hbeZfC00ltatWB5do8G13z0DD9ph
 7yc/uAYsYvJJ+ohyUPrhMYx1UryrIRgkd0qR1dUml6UsOc1NU+IBg5p4r/pJxD+k8dBFWwH55
 a9BKd6CWPYy/wZXeUs/SYVIsOnINnI2RPEtagYjD5vznhwJg7WS2URSimtA2ksZk1qfcLGQk5
 X6n5f7atLD91+Tr3M9OdhSc4ViqF1yVhbz9NkecB6H/iw/lsTS42R9kA9ZiqV556DKofZoi/Y
 xi2nHdoqRAu8LXvsqz9C3JArpm6U+AxjzRgXu6m3WtGrEEzeQJ3iFsMeQdlh7MLrYkcehubsY
 awQk0b1WBWHPJbCccuErt2PrVEpfxdRqGoGs1+LZrs8JG8Jut3ejkmm9AkTWw2+qqf1d4ALtI
 OiBvEkvH0BIggLKx/OmwUUH+aKKEKg0VjsdRpzOAhQCYqak5GFGr4fu+CZiC1LOS01GzsPOOl
 OWuK7wI2BTrzedrt3g7SF/0TzBHr6YLFGO9l+d/5ePbUk9yKkgCb0H5r4TwkFQn0o0iNYmaVd
 0fC7KhZbPfWk7F9bfJL07tb6ESdLltTDa/xzX+Q==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/30 16:12:05
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, FREEMAIL_FROM=0.001, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H2=-1, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 30 Jul 2020 20:12:09 -0000

Am 30=2E Juli 2020 20:31:47 MESZ schrieb Atish Patra <atishp@atishpatra=2Eo=
rg>:
>On Thu, Jul 30, 2020 at 4:04 AM Heinrich Schuchardt
><xypron=2Eglpk@gmx=2Ede> wrote:
>>
>> On 30=2E07=2E20 12:16, Sean Anderson wrote:
>> > On 7/30/20 6:03 AM, Heinrich Schuchardt wrote:
>> >> Dear Sean,
>> >>
>> >> when trying to run grubriscv64=2Eefi from the
>> >> trini/u-boot-gitlab-ci-runner:bionic-20200526-18Jun2020 Docker
>image on
>> >> a MAIXDUINO the relocations are not naturally aligned:
>> >>
>> >> lib/efi_loader/efi_image_loader=2Ec(133) efi_loader_relocate():
>> >>
>> >>     efi_reloc 000000008030a000, offset 0x101e, type 10
>> >>
>> >> Here we are trying to change an u64 at 0x8030B01E:
>> >>
>> >>     uint64_t *x64 =3D efi_reloc + offset;
>> >>     *x64 +=3D (uint64_t)delta;
>> >>
>> >> This leads to an exception in function efi_loader_relocate():
>> >>
>> >>     Unhandled exception: Load address misaligned
>> >>     EPC: 00000000805a95ac RA: 00000000805a953a TVAL:
>000000008030b01e
>> >>     EPC: 000000008001c5ac RA: 000000008001c53a reloc
>> >>
>> >> The GRUB image is available here:
>> >>
>> >>
>https://gist=2Egithub=2Ecom/xypron/522a91962248e9c3888d8554cb61ad2c/raw/b=
959661626b38a738673a9efb2f398b2fabd5c77/grubriscv64=2Eefi
>> >>
>> >> On QEMU the GRUB image is executed without problems:
>> >>
>> >> https://gitlab=2Edenx=2Ede/u-boot/custodians/u-boot-efi/-/jobs/13291=
9
>> >>
>> >> The UEFI specification requires for the ARM platform that
>unaligned
>> >> support is enabled=2E This is why we have implemented function
>> >> allow_unaligned()=2E
>> >>
>> >> On RISC-V we have not yet implemented allow_unaligned() yet=2E Is
>there a
>> >> way to switch RISCV64 CPUs especially the Kendryte K210 into a
>mode
>> >> supporting unaligned access?
>> >
>> > AFAIK RISC-V has no requirement that un-aligned loads/stores
>complete=2E I
>> > believe the recommended solution is to install a trap handler which
>> > completes the un-aligned load through a series of aligned loads and
>then
>> > returns back to the application=2E For an example of such an
>> > implementation, check out arch/riscv/kernel/traps_misaligned=2Ec in
>Linux=2E
>> > This may be too complex for U-Boot, so perhaps you can simply
>disallow
>> > unaligned accesses?
>> >
>> > --Sean
>> >
>>
>> Working around the problem inside U-Boot is easy (just some memcpy()
>> calls) but the GRUB image itself also makes unaligned accesses:
>>
>> Unhandled exception: Load address misaligned
>> EPC: 000000008030b004 RA: 00000000805a4eca TVAL: 000000008030b02e
>> EPC: 000000007fd7e004 RA: 0000000080017eca reloc
>>
>> UEFI image [0x000000008030a000:0x0000000080433fff] pc=3D0x1004
>>
>> This is what I found in "RISC-V Unprivileged ISA V20191213"
>>
>> "Loads  and  stores  where  the  effective  address  is  not=20
>naturally
>> aligned to the referenced datatype (i=2Ee=2E, on a four-byte boundary f=
or
>> 32-bit accesses, and a two-byte boundary for 16-bit accesses) have
>> behavior dependent on the EEI=2E An EEI may guarantee that misaligned
>> loads and stores are fully supported, and so the software running
>inside
>> the execution environment will never experience a contained or fatal
>> address-misaligned trap=2E"
>>
>> @Leif
>> Should GRUB be built with -mstrict-align for RISC-V?
>>
>
>That shouldn't be necessary=2E Any real board with an MMU that can boot
>Linux needs
>a SBI provider such as OpenSBI=2E OpenSBI already implements a misaligned
>handler=2E
>
>Are we planning to support EFI booting for NoMMU platforms ? As per my
>understanding
>runtime services need to be mapped through kernel page tables=2E
>

My interest is to have an affordable hardware platform where I can test U-=
Boot's UEFI sub-system on RISC-V=2E

With 6 MiB usable RAM=2E (2 MiB reserved for AI) we probably won't get fur=
ther than running GRUB=2E

Can OpenSBI be built for the Kendryte K210 SoC? What is the size of OpenSB=
I?

Best regards

Heinrich

>> @Ard
>> How about the EFI part of the Linux kernel?
>>
>> Best regards
>>
>> Heinrich


