Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N2WNI-0000Al-64
	for mharc-grub-devel@gnu.org; Mon, 26 Oct 2009 16:41:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N2WNG-00009I-7C
	for grub-devel@gnu.org; Mon, 26 Oct 2009 16:41:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N2WNB-00006D-JB
	for grub-devel@gnu.org; Mon, 26 Oct 2009 16:41:05 -0400
Received: from [199.232.76.173] (port=45224 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N2WNB-000065-7Z
	for grub-devel@gnu.org; Mon, 26 Oct 2009 16:41:01 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38089 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1N2WNA-00062l-QH
	for grub-devel@gnu.org; Mon, 26 Oct 2009 16:41:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N2WN7-0002O2-B2
	for grub-devel@gnu.org; Mon, 26 Oct 2009 21:40:57 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1N2WN6-0000iU-P3
	for grub-devel@gnu.org; Mon, 26 Oct 2009 21:40:56 +0100
Date: Mon, 26 Oct 2009 21:40:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091026204056.GA2715@thorin>
References: <20091026202053.GA21647@flashgordon>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091026202053.GA21647@flashgordon>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub as coreboot payload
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
X-List-Received-Date: Mon, 26 Oct 2009 20:41:06 -0000

On Mon, Oct 26, 2009 at 09:20:53PM +0100, Andreas B. Mundt wrote:
> Hi,
> 
> first, congratulations to the 1.97-release!
> 
> I vainly tried to run the latest grub2 (Revision: 2663) as payload to
> coreboot (Revision: 4852)

Is that coreboot v2 or v3?

> following the wikipage: 
> 	  http://grub.enbug.org/CoreBoot

Which module selection?

> The latest lines in qemu's serial console (from coreboot) I get are:
>     [...]
>     Jumping to boot code at 8200
>     entry = 0x00008200
>     [...]
>     elf_boot_notes = 0x00011b78
>     adjusted_boot_notes = 0x07fe7b78  

Did you check the local console? :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


