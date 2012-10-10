Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1TLksS-0001As-Ga
	for mharc-grub-devel@gnu.org; Tue, 09 Oct 2012 21:14:24 -0400
Received: from eggs.gnu.org ([208.118.235.92]:53890)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TLksP-00017r-Qo
	for grub-devel@gnu.org; Tue, 09 Oct 2012 21:14:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TLksO-0004vG-GM
	for grub-devel@gnu.org; Tue, 09 Oct 2012 21:14:21 -0400
Received: from mx1.mokafive.com ([38.99.58.15]:49613)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gthomas@mokafive.com>) id 1TLksO-0004uY-8J
	for grub-devel@gnu.org; Tue, 09 Oct 2012 21:14:20 -0400
Received: from localhost (10.83.71.240) by mail.moka5.com (10.83.66.81) with
	Microsoft SMTP Server id 8.3.264.0; Tue, 9 Oct 2012 18:14:18 -0700
Date: Tue, 9 Oct 2012 18:14:07 -0700
From: Geoffrey Thomas <gthomas@mokafive.com>
X-X-Sender: gthomas@salmon-of-wisdom
To: Chris Murphy <lists@colorremedies.com>
Subject: Re: Signature verification in GRUB
In-Reply-To: <0A339188-C432-43E9-AE19-23713E88A26E@colorremedies.com>
Message-ID: <alpine.DEB.2.02.1210091803340.27430@salmon-of-wisdom>
References: <alpine.DEB.2.02.1210091456130.27430@salmon-of-wisdom>
	<0A339188-C432-43E9-AE19-23713E88A26E@colorremedies.com>
User-Agent: Alpine 2.02 (DEB 1266 2009-07-14)
MIME-Version: 1.0
Content-Type: text/plain; charset="US-ASCII"; format=flowed
X-detected-operating-system: by eggs.gnu.org: Windows XP/2000 (RFC1323+, w+,
	tstamp-)
X-Received-From: 38.99.58.15
Cc: The development of GNU GRUB <grub-devel@gnu.org>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 10 Oct 2012 01:14:23 -0000

On Tue, 9 Oct 2012, Chris Murphy wrote:

> Google
> "secure boot" site:mjg59.dreamwidth.org
>
> Basically Fedora 18 will be the first Fedora to support UEFI Secure 
> Boot. They are moving to a shim bootloader before GRUB2 because GRUB2 is 
> GPLv3 licensed, which requires making signing keys available 
> (Installation Method requirement) so users can still make their own 
> modifications and boot the system with those modifications.
>
> The way I understand it is Fedora will use their own shim signed with 
> the Microsoft key, then have the shim load GRUB2. So everything has to 
> be signed or the adventure is pointless.
>
> Another strategy is what SUSE is doing, which is a bit different, and 
> worth looking into as well. This most recent post may be most applicable 
> but sorta depends on understanding the background: 
> http://mjg59.dreamwidth.org/17542.html

Thanks, I've read all of those posts, and I'm already using Matthew's shim 
loader. I'm planning on taking a different approach more along the lines 
of Chromium OS' verified boot:

http://www.chromium.org/chromium-os/chromiumos-design-docs/verified-boot

The difference between Fedora (and SUSE, Ubuntu, etc.) on one side and 
Chromium OS and us on the other is that the distros are general purpose 
and support booting any userspace, so there needs to be some restricting 
of the kernel's capabilities to prevent writing an initscript that e.g. 
kexecs a trojanned Windows. Matthew is submitting several patches upstream 
to the kernel to lock down userspace access to kernelspace memory if the 
kernel has been secure-booted, and I think Fedora at least is planning on 
module signing and a push towards KMS everywhere, but backporting those 
patches and switching to module signing would be a pain that I don't think 
we need to do.

We (and Chromium OS) have the advantage that we're shipping a complete OS 
image, so if we validate the image, we know that the initscripts and so 
forth are clean, and we can allow our signed userspace code to modify 
kernelspace. So if I can validate the OS image from GRUB, I don't need to 
make a ton of intrusive changes to our kernel and X stack.

Besides, verified boot is a feature we already have been wanting to 
implement, possibly with the TPM, but Secure Boot makes this available on 
commodity hardware (instead of requiring a custom ROM as on Chromebooks). 
And I think GRUB commands for verifying digitally-signed files and for 
implementing dm-verity would be of general interest, even independent of 
Secure Boot. Do you agree?

-- 
Geoffrey Thomas
gthomas@mokafive.com

