Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1F24-0000FR-JI
	for mharc-grub-devel@gnu.org; Thu, 30 Jul 2020 16:20:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:40028)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1k1F1x-0000Dh-Ix
 for grub-devel@gnu.org; Thu, 30 Jul 2020 16:19:58 -0400
Received: from mout.gmx.net ([212.227.15.19]:38059)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1k1F1u-0002hC-DT
 for grub-devel@gnu.org; Thu, 30 Jul 2020 16:19:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1596140370;
 bh=TRdfe3CeOQnVV7gExriVZV6EVWqfakBoBGNUA8m0bCs=;
 h=X-UI-Sender-Class:Date:In-Reply-To:References:Subject:To:CC:From;
 b=kf/pWTNPGpCTziBhOr8gw2gmuzVgQJHtJzNDrv78mLalpHP+OZJs07X7KyUYEfzcm
 IyXzhPhKy8QAMxSy9kGfLTRB0lZ7EOaFcwqxw7K7Zen/s75/Bwbod0SLh10eSp4uSb
 OUcIY5G+iPojsvbduF3/pjFZMip63c2AYfwerJ7w=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from android-b664705e52a26415.fritz.box ([178.202.41.107]) by
 mail.gmx.com (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MwfWa-1kyIgq2KAk-00y7aE; Thu, 30 Jul 2020 22:19:30 +0200
Date: Thu, 30 Jul 2020 22:19:27 +0200
User-Agent: K-9 Mail for Android
In-Reply-To: <2BABE4D2-D37E-497B-8EE1-618D260716BE@gmx.de>
References: <7f999242-4c12-620d-1198-20a197d4c801@gmx.de>
 <c83bf752-5cc4-81b2-5b4f-59fef4b86e54@gmail.com>
 <941aa434-47fe-0456-54d0-4a2d70c02d08@gmx.de>
 <CAOnJCUJFsfJ0cPpZ0FSsOSX8qBCgT=kBLRZU5AUw7_a1vktmig@mail.gmail.com>
 <2BABE4D2-D37E-497B-8EE1-618D260716BE@gmx.de>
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
Message-ID: <9939A597-4AB4-48E1-9F55-090FBB474FA5@gmx.de>
X-Provags-ID: V03:K1:CaxWKfsoRVkASebkWHVcDy3BqZXSGSEehd/lyu2y5vL/YJe0R0j
 G9XezatauwJZEASVfTw508K9Askcpn6L5QOIol26P7k/yyMXMThZ3J8WCUVwHVVMERBiI02
 vMIUSvcAZhPNGYgog47uOnY4I8a+dKZR8bocYbL7Y8p9FaZXwpcPRRyeou+Xf9VGhf+Ozb2
 4VvIoWqtcXHe4xJQqPBOg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:ThTEy4B41rM=:UEsD4I8WFZfoIe7pipCsud
 E75T4LJ+jpVhuaJ4TMmfCkYHTB28y/aQ10/JbK1RiSWe52jx7xIjj+wcV0I3iwPG086vIXs6c
 9a3v+aFCLJofnvZ+Iy94xR5nX+dkpyU8eyczcrzocMTb7cQ7mHihSacvDDpR2eIWMRz1AA+NU
 f3eDyVqxKgfhJpDZCq2+uhYybWlHADX0kuj8d2PQVrxLfbkfGbqRkPr0RbLLVQqIY5lr4Ar8b
 m96tC7UozWKm5Og7shk7vcHElPJcEYwBbf7IxtUKanX3OMNu3iwe6c98Zp0Nirai3mlH4i6vp
 pYFv0JaFvupJloHLfgEGDQFkONFTledrXBV8ioAoX531MzM7xXnXyJqLUZl1q1/+h8LU5TNBH
 W2xEn24tYBw7/JIoJyS6/OPN2kNguj6kE8ehm1iBsCrFzHK4V0onoalll1qT8DMLMTtEP0GK+
 gDghdZktWzMofl6cv/qDLqUuoubnAAgAd18xK1zAzLlF4rdEESIFBzaZgm4vvL5d+Z6ZW6GHW
 F6IAcI3a1IQ+wepCTZNlj6feP/nUGRpD6/1GNoLXibVeQ7gJoS9qr3SQuOTyWUxkrPy8DesTL
 MBlFGynvGkwtqKF7Qm3ZvSLLBC484JjNLByR3VrltszxFUPL0e4mkEPQESq/CfrAG393MeWTO
 UNYMYKbR5yCbxnl3+fQTDfOrBLlLWsSOOoBxIHgpniEtP+M9J24qvAagaM6HDGJH1FpdfZSuH
 NNgnXETPNQ68bw0dgaBrQhbJpdSyoqIgHh/KqSoaKx+OiRdnUPzvivMHshOCwzfXsDWgB6WwD
 Fm84iuq8eOT1sksIK7JQm3tuIARMfEFxprkMN8yVL9NHLCYfPgMS87A2Yu0yp082x2ZHn5ass
 9jxGBKd5MQ3DQpru5/0rt2HjgTWRCB6akIr6GP/jgpQd0OKZh5wurXxL90R1MUcyk8teFlrGR
 V/3iwCcXwm7yjQzP0XEE6QqGM1nOxsco6/ggn/H6YT4pspKPX4GLh2TCPC2IZOfuFrEBvAigj
 l6ETHIHIsOMtzRLCT+V0gmLKJWXABEw+LEg3BX+LULWrxRnQzpSWQJBvpouWR6ZVcBihl46fq
 ABVlVc5aBwnM1OAbBMDCEyziVSayrUZ/Pjs5tYkvvHvu8xzvRjrpLfYfR9jz0t+WcOpXC0VkI
 Q9RmnMWg3Xtb7e846I1jL09A+GkSrw438GGleLuBNtsh6oJkoRHNQcHzLNz/VEDWJyyODc23/
 rlsyBonap9VXiU0JjQKJkn22DqC45kvA5udnxTA==
Received-SPF: pass client-ip=212.227.15.19; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/07/30 16:19:52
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
X-List-Received-Date: Thu, 30 Jul 2020 20:19:58 -0000

Am 30=2E Juli 2020 22:11:39 MESZ schrieb Heinrich Schuchardt <xypron=2Eglpk=
@gmx=2Ede>:
>Am 30=2E Juli 2020 20:31:47 MESZ schrieb Atish Patra
><atishp@atishpatra=2Eorg>:
>>On Thu, Jul 30, 2020 at 4:04 AM Heinrich Schuchardt
>><xypron=2Eglpk@gmx=2Ede> wrote:
>>>
>>> On 30=2E07=2E20 12:16, Sean Anderson wrote:
>>> > On 7/30/20 6:03 AM, Heinrich Schuchardt wrote:
>>> >> Dear Sean,
>>> >>
>>> >> when trying to run grubriscv64=2Eefi from the
>>> >> trini/u-boot-gitlab-ci-runner:bionic-20200526-18Jun2020 Docker
>>image on
>>> >> a MAIXDUINO the relocations are not naturally aligned:
>>> >>
>>> >> lib/efi_loader/efi_image_loader=2Ec(133) efi_loader_relocate():
>>> >>
>>> >>     efi_reloc 000000008030a000, offset 0x101e, type 10
>>> >>
>>> >> Here we are trying to change an u64 at 0x8030B01E:
>>> >>
>>> >>     uint64_t *x64 =3D efi_reloc + offset;
>>> >>     *x64 +=3D (uint64_t)delta;
>>> >>
>>> >> This leads to an exception in function efi_loader_relocate():
>>> >>
>>> >>     Unhandled exception: Load address misaligned
>>> >>     EPC: 00000000805a95ac RA: 00000000805a953a TVAL:
>>000000008030b01e
>>> >>     EPC: 000000008001c5ac RA: 000000008001c53a reloc
>>> >>
>>> >> The GRUB image is available here:
>>> >>
>>> >>
>>https://gist=2Egithub=2Ecom/xypron/522a91962248e9c3888d8554cb61ad2c/raw/=
b959661626b38a738673a9efb2f398b2fabd5c77/grubriscv64=2Eefi
>>> >>
>>> >> On QEMU the GRUB image is executed without problems:
>>> >>
>>> >> https://gitlab=2Edenx=2Ede/u-boot/custodians/u-boot-efi/-/jobs/1329=
19
>>> >>
>>> >> The UEFI specification requires for the ARM platform that
>>unaligned
>>> >> support is enabled=2E This is why we have implemented function
>>> >> allow_unaligned()=2E
>>> >>
>>> >> On RISC-V we have not yet implemented allow_unaligned() yet=2E Is
>>there a
>>> >> way to switch RISCV64 CPUs especially the Kendryte K210 into a
>>mode
>>> >> supporting unaligned access?
>>> >
>>> > AFAIK RISC-V has no requirement that un-aligned loads/stores
>>complete=2E I
>>> > believe the recommended solution is to install a trap handler
>which
>>> > completes the un-aligned load through a series of aligned loads
>and
>>then
>>> > returns back to the application=2E For an example of such an
>>> > implementation, check out arch/riscv/kernel/traps_misaligned=2Ec in
>>Linux=2E
>>> > This may be too complex for U-Boot, so perhaps you can simply
>>disallow
>>> > unaligned accesses?
>>> >
>>> > --Sean
>>> >
>>>
>>> Working around the problem inside U-Boot is easy (just some memcpy()
>>> calls) but the GRUB image itself also makes unaligned accesses:
>>>
>>> Unhandled exception: Load address misaligned
>>> EPC: 000000008030b004 RA: 00000000805a4eca TVAL: 000000008030b02e
>>> EPC: 000000007fd7e004 RA: 0000000080017eca reloc
>>>
>>> UEFI image [0x000000008030a000:0x0000000080433fff] pc=3D0x1004
>>>
>>> This is what I found in "RISC-V Unprivileged ISA V20191213"
>>>
>>> "Loads  and  stores  where  the  effective  address  is  not=20
>>naturally
>>> aligned to the referenced datatype (i=2Ee=2E, on a four-byte boundary
>for
>>> 32-bit accesses, and a two-byte boundary for 16-bit accesses) have
>>> behavior dependent on the EEI=2E An EEI may guarantee that misaligned
>>> loads and stores are fully supported, and so the software running
>>inside
>>> the execution environment will never experience a contained or fatal
>>> address-misaligned trap=2E"
>>>
>>> @Leif
>>> Should GRUB be built with -mstrict-align for RISC-V?
>>>
>>
>>That shouldn't be necessary=2E Any real board with an MMU that can boot
>>Linux needs
>>a SBI provider such as OpenSBI=2E OpenSBI already implements a
>misaligned
>>handler=2E
>>
>>Are we planning to support EFI booting for NoMMU platforms ? As per my
>>understanding
>>runtime services need to be mapped through kernel page tables=2E
>>
>
>My interest is to have an affordable hardware platform where I can test
>U-Boot's UEFI sub-system on RISC-V=2E
>
>With 6 MiB usable RAM=2E (2 MiB reserved for AI) we probably won't get
>further than running GRUB=2E
>
>Can OpenSBI be built for the Kendryte K210 SoC? What is the size of
>OpenSBI?

Yes:=20
https://github=2Ecom/riscv/opensbi/tree/master/platform/kendryte/k210

So we should try if we can run U-Boot with OpenSBI on the platform=2E

>
>Best regards
>
>Heinrich
>
>>> @Ard
>>> How about the EFI part of the Linux kernel?
>>>
>>> Best regards
>>>
>>> Heinrich


