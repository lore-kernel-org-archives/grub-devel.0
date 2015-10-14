Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZmFL7-0003Wk-5w
	for mharc-grub-devel@gnu.org; Wed, 14 Oct 2015 02:15:05 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60599)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZmFKD-0002Zu-4J
	for grub-devel@gnu.org; Wed, 14 Oct 2015 02:14:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZmFJw-00041r-RB
	for grub-devel@gnu.org; Wed, 14 Oct 2015 02:13:57 -0400
Received: from mail-lb0-x22f.google.com ([2a00:1450:4010:c04::22f]:33933)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1ZmFJw-00040s-GH
	for grub-devel@gnu.org; Wed, 14 Oct 2015 02:13:52 -0400
Received: by lbbck17 with SMTP id ck17so38967005lbb.1
	for <grub-devel@gnu.org>; Tue, 13 Oct 2015 23:13:51 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:from:message-id:date:user-agent:mime-version
	:in-reply-to:content-type:content-transfer-encoding;
	bh=qK2+tkBTPsnRrtnQy4RfDOTj+Y4bN9QUeSR0BR6G5ek=;
	b=KqxJ20XCeFqfRf2TB27paF7kTglpzYRhlcWF4xnglK7fPf8YNDIWJXHn5F1lx9M45g
	O1OKYuCCR3NvbR2pF5IZpttqgBx9MXvzOhWKXFd5HujbdB+ycBNuAy0EeSzuAobKQz3+
	ddagwAMesj42lpxKkqghepdFJby+qeew1R2+FAeTmv8twT5IT+gXLamf1KUHDgAwhvAM
	UkkyhOxT8O/CZynWEmeIOxahm+RquRApBBwXhRfRZAtOvTlymWOoTAx/ItFgGBFYzhX2
	gInSZqtChEBWphpKkIKPEdQXVAda4MiODEqK6yKXmwNuapF3n+OJPIN/YaDcidnyWKjY
	Q/gA==
X-Received: by 10.112.13.201 with SMTP id j9mr603102lbc.45.1444803231401;
	Tue, 13 Oct 2015 23:13:51 -0700 (PDT)
Received: from [192.168.1.43] (ppp91-76-142-206.pppoe.mtu-net.ru.
	[91.76.142.206])
	by smtp.gmail.com with ESMTPSA id yp7sm903047lbb.47.2015.10.13.23.13.50
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 13 Oct 2015 23:13:50 -0700 (PDT)
Subject: Re: iPXE efi chainloading grub2 pxe efi file
To: "Rivard, Matthew T" <matthew.t.rivard@intel.com>,
	The development of GNU GRUB <grub-devel@gnu.org>,
	ipxe-devel@lists.ipxe.org, edk2-devel-01 <edk2-devel@ml01.01.org>
References: <EEEB59C9688B214382E250B0063276B96CEE43@ORSMSX102.amr.corp.intel.com>
	<55FB8A5F.6040404@gmail.com>
	<EEEB59C9688B214382E250B0063276B96CF050@ORSMSX102.amr.corp.intel.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <561DF29D.70702@gmail.com>
Date: Wed, 14 Oct 2015 09:13:49 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.3.0
MIME-Version: 1.0
In-Reply-To: <EEEB59C9688B214382E250B0063276B96CF050@ORSMSX102.amr.corp.intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:4010:c04::22f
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
X-List-Received-Date: Wed, 14 Oct 2015 06:14:14 -0000

[Redirecting to grub-devel where similar problem is being discussed 
right now and trying iPXE/EDK2 as well]

18.09.2015 22:59, Rivard, Matthew T пишет:
> Thanks, its loading the menu now, however, I appear to be hitting the same problem I was going from grub to ipxe.  The adapters are there, but won't autoconfigure,

Exclusive SNP open used by iPXE quite likely tears down PXE information, 
so GRUB has nothing to autoconfigure card from.

> and if I try to manually set an IP address, I see the debugging data start spewing from ipxe (which appears to be still running underneath grub) before the system eventually halts.
>

Well, now we have two *applications* each holding exclusive open on 
adapter. I do not know details about iPXE but if there is any remote 
chance it does background polling we are back at square one.

Unfortunately I do not really see what we can do in this case (iPXE => 
GRUB) from GRUB side. Switching GRUB to MNP may fix GRUB => iPXE case 
though. OTOH I do not know what happens long term. GRUB calls other 
image (let's say iPXE) passes control to it. Now firmware continues to 
queue packets for GRUB MNP instance, which GRUB never consumes. Does not 
really look good either.

In principle the same is true for GRUB pure if it is left sitting in 
menu/CLI for a long time. And for every other active MNP instance.

> I'll try your rollback, but was it mean to come out in the email as a long hash string?
>

Did you have chance to test it?

>
> -----Original Message-----
> From: Andrei Borzenkov [mailto:arvidjaar@gmail.com]
> Sent: Thursday, September 17, 2015 8:52 PM
> To: Rivard, Matthew T; help-grub@gnu.org
> Subject: Re: iPXE efi chainloading grub2 pxe efi file
>
> 18.09.2015 03:05, Rivard, Matthew T пишет:
>> I've got a good working EFI Grub2 efi Bootloader that works fine when its directly handed off to by the DHCP for PXE, however, if I attempt to chainload it from iPXE snponly.efi, it goes straight to the grub command prompt.
>>
>> I've tried embedding the grub.cfg file via -c on the grub-mkimage command, but it spews out the grub file as a stream of "command not found prompts" and then still goes to the grub command line.
>>
>
> Embedded config is processed very early, before normal.mod is loaded, so only commands available at rescue prompts are present.
>
>> If I try embedding all of the modules directly into grub.efi during mkimage, along with the config file, it then throws a grub_divmod64_full not found error.
>>
>
> Embedding all modules in grub.efi is usually wrong (not all modules can be loaded concurrently) either.
>
> Try creating standalone image with grub-mkstandalone. This image contains all grub modules in memory disk (as cpio archive) and grub is configured with $prefix pointing to this disk. You can also add own files, in particular put grub.cfg in memory disk.
>
>> What is the ideal way to chain load my grub.efi file from iPXE so that it works the same as if it was the direct handoff from the DHCP/TFTP server?
>>
>> Unfortunately, in order to allow for selecting either our EFI WDS Server or our EFI Linux Server, I have to use iPXE first, as chainloading snponly.efi from grub2 ends up with iPXE snp not being able to enumerate anything from the PCI Bus.
>>
>
> Hmm ... this actually sounds like exclusive SNP open (used by both iPXE and GRUB) messes something up. For testing you could try to revert
> 49426e9fd2e562c73a4f1206f32eff9e424a1a73 (and f348aee7b33dd85e7da62b497a96a7319a0bf9dd which depends on it) to see if it makes any difference.
>
>> Using git pulls for both that were from yesterday.
>>
>> Matt R.
>>
>>
>>
>>
>> _______________________________________________
>> Help-grub mailing list
>> Help-grub@gnu.org
>> https://lists.gnu.org/mailman/listinfo/help-grub
>>
>


