Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YFIAm-0000tT-Lq
	for mharc-grub-devel@gnu.org; Sun, 25 Jan 2015 03:03:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58912)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1YFIAk-0000og-CH
	for grub-devel@gnu.org; Sun, 25 Jan 2015 03:03:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1YFIAh-0004Dz-5U
	for grub-devel@gnu.org; Sun, 25 Jan 2015 03:03:54 -0500
Received: from mail-wi0-x22e.google.com ([2a00:1450:400c:c05::22e]:64435)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <adrian15sgd@gmail.com>) id 1YFIAg-0004Dr-Ui
	for grub-devel@gnu.org; Sun, 25 Jan 2015 03:03:51 -0500
Received: by mail-wi0-f174.google.com with SMTP id n3so4504021wiv.1
	for <grub-devel@gnu.org>; Sun, 25 Jan 2015 00:03:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	bh=9pObOjI8+lmreHByoWBOrU2SM60mbttZ6qjn8TDVE60=;
	b=r1mdtmWY6/P4DMUitHCgnmHvoMv5A9cwDURtxqb017k6crwvGq1JvGvLfTzene7e6A
	79T785MGUsElhcgCwUjoGAxal/Tuq8O3cmYJD8yiq2yqmWrFIhiPzL1dSmkyURPd3w2Z
	vYBoyr6Sf+vdHC64K7J/dq9b3/eJ64PWHcUuUCiqy7phgyO1I4f0cOqImot6lBBWMf/f
	CIonuagZJpERtfuLQbS6MhkSUBCy3iDb1490Cf7tEwX6XG+KJpo+A65d2/m6cZnAYFID
	/G6WHttG+FABc0YY99O4TuZAGQjelriBZTtip8fsuzjq/h9WjzDWFtxl1UJpn1iChH0j
	nD7A==
X-Received: by 10.194.185.243 with SMTP id ff19mr28419645wjc.126.1422173029828;
	Sun, 25 Jan 2015 00:03:49 -0800 (PST)
Received: from [192.168.10.45] (204.Red-88-16-101.dynamicIP.rima-tde.net.
	[88.16.101.204])
	by mx.google.com with ESMTPSA id ud9sm1266756wib.5.2015.01.25.00.03.48
	for <grub-devel@gnu.org>
	(version=TLSv1.2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Sun, 25 Jan 2015 00:03:48 -0800 (PST)
Message-ID: <54C4A362.90206@gmail.com>
Date: Sun, 25 Jan 2015 09:03:46 +0100
From: adrian15 <adrian15sgd@gmail.com>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.2.0
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: Does grub-mkrescue support UEFI hybrid USB/DVD images?
References: <54C16AD2.7090808@pcbsd.org> <54C2E368.4040506@gmail.com>
In-Reply-To: <54C2E368.4040506@gmail.com>
Content-Type: text/plain; charset=windows-1252; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22e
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
X-List-Received-Date: Sun, 25 Jan 2015 08:03:55 -0000

El 24/01/15 a las 01:12, adrian15 escribió:
> El 22/01/15 a las 22:25, Kris Moore escribió:
>>
>> Hey all,
>>
>> We are trying to create hybrid USB/DVD images, and they work just fine
>> on BIOS. However it doesn't seem to work when creating UEFI.
>>
>> We are using the following:
>>
>> # grub-mkrescue -d "/usr/local/lib/grub/x86_64-efi" -o <outfile> <dir>
>> -- -volid "OURLABEL"
>>
>> This image does boot UEFI via DVD, but when copied to a USB stick with
>> dd it fails to boot with the following:
>
>    Hi,
>
>    I'm going to describe what I use for making a USB/CDROM EFI/x86
> hybrid image for building SG2D (An improved Grub2 Disk).
>
>    But my question (after reading other replies to this question) is why
> Grub2 should be patched for what he wants ? Is it a non standard EFI
> boot maybe?
>
>    Thank you.
>
>    Debian way
>    ==========

I just wanted to say that recipe does not produce an image that can be 
booted from UEFI hard disk.

I had assumed all this time that it worked (I only tested the EFI CDROM 
boot) because if you read it here:

https://www.gnu.org/software/grub/manual/html_node/Making-a-GRUB-bootable-CD_002dROM.html#Making-a-GRUB-bootable-CD_002dROM


grub-mkrescue -o grub.iso iso
This produces a file named grub.iso, which then can be burned into a CD 
(or a DVD), or written to a USB mass storage device.

So, if I'm not mistaken that's not true when you boot from EFI (Well, I 
know that you are fixing it on this thread).

adrian15
-- 
Support free software. Donate to Super Grub Disk. Apoya el software 
libre. Dona a Super Grub Disk. http://www.supergrubdisk.org/donate/

