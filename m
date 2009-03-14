Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LiVSs-0006ey-29
	for mharc-grub-devel@gnu.org; Sat, 14 Mar 2009 11:07:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LiVSq-0006eV-Qp
	for grub-devel@gnu.org; Sat, 14 Mar 2009 11:07:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LiVSm-0006ZG-5y
	for grub-devel@gnu.org; Sat, 14 Mar 2009 11:07:52 -0400
Received: from [199.232.76.173] (port=41694 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LiVSl-0006Yz-TH
	for grub-devel@gnu.org; Sat, 14 Mar 2009 11:07:47 -0400
Received: from main.gmane.org ([80.91.229.2]:36754 helo=ciao.gmane.org)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <gcbgd-grub-devel@m.gmane.org>)
	id 1LiVSk-0004q8-Gl
	for grub-devel@gnu.org; Sat, 14 Mar 2009 11:07:47 -0400
Received: from list by ciao.gmane.org with local (Exim 4.43)
	id 1LiVSi-00022R-9p
	for grub-devel@gnu.org; Sat, 14 Mar 2009 15:07:44 +0000
Received: from 65.127.232.176 ([65.127.232.176])
	by main.gmane.org with esmtp (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 14 Mar 2009 15:07:44 +0000
Received: from grante by 65.127.232.176 with local (Gmexim 0.1 (Debian))
	id 1AlnuQ-0007hv-00
	for <grub-devel@gnu.org>; Sat, 14 Mar 2009 15:07:44 +0000
X-Injected-Via-Gmane: http://gmane.org/
To: grub-devel@gnu.org
From: Grant Edwards <grante@visi.com>
Date: Sat, 14 Mar 2009 15:07:32 +0000 (UTC)
Message-ID: <gpgh7k$ocn$1@ger.gmane.org>
References: <gp6th0$qlr$1@ger.gmane.org> <gp8k24$d44$1@ger.gmane.org>
	<gp9d0l$ad1$1@ger.gmane.org> <gp9emh$f30$1@ger.gmane.org>
	<49B83E6B.1040300@gmail.com> <gp9f95$f30$3@ger.gmane.org>
	<48f46e890903111917o204a235s7dd808c79f3c184f@mail.gmail.com>
	<gpb6mm$579$1@ger.gmane.org>
	<48f46e890903130359r2a8eda3enff50f2db108c7174@mail.gmail.com>
	<gpdqek$qbs$1@ger.gmane.org>
	<48f46e890903132257u51f7ecdap15253b114073c957@mail.gmail.com>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Complaints-To: usenet@ger.gmane.org
X-Gmane-NNTP-Posting-Host: 65.127.232.176
User-Agent: slrn/pre0.9.9-102 (Linux)
Sender: news <news@ger.gmane.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: Boot delay when using grub.efi on Mac Mini
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 14 Mar 2009 15:07:53 -0000

On 2009-03-14, Peter Cros <pxwpxw8@gmail.com> wrote:

>>  1) Mac firmware not being able to boot from anything other
>>     than an HFS+ partion on a GPT partioned drive.
>>
>
> I got curious and rechecked this -
> Here is grub.efi booting from usb msdos drive with hfsplus partition -

That's good to know.  I guess I should have tried it rather
assuming as true the posts about requiring a GPT partition.  Of
course that may be something tha varies by model or by firmware
revision.

> --setBoot gives deafult fast boot to grub menu, but when booted that way,
> grub can only see its own disk (hd0)

That's OK for what I'm doing.

>>  2) MiniMyth kernel lacks support for EFI/GPT parition tables
>>     and SATA hard drives.

> The list of drivers for minimyth seems to include those used
> for sata on my macs, but you may have better info.

I should have qualified my statement -- it doesn't include the
AHCI SATA driver required for recent Mac Minis.

-- 
Grant





