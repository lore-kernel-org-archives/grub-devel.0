Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jTAmP-0008Hp-4t
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 16:55:05 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:54842)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jTAmM-0008Ea-Jm
 for grub-devel@gnu.org; Mon, 27 Apr 2020 16:55:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jTAmI-0005Wl-DX
 for grub-devel@gnu.org; Mon, 27 Apr 2020 16:55:02 -0400
Received: from mout.gmx.net ([212.227.15.18]:59239)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1jTAmH-0005Br-Mo
 for grub-devel@gnu.org; Mon, 27 Apr 2020 16:54:58 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1588020886;
 bh=EPALEy/ctJ+W+yilJJ4PBTYN+6nB3XbEQpjqZBXXlmw=;
 h=X-UI-Sender-Class:Date:In-Reply-To:References:Subject:To:CC:From;
 b=lTLdqTCtr5E7GlhaXWZ5YTW+uEtkrxiMgrIm+ln+mTLHgYEosDucbH2bOYnhVsEQi
 mqLAA05X29FIDppoNKopoPqqJiJEYwijlu5ZtrRyUj/KMqhWiCS33E2Ke/OrZJe4od
 5sQkYFI7F5XZY1gGBDdAGa7gDxRicqdQOeS5MMK8=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost ([84.119.33.226]) by mail.gmx.com (mrgmx004
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1MowGa-1iqJei30aU-00qRtR; Mon, 27
 Apr 2020 22:54:46 +0200
Date: Mon, 27 Apr 2020 20:54:43 +0000
In-Reply-To: <CAMj1kXFF268icK-+5YeTFSZk+UfRZgYL3N-oB5ckZ4O_ErRsmg@mail.gmail.com>
References: <20200426194007.382925-1-atish.patra@wdc.com>
 <CAMj1kXHbK0FDgGM_krd9evY8AgyuOTuToyiiSj_EfrP3t4Nqtg@mail.gmail.com>
 <20200427110106.r2jqkaeheiw3lunl@tomti.i.net-space.pl>
 <68c6f6a8-6c13-f2f4-f2ca-287c3f5330f4@gmx.de>
 <CAMj1kXE7wyMb4nENAKxCqx+J7rZ9QdtB-Kv1qsvmayLn7z6B+g@mail.gmail.com>
 <0C4E5FD2-6DE1-4A42-84E1-2202F62E04A5@gmx.de>
 <CAMj1kXFF268icK-+5YeTFSZk+UfRZgYL3N-oB5ckZ4O_ErRsmg@mail.gmail.com>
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
Message-ID: <4C16BBE4-25D5-4B35-98BF-2984B7BDBB03@gmx.de>
X-Provags-ID: V03:K1:iQjNd4bDdvG4tF/kXOYRapk1C+lnkBqmXdRzEj6XigCPeOm0F3k
 05YgUzNHAP+c+8UqvrAztUr0XkmxJ685aKe3+LSeIQFJc8dpq5eMU2CMnneu5lKpuoLiFIO
 xlxrPCLqxNZMJCh3QR3tmeCemh4AJ9Cl0tbcS+lQUEFLyRGduptikuOP56Sh7GqibB/udSX
 i1h8/paQeCIbx+w5xwoDw==
X-UI-Out-Filterresults: notjunk:1;V03:K0:OU7+dPjV43Q=:nzfA2HTKkEhxELEr4DKfs6
 mvtiRo7Uhuwm9k73Juftc1jQ4LdJw21PPuoF+6Uun4FzReOVqCTA7yIm52n1iBL9KVII40rbc
 DFmTkZrJMUOuqtO5dmvYMGWVnZRjgyWvhG3MfTTWsIGe44/YGIrzXECwBpCSKxigwGoVn9/lr
 xqZo0/i1kz9HYDOIgLv31lDGHHCLew826/tz/C4SbuEza5SYFXxZxaAE/vjWgbsCJAbROdiKR
 WZ0tx4EHo+DhCvOCX5XoPk4a53LR0HgqjWl58Vr8Ayp70+D8IxeX26VPBHXsiSdvYa5MAUeVA
 0kO0D6uHbvRYMyZhv4hsADd/35K4QdaLGsDkoeVs9rSaqRUq6NaLiMiS4SnpvVxF69Zcynnaz
 gwDCvoj116IIDMHn/PWnm4ePG0E2R+4Ak1BraxlWUMrPUCRc0mK5/BRYdzgZeIftPPJ6UsFHJ
 tN+LM54PUywe9x5BY9ERNvLqBCt8Km6R7QPeh1/mqQgGleQBodrW5c5MekyqQ2nyeJpT9VzD4
 TNOW3JG/jdH8l6TDzmSj1vHi4vVu17cfkELsSosMngqoZ9L1VpZhc70BJndegdLF4wFygCxFp
 +bWEC7QWPs2IoN311MEtooVnwyAzQ/dql4qoA9LzreW6cMGQ0RwdEmlzQtdaLL6q4HAiLivvo
 Rmged5pN7bNjg98fjmeVHzKfc8ytVFJoA2k3EwuYftTZSZQUhTWtCLRRFv3tetpVjRlHreTM4
 dH41uuiHnz1mPGso0UGnGZBpYNWwXmRNBs/isIbZjyW0MTxLTu621RPxQx0L83pm7El82eHr7
 fAeg29XJeXA6RhAMw+ZBEcGbgMEyYCLw4Uz7zNEbDGlnRCHj2LUtnnnD1NJn3D9WxZawUTFiU
 6ni7NnuX9W7dooIIBwyAX84OgzBgL8GuSjVUVCdFWRRv2i2so2aIOZ4DDoQkijUG0YameslVu
 eWARAUkewBCVW6w3nWEbd+BgLBs7JkW1jAMvGIeVJAkaRoH0FDqjiXFMjamyfbqcxFHOKzcYp
 IHCA0ApFjzhGQm58rguYRiaLhogL+2rfhA9rYCeSHuVGPGR3g91sMuTrxr2/uwzWpnKDfQRcU
 gunggNxBtH6UbNvHVbFVyCa501h8Sx+pFwjNIoZfER0iv2hoHu/IMlm2jPUT8HLjK3+v2udUq
 J4yQqomBZid+dkq6EeMhISejW0A9VUJ4I+ORvdIIaBd6/HEqGXWuBXo26Vhh3SJl34ezGuMOQ
 ks1wBylCROWh+ozNv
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
X-List-Received-Date: Mon, 27 Apr 2020 20:55:03 -0000

Am April 27, 2020 8:47:51 PM UTC schrieb Ard Biesheuvel <ardb@kernel=2Eorg>=
:
>On Mon, 27 Apr 2020 at 22:47, Heinrich Schuchardt <xypron=2Eglpk@gmx=2Ede=
>
>wrote:
>>
>> Am April 27, 2020 7:39:38 PM UTC schrieb Ard Biesheuvel
><ardb@kernel=2Eorg>:
>> >On Mon, 27 Apr 2020 at 21:36, Heinrich Schuchardt
><xypron=2Eglpk@gmx=2Ede>
>> >wrote:
>> >>
>> >> On 4/27/20 1:01 PM, Daniel Kiper wrote:
>> >> > On Mon, Apr 27, 2020 at 08:15:41AM +0200, Ard Biesheuvel wrote:
>> >> >> On Sun, 26 Apr 2020 at 21:40, Atish Patra <atish=2Epatra@wdc=2Eco=
m>
>> >wrote:
>> >> >>>
>> >> >>> This series adds grub loader support for RISC-V Linux=2E Thanks
>to
>> >the awesome
>> >> >>> initial RISC-V support added by Alex, we just needed a loader
>for
>> >RISC-V to
>> >> >>> load and execute Linux using UEFI protocol=2E
>> >> >>>
>> >> >>> Fortunately, ARM64 Linux loader is written in an architecture
>> >agnostic manner
>> >> >>> so thatgeneric RISC-V can easily reuse the loader code=2E Thus,
>the
>> >first patch
>> >> >>> just moves the ARM64 code to common code=2E I have compile
>tested
>> >for
>> >> >>> ARM64/ARM32=2E Even though it doesn't introduce any functional
>> >change
>> >> >>> for ARM/ARM64, any real testing will be helpful=2E
>> >> >>
>> >> >> May I suggest that we not blindly adopt the ARM code here, but
>> >> >> instead, use the new initrd loading protocol that removes the
>need
>> >for
>> >> >> GRUB to modify or even know about the device tree at all?
>> >>
>> >> Does this protocol exist in EDK2 by now?
>> >>
>> >
>> >Yes=2E It exists as a shell command, and as a load option for OVMF=2E
>> >
>> >> In U-Boot there is a basic implementation which can provide a
>single
>> >> initrd image with a hardcoded file name=2E The file_path argument
>> >passed
>> >> to U-Boot is ignored due to Ilias' security concerns when he wrote
>> >the
>> >> patch=2E
>> >>
>> >> GRUB is only needed if we have multiple kernels to choose from
>with
>> >> distinct initial ramdisks=2E
>> >>
>> >> Please, describe what you expect the initrd loading protocol to do
>> >when
>> >> called from GRUB=2E How will the ramdisk fitting the kernel chosen
>in
>> >GRUB
>> >> be identified?
>> >>
>> >
>> >The same what GRUB's 'initrd' command does=2E Whichever initrd you
>> >select with it is the one that gets returned by the protocol=2E
>>
>> Will GRUB provide the absolute device path in parameter file_path?
>>
>
>Which parameter 'file_path" is that?

See:

https://github=2Ecom/trini/u-boot/blob/master/lib/efi_loader/efi_load_init=
rd=2Ec#L80

I hope we are talking about the same protocol=2E


