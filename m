Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1l9vBS-0003Ry-JI
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2021 14:29:54 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:53118)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1l9vBQ-0003Rp-I6
 for grub-devel@gnu.org; Wed, 10 Feb 2021 14:29:52 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:47139)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1l9vBM-0005wQ-1C
 for grub-devel@gnu.org; Wed, 10 Feb 2021 14:29:52 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1l9vBG-000TNT-BT; Wed, 10 Feb 2021 20:29:42 +0100
Received: from p5b13a4ea.dip0.t-ipconnect.de ([91.19.164.234]
 helo=[192.168.178.139]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1l9vBG-001Pes-2q; Wed, 10 Feb 2021 20:29:42 +0100
Subject: Re: Collecting GRUB 2.06 test results
To: development@efficientek.com
Cc: The development of GNU GRUB <grub-devel@gnu.org>
References: <8e104d39-daca-9e8f-a47a-124ed7e47085@physik.fu-berlin.de>
 <50631906-0e1a-7651-59db-f1c3c5b00cb2@physik.fu-berlin.de>
 <20210210132159.0d75a82a@crass-HP-ZBook-15-G2>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <d593c97c-2192-d2e9-9a1a-b02f6bcfec7c@physik.fu-berlin.de>
Date: Wed, 10 Feb 2021 20:29:41 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.0
MIME-Version: 1.0
In-Reply-To: <20210210132159.0d75a82a@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 91.19.164.234
Received-SPF: pass client-ip=130.133.4.66;
 envelope-from=glaubitz@zedat.fu-berlin.de; helo=outpost1.zedat.fu-berlin.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, NICE_REPLY_A=-0.211,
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
X-List-Received-Date: Wed, 10 Feb 2021 19:29:52 -0000

Hello Glenn!

On 2/10/21 8:21 PM, Glenn Washburn wrote:
> Thanks for this these tests. Are you running these tests on the
> same architecture that you're testing? Or, for instance, running the
> tests for all architectures on say x86_64?

Those were all tested on native hardware with a few exceptions:

- 32-bit PowerPC tests were run on a 64-bit PowerPC machine
- 32-bit MIPS tests were run on a 64-bit MIPS machine

I do have an iBook G4 and could run the 32-bit PowerPC tests there.

(Now I'm actually not sure anymore whether I ran the 32-bit PowerPC
 tests on the G4, but I can still do that. The machine is next to
 me, just currently powered off).

> I'd like to note that it appears that these tests do not perform most
> of the various filesystem tests.

I ran the tests with "make check" (or "make test"), I did not make
any modifications. If some tests were not run that's because GRUB does
not enable them on the target in question.

> Also, I believe mips arch is not being tested here. And it appears that
> none of the qemu tests for mipsle are being run due to not having qemu
> for that arch installed.

What do you mean by "here"?

> None of the qemu tests are being run for most of the architectures (I
> also haven't figured out how to get them to run on most architectures).
> But I have gotten the qemu tests to run for arm and arm64, which they
> are not running in your tests. What is especially odd, is that for
> armhf grub-shell is looking for 'qemu-system-i386' and not finding it.
> But it should be looking for the arm qemu variant.
> 
> For completeness, The risc architecture is not being tested either. Yes,
> I know most tests fail because of a bug. Are we considering it an
> unsupported platform because its unusable, even though it can be built?

I currently do not have access to a RISC-V machine yet. I have preordered
one and also applied for a developer machine from SiFive, but I haven't
gotten any yet.

> Where is the list of architectures "supported" by GRUB? Or is it all
> the ones allowed to be built by master?

You can see that by looking at the configure.ac. It's basically all targets
that build more than just the utilities.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


