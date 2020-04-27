Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jT9YE-0008H3-6x
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 15:36:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45506)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jT9YA-0008Gk-6D
 for grub-devel@gnu.org; Mon, 27 Apr 2020 15:36:19 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jT9Y4-0004mp-Bo
 for grub-devel@gnu.org; Mon, 27 Apr 2020 15:36:17 -0400
Received: from mout.gmx.net ([212.227.17.22]:55821)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1jT9Y3-0004mZ-MK
 for grub-devel@gnu.org; Mon, 27 Apr 2020 15:36:12 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1588016160;
 bh=JW9/i6hQdlle4JYBBuzWRjhkD0UtgI7gIwdfY3z4tUU=;
 h=X-UI-Sender-Class:Subject:To:Cc:References:From:Date:In-Reply-To;
 b=gmWTxiq5fyj18zrZqUOe/I2YNMa0r8aPwruop+D7auIJFDO/I4wsYfZjrzRFXSiRK
 4PDVe9Vic33wfNXbWWaoS1YMriXmi+Z0oT0jf2E67HiIWxthDzyyXnX3xn0M+e/Sbn
 TBx6UYeihZoVB7k6UMiyrTolMe8euLI6iLWlxa8g=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from [192.168.123.51] ([84.119.33.226]) by mail.gmx.com (mrgmx104
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MV63q-1jaKpC20d4-00S429; Mon, 27
 Apr 2020 21:36:00 +0200
Subject: Re: [PATCH RFC/RFT 0/3] Add grub loader support for RISC-V Linux
To: Daniel Kiper <dkiper@net-space.pl>, Ard Biesheuvel <ardb@kernel.org>
Cc: Atish Patra <atish.patra@wdc.com>, grub-devel@gnu.org,
 David Abdurachmanov <david.abdurachmanov@sifive.com>,
 Leif Lindholm <leif@nuviainc.com>, Alexander Graf <agraf@csgraf.de>,
 Chester Lin <clin@suse.com>, Ilias Apalodimas <ilias.apalodimas@linaro.org>
References: <20200426194007.382925-1-atish.patra@wdc.com>
 <CAMj1kXHbK0FDgGM_krd9evY8AgyuOTuToyiiSj_EfrP3t4Nqtg@mail.gmail.com>
 <20200427110106.r2jqkaeheiw3lunl@tomti.i.net-space.pl>
From: Heinrich Schuchardt <xypron.glpk@gmx.de>
Autocrypt: addr=xypron.glpk@gmx.de; prefer-encrypt=mutual; keydata=
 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 Eg==
Message-ID: <68c6f6a8-6c13-f2f4-f2ca-287c3f5330f4@gmx.de>
Date: Mon, 27 Apr 2020 21:35:55 +0200
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:68.0) Gecko/20100101
 Thunderbird/68.7.0
