Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jTB7D-0002nB-DB
	for mharc-grub-devel@gnu.org; Mon, 27 Apr 2020 17:16:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57622)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jTB7B-0002n3-Gt
 for grub-devel@gnu.org; Mon, 27 Apr 2020 17:16:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.90_1)
 (envelope-from <xypron.glpk@gmx.de>) id 1jTB7A-0001v3-Dp
 for grub-devel@gnu.org; Mon, 27 Apr 2020 17:16:33 -0400
Received: from mout.gmx.net ([212.227.17.22]:57889)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <xypron.glpk@gmx.de>)
 id 1jTB79-0001ut-OD
 for grub-devel@gnu.org; Mon, 27 Apr 2020 17:16:32 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=gmx.net;
 s=badeba3b8450; t=1588022163;
 bh=6QpP+dUByt1uO6rS8UVLHo4CM8QQAJ2PhvbRWBSjvBc=;
 h=X-UI-Sender-Class:Date:In-Reply-To:References:Subject:To:CC:From;
 b=TKxKt8Rdrkej/MPPXRwTFA/W/QKl+Ixq5hhoqchPxaPNOBYC7UXQ9JHI8qtDWycpy
 NpADBOmAUTimywcn9Xb79eBqSai3P3m4/K9eZ88rTE06MUGAhSlOaQMTpJKdX9sCwz
 Fk4iZj+7SwC+Qu7ZUn9HXGuMLrecBXUMvPQd7jPA=
X-UI-Sender-Class: 01bb95c1-4bf8-414a-932a-4f6e2808ef9c
Received: from localhost ([84.119.33.226]) by mail.gmx.com (mrgmx105
 [212.227.17.168]) with ESMTPSA (Nemesis) id 1MOREc-1jpfXI3nVm-00PvCE; Mon, 27
 Apr 2020 23:16:03 +0200
Date: Mon, 27 Apr 2020 21:15:59 +0000
In-Reply-To: <28180641-DF47-48A2-A675-1351B83FA073@gmx.de>
References: <20200426194007.382925-1-atish.patra@wdc.com>
 <CAMj1kXHbK0FDgGM_krd9evY8AgyuOTuToyiiSj_EfrP3t4Nqtg@mail.gmail.com>
 <20200427110106.r2jqkaeheiw3lunl@tomti.i.net-space.pl>
 <68c6f6a8-6c13-f2f4-f2ca-287c3f5330f4@gmx.de>
 <CAMj1kXE7wyMb4nENAKxCqx+J7rZ9QdtB-Kv1qsvmayLn7z6B+g@mail.gmail.com>
 <0C4E5FD2-6DE1-4A42-84E1-2202F62E04A5@gmx.de>
 <CAMj1kXFF268icK-+5YeTFSZk+UfRZgYL3N-oB5ckZ4O_ErRsmg@mail.gmail.com>
 <CAMj1kXGrpYG2jZCz8VFYnNz9SsjRZMV5aym=oKs5Hwek9oE7vQ@mail.gmail.com>
 <28180641-DF47-48A2-A675-1351B83FA073@gmx.de>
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
Message-ID: <4A85F54A-DF7D-4178-9407-4A97E7529A9E@gmx.de>
X-Provags-ID: V03:K1:1fAORYiOjocaaoOCXBs3ie1+8NNLURLyi0y9U8n5foCeRhXCGE1
 8iMohehlyNtKYMNIADkdSVhMaJegyWII5EblhjJriqqH343itibwV33XNVSdTUyBxlcLFgX
 NmcP4V6ZaoQSfmfZzMwnRrdFkzmJYhrUy+fDAjo9oKk4U6eRmYnr2GdQn83t9CY1Ul8OatR
 0RpBmHoStbYr4P05SCbVg==
