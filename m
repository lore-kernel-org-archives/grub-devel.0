Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kleAC-0001HM-FJ
	for mharc-grub-devel@gnu.org; Sat, 05 Dec 2020 15:28:16 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38188)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1kleAA-0001HG-BG
 for grub-devel@gnu.org; Sat, 05 Dec 2020 15:28:14 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:44079)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1kleA6-0000se-Sa
 for grub-devel@gnu.org; Sat, 05 Dec 2020 15:28:13 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1kleA3-001pCo-Py; Sat, 05 Dec 2020 21:28:07 +0100
Received: from pd9f746f8.dip0.t-ipconnect.de ([217.247.70.248]
 helo=[192.168.178.23]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1kleA3-001VQV-FD; Sat, 05 Dec 2020 21:28:07 +0100
Subject: Re: Mips-arc tests ever work?
To: development@efficientek.com,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <20201205063355.3e8b9ce5@crass-HP-ZBook-15-G2>
 <86030c7e-ab2e-a26b-da80-b51222ee6a98@physik.fu-berlin.de>
 <20201205131007.59a76b65@crass-HP-ZBook-15-G2>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <061902ac-b834-a3d0-d9c7-5355cb942cf4@physik.fu-berlin.de>
Date: Sat, 5 Dec 2020 21:28:05 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.5.0
MIME-Version: 1.0
In-Reply-To: <20201205131007.59a76b65@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 217.247.70.248
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -41
X-Spam_score: -4.2
X-Spam_bar: ----
X-Spam_report: (-4.2 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.001,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
X-List-Received-Date: Sat, 05 Dec 2020 20:28:14 -0000

On 12/5/20 8:10 PM, Glenn Washburn wrote:
>> I'm running manual tests for all architectures before each release.
> 
> What exactly are manual tests?  Is that running manually the tests for
> that target? (ie "make check" for that target)

Yes. I'm test-compiling GRUB natively, run "make check" and also perform
test installations in some cases.

> Also what version of qemu are you running to do the tests?

I'm performing all tests on real hardware. I have access to all architectures
supported by GRUB either through my personal hardware zoo, the Debian project
of which I am member of or the GCC compile farm for which I am also providing
hardware.

You are free to register for the GCC compile farm and use it yourself [1].

>> I could not find any reference to "indy" in the qemu git log. Are you
>> sure it was ever officially supported? I assume the tests here were
>> run on real hardware.
> 
> Take a look in "tests/util/grub-shell.in" and you'll find the offending
> test code in grub.  I have no clue either way whether it was ever
> supported, but someone obviously did because its in the test code.  And
> that someone might be Vladimir (phcoder) who committed the code.  This
> is why I'm wondering if it ever worked.

Maybe he used a fork of qemu for these tests.

>>> According to wikipedia the SGI Indy originally used R4k processors.
>>> So would machine type mips be the one to use since its description
>>> says "mips r4k platform"?
>>
>> No, that was a different, generic machine type, see [1].
> 
> I'm confused by this response.  My qemu doesn't list a "r4k" machine
> type and its version 4.2.1.  The machine type "mips" says its the r4k
> platform, but that doesn't look like what's being removed in that
> commit.  Reviewing the hw/mips/Kconfig, it looks like the machine types
> have changed a lot since 4.2.1, so maybe it was renamed to "r4k"
> (haven't checked yet).  However if it was renamed and is being removed,
> that's going to cause further problems (when/if we use qemu 5.2 for
> testing) because grub-shell is using the "mips" machine type for
> "mips-qemu_mips" and "mipsel-qemu_mips".

Well, either way, the r4k machine no longer exists in QEMU 5.2.

>>> So can anyone familiar with this tell me an appropriate machine
>>> type of the above listed to use instead of indy?  Perhaps Vladimir
>>> who committed that code can chime in?
> 
> Ultimately, I just want to know what machine should I use if not indy
> for the "mips-arc" target?  I know very little about mips and what an
> appropriate machine type would be for emulating this target.

I guess "malta" would work, too.

Adrian

> [1] https://gcc.gnu.org/wiki/CompileFarm

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


