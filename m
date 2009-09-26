Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mrc2x-0002Lr-AU
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 14:31:03 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mrc2w-0002LX-Hj
	for grub-devel@gnu.org; Sat, 26 Sep 2009 14:31:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mrc2s-0002Ju-T1
	for grub-devel@gnu.org; Sat, 26 Sep 2009 14:31:02 -0400
Received: from [199.232.76.173] (port=58040 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mrc2s-0002Jo-OV
	for grub-devel@gnu.org; Sat, 26 Sep 2009 14:30:58 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:43130)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mrc2s-0006Fm-7s
	for grub-devel@gnu.org; Sat, 26 Sep 2009 14:30:58 -0400
Received: by fg-out-1718.google.com with SMTP id e21so374049fga.12
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 11:30:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=BA3j7Myf2N+RQaBdqwaPXEbu+vphDS78rnUU8N1rfY0=;
	b=R7ulh1v5D/YOwGCS7tCi6iQBQpIYYTCEPTmEsWUEtbuvyZxvYGEHyY8NY5TXcYNxdO
	B1OMPeyaPStmyXnSosw+BE9hp4EXdFLW2GB9gHqMVfBtrERyhyLrnJIOHiej5Cdxvhca
	jBxCKoRUrjCJCfzdHX6khFdApaMnHHzO8fQRQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=a7muvCUqGsUuGIZ4oxiRC5yUklcTs7CFY5CVPL2SoU268RO9SP5WUA3sDMp+AzkliH
	dqD3+YrLwnPmH1NTOFdny9HJ3c0JGYfytnQD0pi+/VP5dR8f9Oj8Or3m+Zy0jp8fTk9m
	s6H7RTkyLfENcXaW0xVxqePaMYQC4hWOs0r4U=
Received: by 10.86.247.18 with SMTP id u18mr1990550fgh.43.1253989831382;
	Sat, 26 Sep 2009 11:30:31 -0700 (PDT)
Received: from ?129.132.210.210? (vpn-global-dhcp3-210.ethz.ch
	[129.132.210.210])
	by mx.google.com with ESMTPS id d6sm2654260fga.16.2009.09.26.11.30.30
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 26 Sep 2009 11:30:30 -0700 (PDT)
Message-ID: <4ABE4415.5070900@gmail.com>
Date: Sat, 26 Sep 2009 18:40:53 +0200
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <4116f8730909260453j6bfc437eu856618c4e7b47916@mail.gmail.com>
	<4ABE2B96.9030903@gmail.com>
In-Reply-To: <4ABE2B96.9030903@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: pci-e config register modification in grub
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
X-List-Received-Date: Sat, 26 Sep 2009 18:31:02 -0000

Vladimir 'phcoder' Serbinenko wrote:
> Nando wrote:
>   
>> Hi everyone,
>>
>> Wondering if grub2 can have an additional module added to do various
>> pci-e Configuration Register fixups/modifications before launching
>> into XP/Win7/Linux. Specifically I require:
>>
>>     
For Linux I would recommend to contact developpers of corresponding
kernel subsystem - it will help them to improve driver. Further
discussion is in relation to MS stuff.
>> 1/ ability to modify PCI Bridge Configuration Registers for DIY ViDock
>> project <http://forum.notebookreview.com/showthread.php?p=5324240> to
>> allow the video card to work [ current workaround is boot DOS, use
>> pcitool to do the mod, then use grub4dos to chainload the OS ]
>>
>> 2/ ability to restore a mini pci-e port's Extended PCI Configuration
>> registers config to reverse HP bios whitelisting of wifi cards (See
>> bottom of HP Mini pci-e wifi bios thread
>> <http://www.wimsbios.com/phpBB2/topic9388-105.html>. No current tool
>> can do this that I've found, with the DOS pcitool extending only to
>> the 00-FF pci-e configuration registers, not the extended registers.
>>     
> I'm not familiar with pci-e and don't know how much additional code
> would be required considering already existing pci code. Considering
> windows share "chainloader" command with other OSes too one could add a
> command "winfix" which will autodetect and do all the fixes necessary
> for windows and then 30_os_prober.in can be modified to use this. This
> way user doesn't need manual configuration. If autodetecting is too
> cumbersome one could have separate commands in grub to do exactly the
> fix you need. Could you make the patch and send it here. If you need to
> import code from another project discuss it here first - not all code is
> suitable for grub
>   
>> I'm running Ubuntu 9.04 with grub as the bootloader. Can these
>> features be added to grub via say the menu.lst file as well as some
>> config file that can store the dump for (2) above??
>>
>> Nando
>> ------------------------------------------------------------------------
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>   
>>     
>
>
>
>   




