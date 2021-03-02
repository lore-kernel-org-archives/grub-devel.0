Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lHAr1-0007LW-Qm
	for mharc-grub-devel@gnu.org; Tue, 02 Mar 2021 14:38:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:57950)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lHAqy-0007KY-91
 for grub-devel@gnu.org; Tue, 02 Mar 2021 14:38:45 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:60669)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lHAqv-0005p0-WC
 for grub-devel@gnu.org; Tue, 02 Mar 2021 14:38:44 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1lHApZ-001ZKE-0B; Tue, 02 Mar 2021 20:37:17 +0100
Received: from dynamic-089-012-163-039.89.12.pool.telefonica.de
 ([89.12.163.39] helo=[192.168.1.10])
 by inpost2.zedat.fu-berlin.de (Exim 4.94) with esmtpsa (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1lHApY-001JEV-NL; Tue, 02 Mar 2021 20:37:16 +0100
Subject: Re: [SECURITY PATCH 000/117] Multiple GRUB2 vulnerabilities -
 2021/03/02 round
To: The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>
Cc: 93sam@debian.org, alexander.burmashev@oracle.com, chrco@microsoft.com,
 chris.coulson@canonical.com, cjwatson@debian.org, corsac@debian.org,
 cperry@redhat.com, darren.kenny@oracle.com, dja@axtens.net,
 eric.snowberg@oracle.com, ilya.okomin@oracle.com, ivansprundel@ioactive.com,
 jan.setjeeilers@oracle.com, jaredz@redhat.com, javierm@redhat.com,
 jerecox@microsoft.com, john.haxby@oracle.com, joseph.tartaro@ioactive.com,
 julian.klode@canonical.com, kanth.ghatraju@oracle.com, km@mkukri.xyz,
 konrad.wilk@oracle.com, mario.limonciello@dell.com, mbenatto@redhat.com,
 mjg59@google.com, noamr@ssd-disclosure.com, nyanko@10x.moe,
 pfsmorigo@canonical.com, phcoder@gmail.com, pjones@redhat.com,
 rhughes@redhat.com, sajacobu@microsoft.com, teddy.reed@gmail.com,
 tf@miray.de, u.bauer@miray.de, xnox@ubuntu.com
References: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Message-ID: <438b7657-f167-63fe-1989-90b5eac8ec31@physik.fu-berlin.de>
Date: Tue, 2 Mar 2021 20:37:14 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:78.0) Gecko/20100101
 Thunderbird/78.7.1
MIME-Version: 1.0
In-Reply-To: <20210302180056.zq4bk2w2cuqhbvx3@tomti.i.net-space.pl>
Content-Type: text/plain; charset=utf-8
Content-Language: en-US
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 89.12.163.39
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
X-List-Received-Date: Tue, 02 Mar 2021 19:38:46 -0000

Hi Daniel!

On 3/2/21 7:00 PM, Daniel Kiper wrote:
> The BootHole vulnerability [1][2] announced last year encouraged many people to
> take a closer look at the security of boot process in general and the GRUB
> bootloader in particular. Due to that, during past few months we were getting
> reports of, and also discovering various security flaws in the GRUB ourselves.
> You can find the list of most severe ones which got CVEs assigned at the end of
> this message. The patch bundle fixing all these issues in the upstream GRUB
> contains 117 patches.

Huge thanks and kudos to everyone involved fixing all these vulnerabilities!

Given the amount of patches, wouldn't it make sense to push an RC candidate
for 2.06 in the near future so that distributions can start shipping the pre-
release and avoiding to carry this large amount of patches?

Thanks,
Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