MIME-Version: 1.0
In-Reply-To: <20200427110106.r2jqkaeheiw3lunl@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9CRCkN4eKsXLL3PcqhvTtGCdr7bGHA22QUmUg9D6VL64FVPoZd1
 SQmsc/28odifGBwnbEw6eLEpvheno9EP3Bjo+tQLhp0I6AklX6iX363a6pnbKjmfget1cD7
 Zw+Vrnmop96PahZbHb3cJYHQ7vMrCPkrSuVeyS8mbpgz6gu9KYGlJcXNYg7StEdHjcxZ3Na
 9w05TWoAxIsxYMyvLMcCg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:iwrzN25aJ6w=:F1XCbEdJvqydm+EBuzh6D/
 u1pnqOwV1m28z9YNVpT8mDCDKjtKNTJg8JYIPrfWrGTjKYqw/iEeDrhBpbz60BKcBRadAs8a1
 2Ed6Mgl9dpdrlwN9c05+PlzQOH4Ikee6MNpu4zFlx+u2sME0P1hyZmEbi79qCr31T78iGLxAA
 yDZb91dh/MbQCtd1PY0F2aNmWMPAKicDPctXbZmeMD92D8zLEmCcWi2f+ziABAaRnH2MGRdd3
 WtIObIyCYcy/LVloPLxNVyQ1dp5jNgNCRL0E+HwOKIAO5v0PHNkdfzbaErolm1PgPeQ4SS493
 fH7ET5jGdaUmuYC6XRzHeCZx7l6L/ZvrxGJk0ois6HsMuK5psh/jbNxS4V4oqT7/+sK2NTqKh
 2YShLBVKSKruwk4B4NBtjNplOYb/SpbsQ7+mOGr20ZccaoLEkrHq8Oy7mTox8CgzFxM/Oksiu
 YG8M/FxCZ3EO0RqDqflL0YFwIcgvQWBXNm/840lyxtzvxK5oJcjjLNoXZ4jwR3qlf9MOo00KW
 rhFhs60mIINda9/K6rEcDT8QfL0xG9S5XCgnpKmfwMEsyQlmpnd2e5qgdUTAnCnFLQ8ldMaFA
 pRcTI2k0TsjlH0DrcnXFtdS5qTpAG62bsGVk2tu7I78HXZHvYlFNdaptXiznKde4a5iG40Psp
 wfvzzTcxTwWZOLgxw2nWn727Sech7gpNDV1A8Gq/a5BmOozn9EM554X9+abZ0aOU0so91p9E5
 Ap/PPsCwCkWW/nu1iaZh36zbkJ2AasGjpZIBNF5i7kjSmBppZmJGYGPZerQGsbcSLySnEqeMQ
 FNScJBxrfvoRMaq2oA1iQ5pFbEom4EGDu5jfS0fDnbADwgOCI38pLfM0f4Pjs6ZEKgmMLX901
 NwPSWHRbDdZ9miANpfBH2kqs40fz+j2hlS10TbEZkHma0kXkfH9CyKdMIafks+Ddp8rjR1s0s
 A8JbjpRHyv9mtvHiFJgnv2JbsL9oNj59/ppFkkE4LmNWFQ4NI0iYEflRdS27VfyFMSlOTvwao
 NMCBSBbfJHFCIDPxhu6YwhB5Oy5pZrl8v3HqEb+gSn/CUHCP+NTGFAD2NsCFUHw4kpIA53IFe
 Ux0oIcxJnXPeuLDLVWnsLABJ5NybaT4LX6UUrv5sSqYjGuGUdKvwWKWlJKQzSp7hdqGS47b/n
 mdgdoF3PQKrIAclppGuRXwKyyr5wYrNdXXMyqfWbmigJLJ2PvdPXrA3xh1xQQjuASqzLvG0iU
 17Kdguhyez0s+Stf8
Received-SPF: pass client-ip=212.227.17.22; envelope-from=xypron.glpk@gmx.de;
 helo=mout.gmx.net
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/04/27 15:36:09
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic]
X-Received-From: 212.227.17.22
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
X-List-Received-Date: Mon, 27 Apr 2020 19:36:20 -0000

On 4/27/20 1:01 PM, Daniel Kiper wrote:
> On Mon, Apr 27, 2020 at 08:15:41AM +0200, Ard Biesheuvel wrote:
>> On Sun, 26 Apr 2020 at 21:40, Atish Patra <atish.patra@wdc.com> wrote:
>>>
>>> This series adds grub loader support for RISC-V Linux. Thanks to the a=
wesome
>>> initial RISC-V support added by Alex, we just needed a loader for RISC=
-V to
>>> load and execute Linux using UEFI protocol.
>>>
>>> Fortunately, ARM64 Linux loader is written in an architecture agnostic=
 manner
>>> so thatgeneric RISC-V can easily reuse the loader code. Thus, the firs=
t patch
>>> just moves the ARM64 code to common code. I have compile tested for
>>> ARM64/ARM32. Even though it doesn't introduce any functional change
>>> for ARM/ARM64, any real testing will be helpful.
>>
>> May I suggest that we not blindly adopt the ARM code here, but
>> instead, use the new initrd loading protocol that removes the need for
>> GRUB to modify or even know about the device tree at all?

Does this protocol exist in EDK2 by now?

In U-Boot there is a basic implementation which can provide a single
initrd image with a hardcoded file name. The file_path argument passed
to U-Boot is ignored due to Ilias' security concerns when he wrote the
patch.

GRUB is only needed if we have multiple kernels to choose from with
distinct initial ramdisks.

Please, describe what you expect the initrd loading protocol to do when
called from GRUB. How will the ramdisk fitting the kernel chosen in GRUB
be identified?

How do you deal with Ilias' security concerns expressed as follows in
U-boot commit ec80b4735a59 ("efi_loader: Implement FileLoad2 for
initramfs loading"):

"The file location is intentionally only supported as a config option
 argument(CONFIG_EFI_INITRD_FILESPEC), in an effort to enhance security.
Although U-boot is not responsible for verifying the integrity of the
initramfs, we can enhance the offered security by only accepting a
built-in option, which will be naturally verified by UEFI Secure Boot."

Best regards

Heinrich

>>
>> The resulting code could serve as a legacy-free 'generic' EFI target,
>> that could work on all architectures, including x86, provided that the
>> kernel you are booting is recent enough (and that issue will solve
>> itself over time)
>
> I fully agree with Ard, this is way to go...
>
> Daniel
>

