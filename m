Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1gj0Bh-0005Fg-Df
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2019 06:13:49 -0500
Received: from eggs.gnu.org ([209.51.188.92]:35607)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj0Bf-0005D9-AV
	for grub-devel@gnu.org; Mon, 14 Jan 2019 06:13:48 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1gj0Be-00022J-F0
	for grub-devel@gnu.org; Mon, 14 Jan 2019 06:13:47 -0500
Received: from dibed.net-space.pl ([84.10.22.86]:33464)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1gj0Be-000200-2q
	for grub-devel@gnu.org; Mon, 14 Jan 2019 06:13:46 -0500
Received: from router-fw.i.net-space.pl ([192.168.52.1]:36244 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1000908AbfANLNI (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 14 Jan 2019 12:13:08 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 14 Jan 2019 12:13:05 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Max Tottenham <mtottenh@akamai.com>, mjg59@google.com
Cc: grub-devel@gnu.org
Subject: Re: TPM/Verifiers testing bug?
Message-ID: <20190114111305.nzguqe5yyu4ujnb7@tomti.i.net-space.pl>
References: <20190109141616.GC4954@akamai.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20190109141616.GC4954@akamai.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 14 Jan 2019 11:13:48 -0000

On Wed, Jan 09, 2019 at 02:16:16PM +0000, Max Tottenham wrote:
> Hi Folks
>
> I was curious about the upstream work on the verifiers framework (and
> the TPM patches). I have both a TPM 2.0 based system and a QEMU + swtpm
> setup with which to test. I compiled the head of the master branch, if I
> boot into the grub shell and run the following commands:
>
> grub> insmod verifiers
> grub> insmod tpm
> grub> normal
>
> I get a machine crash:
>
> qemu-system-x86_64: Trying to execute code outside RAM or ROM at
> 0x00000000000b0000
> This usually means one of the following happened:
>
> (1) You told QEMU to execute a kernel for the wrong machine type, and it
> crashed on startup (eg trying to run a raspberry pi kernel on a
> versatilepb QEMU machine)
> (2) You didn't give QEMU a kernel or BIOS filename at all, and QEMU
> executed a ROM full of no-op instructions until it fell off the end
> (3) Your guest kernel has a bug and crashed by jumping off into nowhere
>
> This is almost always one of the first two, so check your command line
> and that you are using the right type of kernel for this machine.
> If you think option (3) is likely then you can try debugging your guest
> with the -d debug options; in particular -d guest_errors will cause the
> log to include a dump of the guest register state at this point.
>
> Execution cannot continue; stopping here.
>
>
> Software versions:
> Qemu version:  v2.11.0           (0a0dc59)
> OVMF git tag:  edk2-stable201811 (8558838)
> swtpm git tag: tpm2-preview.v2   (f98592c)
>
>
> Running the same on real hardware also produces a crash, any thoughts?

Adding Matthew who is the author of the patch series.

Daniel

