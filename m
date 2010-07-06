Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OWDRU-0004R4-Fr
	for mharc-grub-devel@gnu.org; Tue, 06 Jul 2010 15:04:28 -0400
Received: from [140.186.70.92] (port=41541 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OWDRR-0004Ph-Jp
	for grub-devel@gnu.org; Tue, 06 Jul 2010 15:04:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OWDRQ-0002BT-8X
	for grub-devel@gnu.org; Tue, 06 Jul 2010 15:04:25 -0400
Received: from babylon.hostgo.com ([65.19.169.34]:34829)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>) id 1OWDRQ-00028p-42
	for grub-devel@gnu.org; Tue, 06 Jul 2010 15:04:24 -0400
Received: from 71-10-224-192.dhcp.oxfr.ma.charter.com ([71.10.224.192]
	helo=[192.168.1.105])
	by babylon.hostgo.com with esmtpsa (TLSv1:AES256-SHA:256) (Exim 4.69)
	(envelope-from <ml@isaac.cedarswampstudios.org>)
	id 1OWDRG-0005qG-Ly; Tue, 06 Jul 2010 15:04:14 -0400
Message-ID: <4C337E39.1010408@isaac.cedarswampstudios.org>
Date: Tue, 06 Jul 2010 15:04:25 -0400
From: Isaac Dupree <ml@isaac.cedarswampstudios.org>
User-Agent: Mozilla/5.0 (X11; U; Linux x86_64; en-US;
	rv:1.9.2.4) Gecko/20100624 Lanikai/3.1
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100706063751.2639.80213.reportbug@mac.home>
	<20100706085437.GF12396@riva.ucam.org>
In-Reply-To: <20100706085437.GF12396@riva.ucam.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - babylon.hostgo.com
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - isaac.cedarswampstudios.org
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4-2.6
Cc: Tino Keitel <tino.keitel+debbugs@tikei.de>,
	588208-forwarded@bugs.debian.org, Colin Watson <cjwatson@ubuntu.com>
Subject: Re: Bug#588208: grub-efi-ia32: breaks video of Mac Mini Core 2 Duo
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 06 Jul 2010 19:04:27 -0000

On 07/06/10 04:54, Colin Watson wrote:
> Can anyone on grub-devel comment on this?  It seems remarkable that we
> could be breaking video for future boots, and I wouldn't know where to
> start looking.
>
> (Full configuration details at
> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=588208.)

I'm tempted to ask (but you probably shouldn't try it!*), what if you 
clear the BIOS/EFI state (NVRAM) in case it's been corrupted somehow 
relevant --
hold Command-Option-P-R while booting
http://support.apple.com/kb/ht1533
*WARNING! If it doesn't fix the problem, then you obviously still won't 
be able to see... and, however it was configured such that GRUB would 
automatically be booted is likely to be broken now, leading to 
unhappiness :-(

(A safer way to investigate this thought would be to dump the contents 
of your NVRAM and upload it and compare it to what the default state 
looks like, if anyone knows how to do that?)

Does booting from a Linux LiveCD give you graphics?  (via grub or refit 
or holding 'c' when you boot) -- both as some sort of failsafe, and it 
*might* give us a bit of information. (disclaimer: I don't develop grub2 
so far, I just use it [on my Macbook, using grub2 BIOS based since I 
haven't gotten grub2 EFI to boot Linux very well yet], and read the 
mailing-list)

-Isaac

