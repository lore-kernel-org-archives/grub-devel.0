Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kqjEs-0001Ka-4l
	for mharc-grub-devel@gnu.org; Sat, 19 Dec 2020 15:54:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57820)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1kqjEp-0001Jb-P8
 for grub-devel@gnu.org; Sat, 19 Dec 2020 15:54:03 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:48703)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1kqjEm-0007Hg-Qc
 for grub-devel@gnu.org; Sat, 19 Dec 2020 15:54:03 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1kqjEh-001B6X-Bz; Sat, 19 Dec 2020 21:53:55 +0100
Received: from dynamic-077-013-032-222.77.13.pool.telefonica.de
 ([77.13.32.222] helo=[192.168.1.10])
 by inpost2.zedat.fu-berlin.de (Exim 4.94) with esmtpsa (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1kqjEh-002IF4-5T; Sat, 19 Dec 2020 21:53:55 +0100
Subject: Re: failing tests on sparc64-ieee1275 target
To: Glenn Washburn <development@efficientek.com>
References: <20201219002902.4490b844@crass-HP-ZBook-15-G2>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <f6736293-99e1-fd69-d75b-5e8bf4ef8716@physik.fu-berlin.de>
Date: Sat, 19 Dec 2020 21:53:54 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.5.1
MIME-Version: 1.0
In-Reply-To: <20201219002902.4490b844@crass-HP-ZBook-15-G2>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 8bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 77.13.32.222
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
X-List-Received-Date: Sat, 19 Dec 2020 20:54:04 -0000

Hello!

On 12/19/20 7:29 AM, Glenn Washburn wrote:
> I'm running the sparc tests and running into some odd failures. Is
> anyone running these tests successfully? I've attached the
> test-suite.log which shows a bash trace of each failing test. There are
> many failing fs tests with hard errors, those can be ignored. The last
> 4 tests are the pertinent ones. Also included are the qemu output files.
> I'll discuss briefly each failing test below in the order which they
> appear in the log file.

I don't think we're running the tests on anything besides x86 in Debian,
but you can check the build logs here:

> https://buildd.debian.org/status/package.php?p=grub2&suite=sid

To view a build log, click on any entry in the "Status" column.

FWIW, we're deploying GRUB on Debian/sparc64 without any issues both for
installation media and hard disks. If you want, you can run the tests on
real hardware through the GCC compile farm [1].

Adrian

> [1] https://gcc.gnu.org/wiki/CompileFarm

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