X-UI-Out-Filterresults: notjunk:1;V03:K0:D0PpQVFAslE=:KqP2md8ECmLWPPoUfEF7Qs
 GvL5lDw5KKwgEPvIuhbBOujXNRwcTXqEIbFcAz5bdctXUT68hideFHy6rYsNF2/q1Kg9/s81Z
 aPqAbKLgjV5/5vU+Fz9387yw6uXUqUPvzsX6Bpp4oFEi+ryzYlLtLkj6oaqxjRPh3h+wPBU55
 Xicxn6X8UGzqoEipKbDk7lTzvQyFsSWcc9uWDyPYi9rgbkVzhR4JjLu+/v5+p0v1BOZwdYFB/
 kh1hKNz6CTyr0FjS6f7yRTgFD7KgVIyrTCaMkHS5tNFbtDWUm6P8ZpHVQ2yqyOVMwtCNiLrnH
 3BwKvGq4+UB1aDxbBGjzmxYNFXWM5MdusVvvIaeVjHVw6M3lWhG2OCAcWS4SBYZnoMOG+RvnN
 jUyeHKjo7TRn2mvStXmTIwubWX/us6mcIlpUHKwA8AQn9/xZw0djhT50qoX6oqR3sjfy+zeeI
 ArRGr3ITth1zpjQzL5ycOD/bBmABA7IYjAdNFyTKabxYQ1Rpe3NCYUzowSWe6BR1rC9gEPK3U
 l4A5TLgW/06COkUT7DIvA+nIz6Chm6tJtVgqxkcMK/b2KIlR5j1wH1Z553Z9zxX97zzUZkFYD
 rGmIUM2m59QBwQCCxI+eCDixNbePhXkS08W8tlaqwmh6Nys4WRnQg7gnr0M7uNWrAzqX1giGH
 4F5edURWcFChAg3fJK/rvg9eyNvHNBUbh+kvMqBObmhOqfBROjMcgY8VUyxSeC6dm6xTJ0YgD
 xggpNpToumntPcJfs+pThmcED6+xK7plwBjzew3lcgPox6Ker70fqo0VwVoRyCV8PhxsOnyeR
 7rUECig/mFUeWrFSonxJ3VWEBZoy1n3CNZI+CsZ2BoG+C5NfnIeP8zNGpW7wD4Iu8SkXrM7Sz
 2O4EXt3qaIC20VOr5kAT3QN6DWriGLdFF6KOAMdiu3g08zDrVu53hkn1Lht0uZh+0voKQXOii
 M/0TL8n8NuDMWk5TKTWr1vYkltP2Z9VuDEhDNakp/2TS/HNW6qGRKInIY5ZqnDbiyHprP3MeX
 rKI6mCjGz/VBDqpgmqGrdOMy3b9y/aIFR7ho5cl202YztzCALa/vaOQbRvRlmCwW+266tbDHa
 RFPwyAkpUGxgjOh6FPWyGA398OrFtWhcLwIkbZDUMCLB0F2gOY6Y1tqqkVzgCqSQ7rVfwLxri
 9PEC3Wco7ay29beOZ1JO1R4kYWbHRea1RfIU8oAxX39TQwCF0aPoKnG5EZK8FcWpMUHOZd2ol
 z2HKugaJd0suk+Fx+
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
X-List-Received-Date: Mon, 27 Apr 2020 21:16:34 -0000

