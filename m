Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1n8RLN-0000DM-E8
	for mharc-grub-devel@gnu.org; Fri, 14 Jan 2022 13:30:33 -0500
Received: from eggs.gnu.org ([209.51.188.92]:55010)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8RLL-0000BO-Ip
 for grub-devel@gnu.org; Fri, 14 Jan 2022 13:30:31 -0500
Received: from outpost1.zedat.fu-berlin.de ([130.133.4.66]:56949)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8RLF-0003m2-I7
 for grub-devel@gnu.org; Fri, 14 Jan 2022 13:30:31 -0500
Received: from inpost2.zedat.fu-berlin.de ([130.133.4.69])
 by outpost.zedat.fu-berlin.de (Exim 4.94) with esmtps (TLS1.2)
 tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
 (envelope-from <glaubitz@zedat.fu-berlin.de>)
 id 1n8RLB-0023tc-BD; Fri, 14 Jan 2022 19:30:21 +0100
Received: from p57bd9aec.dip0.t-ipconnect.de ([87.189.154.236]
 helo=[192.168.178.81]) by inpost2.zedat.fu-berlin.de (Exim 4.94)
 with esmtpsa (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256
 (envelope-from <glaubitz@physik.fu-berlin.de>)
 id 1n8RLB-001F3h-4y; Fri, 14 Jan 2022 19:30:21 +0100
Message-ID: <23ac38de-4f2e-b1ce-a235-6e739c8c7cc3@physik.fu-berlin.de>
Date: Fri, 14 Jan 2022 19:30:20 +0100
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.5.0
Subject: Re: [PATCH 0/2] powerpc-ieee1275: support larger core.elf images
Content-Language: en-US
From: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
To: Robbie Harwood <rharwood@redhat.com>, Daniel Axtens <dja@axtens.net>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20211116034205.463101-1-dja@axtens.net>
 <645a4ced-d98f-06a8-32f5-5b309dd706b9@physik.fu-berlin.de>
 <87tug2cr4j.fsf@dja-thinkpad.axtens.net>
 <c0167059-0b1e-b1a1-d698-998e433bb1b9@physik.fu-berlin.de>
 <jlgtue6z2so.fsf@redhat.com>
 <803ab7f5-32ad-01b1-ac0b-f596e9263a7b@physik.fu-berlin.de>
In-Reply-To: <803ab7f5-32ad-01b1-ac0b-f596e9263a7b@physik.fu-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Original-Sender: glaubitz@physik.fu-berlin.de
X-Originating-IP: 87.189.154.236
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
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 14 Jan 2022 18:30:31 -0000

Hi!

On 1/14/22 17:54, John Paul Adrian Glaubitz wrote:
> Hmm, I must have forgotten that. Let me give it a try after dinner. The laptop
> just happens to be sitting next to me.

I gave it a try now and made sure to use the proper grub-core directory and that
the kernel.img in /usr/local/lib/grub/powerpc-ieee1275/ is up-to-date, so installation
went without an error message:

root@ibook-g4-14:/home/glaubitz/grub# grub-install -d ./grub-core --macppc-directory=/boot/grub --no-nvram
Installing for powerpc-ieee1275 platform.
grub-install: warning: cannot open directory `/usr/local/share/locale': No such file or directory.
Installation finished. No error reported.
root@ibook-g4-14:/home/glaubitz/grub#

However, after rebooting the machine, the machine is now unbootable. The firmware
is unable to even load GRUB. I'm just getting the question mark sign which indicates
that the firmware cannot find the bootloader.

Adrian

-- 
 .''`.  John Paul Adrian Glaubitz
: :' :  Debian Developer - glaubitz@debian.org
`. `'   Freie Universitaet Berlin - glaubitz@physik.fu-berlin.de
  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913


