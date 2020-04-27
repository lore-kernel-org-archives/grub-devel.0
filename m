Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jTAf3-000130-CW
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 16:47:29 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53282)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jTAf0-00011D-SM
 for grub-devel@gnu.org; Mon, 27 Apr 2020 16:47:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jTAeu-0001Kp-Oc
 for grub-devel@gnu.org; Mon, 27 Apr 2020 16:47:26 -0400
Received: from mout.gmx.net ([212.227.15.18]:49009)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1jTAeu-0001KO-4z
 for grub-devel@gnu.org; Mon, 27 Apr 2020 16:47:20 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1588020427;
 bh=Fbg4ojkHGIEj/U7h6XkxAIr1f/iZwZQoIzHT2F6dmQE=;
 h=X-UI-Sender-Class:Date:In-Reply-To:References:Subject:To:CC:From;
 b=BUoCpMQk588MLw8VEhf2qtB4nhAsiJffZ+ITXqEVo/BAM2JnG2flWG/7NS7uUBFvU
 7m/k/fb5mbzARCr0q7rBD2Eb4maWoJk+0PaZ9rihPDtOlmnBLug3+1yU1jVCLDSBgQ
 41zRQIqyndQ5KjlsabsaDmFesG2U7ArEhz7GjSyM=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost ([84.119.33.226]) by mail.gmx.com (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MVNAr-1ja0fk0Szn-00SQdg; Mon, 27
 Apr 2020 22:47:07 +0200
Date: Mon, 27 Apr 2020 20:47:03 +0000
In-Reply-To: <CAMj1kXE7wyMb4nENAKxCqx+J7rZ9QdtB-Kv1qsvmayLn7z6B+g@mail.gmail.com>
References: <20200426194007.382925-1-atish.patra@wdc.com>
 <CAMj1kXHbK0FDgGM_krd9evY8AgyuOTuToyiiSj_EfrP3t4Nqtg@mail.gmail.com>
 <20200427110106.r2jqkaeheiw3lunl@tomti.i.net-space.pl>
 <68c6f6a8-6c13-f2f4-f2ca-287c3f5330f4@gmx.de>
 <CAMj1kXE7wyMb4nENAKxCqx+J7rZ9QdtB-Kv1qsvmayLn7z6B+g@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
To: Ard Biesheuvel <ardb@kernel.org>
CC: Daniel Kiper <dkiper@net-space.pl>, Atish Patra <atish.patra@wdc.com>,
 grub-devel@gnu.org, David Abdurachmanov <david.abdurachmanov@sifive.com>,
 Leif Lindholm <leif@nuviainc.com>, Alexander Graf <agraf@csgraf.de>,
 Chester Lin <clin@suse.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Message-ID: <0C4E5FD2-6DE1-4A42-84E1-2202F62E04A5@gmx.de>
X-Provags-ID: V03:K1:KgtWprMKXZsB9T7rlK5TCbt8eSMLQz4N3GyXp7j9IyDdwILHugK
 ETzkzqSo0pVWIe3cbLWYwjw0XoMkqZWeI/5BLmgbg6ciTFKp56o2bzL9gXvrKj1ieY9fOXC
 22sfzuHkt2VyL6MJvT+HMVUo6tnJ+hch0tHz+ie52NDhZKYE+d9JPdWFOzMkurgJf9F8Hci
 gz0g9e7+nxLKad4g8Y3cA==
X-UI-Out-Filterresults: notjunk:1;V03:K0:fVj+3VT42rI=:Ai4C+aCVnqQxWJuMnv+PeX
 UUmpkIPZPqhXjBWk0P9uZI+q9uhhdHvwNN9+dwjfjkUCjx6ovarRu+zNR6GmdwIbHFcZ2LyRh
 bThk2wDdC/BLJXcHUSqh33P8Tm2wW2K23hFFfcNXBqldc0s5RaiZTquJzQnsZGZVkJxwgEgaJ
 7GSbcHsaGjnR0RvWPzCRolsDI1Ja7KdUs4wiVbHE04fIHsJvAY/7dNz+m2rpgM7RqpDQurOsY
 swWVGxmuKqKwRA+wOciEx7Vad+DANP1MVjEgF9noIWk7H+EcScOr9BUnX4gWpK5jCmytYntjz
 4c9Edwhmh9nsFqM7gw8rUUThgJAsD0AdlxkN+g0tFmUXtKy59HzNE41swHN0EXNYtwGfyjtDD
 LU6yMp2dPNEcqLbqg1on+08cXs+kBqHonhIlLxfEXuIXHfQxJe/IRnDcL45zYbC3xDL7NZEMX
 IjOl+dIbHRjx+I/qWhUAZg18dg1v97O9KxHlmfbXnIpfEZFW0VuUuXCasxn3JymDFGeO3vPLz
 tpfJrDNT0aKOtQIy911aI32vdq3JS49YGM1+BmxaMjjL53kAf2kbu54Opm4KUIuvVzObVR/9x
 ce7goPlxgLOcKtYuEaZvDLBc4MqIX/WigkIIRia4GHXK4KaqjQR5XBDhkqJotXzyodnz6lrTu
 22f/ObWf9JoccaGGWw1SnK1vPmplXTUpKyDKxo/ZavykHfwVLx+DKOgVg9H3ou8Ul5ho6lFVx
 cYYv4NYtW3sCmNC/I9Lc8SHKlYpoyJthg1Q0n+0Rypkes1UyoK9mFF8ngRlfJ/FIvC+XOcVf4
 zHtLAYHMcUbIkQrOLKlYWgc/Okq5vK2lPZZe+BGWXXmf2q+fdp+UtkAqbdgEAZ18FQJ4wbhlM
 Eeyw04EA/A2rmOPZNZzdeiXgN6V2IqJcHA17jUJzVg9up+l6hiJ4MNAG5IcQ/BwntDMqRxI2G
 LAsLL0yuDVUnuvAD9e2Y7ktuCaS75kJw9NXOnMfyZkHGsndybgwFgmj/gpRXXmIkxT175o5IV
 miQ3/tfDWy4CcYLtMJOecs87sUHcsQ/SzZVp4whmMzdHduNtgAuwHSnMT1nIlUUDBLrerlg6T
 Zs2DO30t0JDpkRquM8M0KBtZAtiIfoM4Teb0ndEY46sGpL4QbDWoK5r+lYQFhJqaXAOlUZg5b
 gI1oriL+YB3zY1d9V/GPaBdkKfRv/RAqMKym1uyFL+xH7ehwPGIbfU4Qe5A2o3FjN37P3yewp
 nTPrCuvFaFSG2tD/P
Received-SPF: pass client-ip=212.227.15.18; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/27 16:47:18
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.15.18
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
X-List-Received-Date: Mon, 27 Apr 2020 20:47:27 -0000

Am April 27, 2020 7:39:38 PM UTC schrieb Ard Biesheuvel <ardb@kernel=2Eorg>=
:
>On Mon, 27 Apr 2020 at 21:36, Heinrich Schuchardt <xypron=2Eglpk@gmx=2Ede=
>
>wrote:
>>
>> On 4/27/20 1:01 PM, Daniel Kiper wrote:
>> > On Mon, Apr 27, 2020 at 08:15:41AM +0200, Ard Biesheuvel wrote:
>> >> On Sun, 26 Apr 2020 at 21:40, Atish Patra <atish=2Epatra@wdc=2Ecom>
>wrote:
>> >>>
>> >>> This series adds grub loader support for RISC-V Linux=2E Thanks to
>the awesome
>> >>> initial RISC-V support added by Alex, we just needed a loader for
>RISC-V to
>> >>> load and execute Linux using UEFI protocol=2E
>> >>>
>> >>> Fortunately, ARM64 Linux loader is written in an architecture
>agnostic manner
>> >>> so thatgeneric RISC-V can easily reuse the loader code=2E Thus, the
>first patch
>> >>> just moves the ARM64 code to common code=2E I have compile tested
>for
>> >>> ARM64/ARM32=2E Even though it doesn't introduce any functional
>change
>> >>> for ARM/ARM64, any real testing will be helpful=2E
>> >>
>> >> May I suggest that we not blindly adopt the ARM code here, but
>> >> instead, use the new initrd loading protocol that removes the need
>for
>> >> GRUB to modify or even know about the device tree at all?
>>
>> Does this protocol exist in EDK2 by now?
>>
>
>Yes=2E It exists as a shell command, and as a load option for OVMF=2E
>
>> In U-Boot there is a basic implementation which can provide a single
>> initrd image with a hardcoded file name=2E The file_path argument
>passed
>> to U-Boot is ignored due to Ilias' security concerns when he wrote
>the
>> patch=2E
>>
>> GRUB is only needed if we have multiple kernels to choose from with
>> distinct initial ramdisks=2E
>>
>> Please, describe what you expect the initrd loading protocol to do
>when
>> called from GRUB=2E How will the ramdisk fitting the kernel chosen in
>GRUB
>> be identified?
>>
>
>The same what GRUB's 'initrd' command does=2E Whichever initrd you
>select with it is the one that gets returned by the protocol=2E

Will GRUB provide the absolute device path in parameter file_path?

>
>> How do you deal with Ilias' security concerns expressed as follows in
>> U-boot commit ec80b4735a59 ("efi_loader: Implement FileLoad2 for
>> initramfs loading"):
>>
>> "The file location is intentionally only supported as a config option
>>  argument(CONFIG_EFI_INITRD_FILESPEC), in an effort to enhance
>security=2E
>> Although U-boot is not responsible for verifying the integrity of the
>> initramfs, we can enhance the offered security by only accepting a
>> built-in option, which will be naturally verified by UEFI Secure
>Boot=2E"
>>
>
>That is an implementation detail of u-boot=2E This is one way to address
>security concerns=2E Another way might be for U-Boot to check a
>signature before it allows a file to be selected as the one to be
>returned by the LoadFile2 protocol=2E