Am April 27, 2020 8:58:57 PM UTC schrieb Heinrich Schuchardt <xypron=2Eglpk=
@gmx=2Ede>:
>Am April 27, 2020 8:52:43 PM UTC schrieb Ard Biesheuvel
><ardb@kernel=2Eorg>:
>>On Mon, 27 Apr 2020 at 22:47, Ard Biesheuvel <ardb@kernel=2Eorg> wrote:
>>>
>>> On Mon, 27 Apr 2020 at 22:47, Heinrich Schuchardt
>><xypron=2Eglpk@gmx=2Ede> wrote:
>>> >
>>> > Am April 27, 2020 7:39:38 PM UTC schrieb Ard Biesheuvel
>><ardb@kernel=2Eorg>:
>>> > >On Mon, 27 Apr 2020 at 21:36, Heinrich Schuchardt
>><xypron=2Eglpk@gmx=2Ede>
>>> > >wrote:
>>> > >>
>>> > >> On 4/27/20 1:01 PM, Daniel Kiper wrote:
>>> > >> > On Mon, Apr 27, 2020 at 08:15:41AM +0200, Ard Biesheuvel
>>wrote:
>>> > >> >> On Sun, 26 Apr 2020 at 21:40, Atish Patra
>><atish=2Epatra@wdc=2Ecom>
>>> > >wrote:
>>> > >> >>>
>>> > >> >>> This series adds grub loader support for RISC-V Linux=2E
>>Thanks to
>>> > >the awesome
>>> > >> >>> initial RISC-V support added by Alex, we just needed a
>>loader for
>>> > >RISC-V to
>>> > >> >>> load and execute Linux using UEFI protocol=2E
>>> > >> >>>
>>> > >> >>> Fortunately, ARM64 Linux loader is written in an
>>architecture
>>> > >agnostic manner
>>> > >> >>> so thatgeneric RISC-V can easily reuse the loader code=2E
>>Thus, the
>>> > >first patch
>>> > >> >>> just moves the ARM64 code to common code=2E I have compile
>>tested
>>> > >for
>>> > >> >>> ARM64/ARM32=2E Even though it doesn't introduce any
>functional
>>> > >change
>>> > >> >>> for ARM/ARM64, any real testing will be helpful=2E
>>> > >> >>
>>> > >> >> May I suggest that we not blindly adopt the ARM code here,
>>but
>>> > >> >> instead, use the new initrd loading protocol that removes
>the
>>need
>>> > >for
>>> > >> >> GRUB to modify or even know about the device tree at all?
>>> > >>
>>> > >> Does this protocol exist in EDK2 by now?
>>> > >>
>>> > >
>>> > >Yes=2E It exists as a shell command, and as a load option for OVMF=
=2E
>>> > >
>>> > >> In U-Boot there is a basic implementation which can provide a
>>single
>>> > >> initrd image with a hardcoded file name=2E The file_path argument
>>> > >passed
>>> > >> to U-Boot is ignored due to Ilias' security concerns when he
>>wrote
>>> > >the
>>> > >> patch=2E
>>> > >>
>>> > >> GRUB is only needed if we have multiple kernels to choose from
>>with
>>> > >> distinct initial ramdisks=2E
>>> > >>
>>> > >> Please, describe what you expect the initrd loading protocol to
>>do
>>> > >when
>>> > >> called from GRUB=2E How will the ramdisk fitting the kernel
>chosen
>>in
>>> > >GRUB
>>> > >> be identified?
>>> > >>
>>> > >
>>> > >The same what GRUB's 'initrd' command does=2E Whichever initrd you
>>> > >select with it is the one that gets returned by the protocol=2E
>>> >
>>> > Will GRUB provide the absolute device path in parameter file_path?
>>> >
>>>
>>> Which parameter 'file_path" is that?
>>
>>Ah, I guess you mean the LoadFile2 argument? That is always
>>end-of-device-path in this case, since the initrd device path only
>>consists of the vendor media GUID=2E
>>
>>The thing to keep in mind here is that the OS does not *choose* an
>>initrd, it simply loads the one that the bootloader has staged for it=2E
>
>How should U-Boot know which initrd fits the kernel chosen by the user
>in GRUB? That information exists in grub=2Ecfg only=2E
>
>If GRUB cannot provide this information, what is GRUB's added value in
>the boot process?

Hello Ard,

Did I misunderstand you and you want to provide a LOAD_FILE2 implementatio=
n in GRUB and not use the one in the firmware?

Regards

Heinrich


