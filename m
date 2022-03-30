Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nZSU5-0005xZ-5Z
	for mharc-grub-devel@gnu.org; Wed, 30 Mar 2022 03:11:13 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56778)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjg59@codon.org.uk>)
 id 1nZSU1-0005xQ-0h
 for grub-devel@gnu.org; Wed, 30 Mar 2022 03:11:09 -0400
Received: from cavan.codon.org.uk ([176.126.240.207]:59416)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mjg59@codon.org.uk>)
 id 1nZSTy-0000hy-0N
 for grub-devel@gnu.org; Wed, 30 Mar 2022 03:11:08 -0400
Received: by cavan.codon.org.uk (Postfix, from userid 1000)
 id C132340A71; Wed, 30 Mar 2022 08:11:03 +0100 (BST)
Date: Wed, 30 Mar 2022 08:11:03 +0100
From: Matthew Garrett <mjg59@srcf.ucam.org>
To: Ard Biesheuvel <ardb@kernel.org>
Cc: Daniel Kiper <daniel.kiper@oracle.com>,
 Alec Brown <alec.r.brown@oracle.com>,
 Kanth Ghatraju <kanth.ghatraju@oracle.com>,
 Ross Philipson <ross.philipson@oracle.com>,
 "dpsmith@apertussolutions.com" <dpsmith@apertussolutions.com>,
 "piotr.krol@3mdeb.com" <piotr.krol@3mdeb.com>,
 "krystian.hebel@3mdeb.com" <krystian.hebel@3mdeb.com>,
 "persaur@gmail.com" <persaur@gmail.com>,
 "Yoder, Stuart" <stuart.yoder@arm.com>,
 Andrew Cooper <andrew.cooper3@citrix.com>,
 "michal.zygowski@3mdeb.com" <michal.zygowski@3mdeb.com>,
 James Bottomley <James.Bottomley@hansenpartnership.com>,
 "lukasz@hawrylko.pl" <lukasz@hawrylko.pl>,
 linux-efi <linux-efi@vger.kernel.org>,
 Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Kees Cook <keescook@chromium.org>
Subject: Re: Linux DRTM on UEFI platforms
Message-ID: <20220330071103.GA809@srcf.ucam.org>
References: <20220329174057.GA17778@srcf.ucam.org>
 <CAMj1kXE-7yPTBgQQKXRnQbdvLMv6D7=CowtQ38PdpPVa3SW-Ag@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAMj1kXE-7yPTBgQQKXRnQbdvLMv6D7=CowtQ38PdpPVa3SW-Ag@mail.gmail.com>
User-Agent: Mutt/1.10.1 (2018-07-13)
Received-SPF: pass client-ip=176.126.240.207; envelope-from=mjg59@codon.org.uk;
 helo=cavan.codon.org.uk
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9,
 HEADER_FROM_DIFFERENT_DOMAINS=0.249, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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
X-List-Received-Date: Wed, 30 Mar 2022 07:11:09 -0000

On Wed, Mar 30, 2022 at 09:02:18AM +0200, Ard Biesheuvel wrote:

> Wouldn't it be better for the secure launch kernel to boot the EFI
> entrypoint directly? As it happens, I just completed a PoC last week
> for a minimal implementation of EFI (in Rust) that only carries the
> pieces that the EFI stub needs to boot Linux. It is currently just a
> proof of concept that only works on QEMU/arm64, but it should not be
> too hard to adapt it for x86 and for booting a kernel that has already
> been loaded to memory.

The EFI stub carries out a bunch of actions that have meaningful 
security impact, and that's material that should be measured. Having the 
secure launch kernel execute the stub without awareness of what it does 
means it would need to measure the code without measuring the state, 
while the goal of DRTM solutions is to measure state rather than the 
code.

