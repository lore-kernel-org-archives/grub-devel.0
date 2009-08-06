Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZ1SR-0003kP-Jy
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 07:48:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZ1SP-0003kG-Hk
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:48:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZ1SK-0003k3-Ib
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:48:28 -0400
Received: from [199.232.76.173] (port=38441 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZ1SK-0003k0-BW
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:48:24 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:44810)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1MZ1SJ-0008N6-OW
	for grub-devel@gnu.org; Thu, 06 Aug 2009 07:48:24 -0400
Received: by pzk35 with SMTP id 35so886997pzk.24
	for <grub-devel@gnu.org>; Thu, 06 Aug 2009 04:48:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=28PDfS3+Kv8BKWrW9PffNhCNlCh8RVeEbCiKHVLdB2o=;
	b=FKSxw8yrQoUU2Ddr5liW3K9XHn7ZH+TtTFVspwIM/2OlAAhSSJ4W7r0dm8hZarPzK9
	NfL1+1bzhQWvKgbsPmlxm9qs3ng8X9m/becs9f8xmhmRg04QKZiIhOfgagsEqHRF627O
	DwtA72ae4oe/+FXHSesHKmBxm6zW88/V5d2aM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=t70jmOYSeEGlSyMyLcgIr9gVAmmBz3tjIhcKWuIzc4NOID7m4bU6+FfucNS+2KEHKu
	We4aZaCtpxkTVf7uMFCPRX3U+/E7GVV/AaO7Qs0nkAcVdB/Kcx5s/Yxa8vHsoTYbvbZG
	0oiaESSuiAwlTHGFyjjSFIOJLfE91LDRMFGm4=
MIME-Version: 1.0
Received: by 10.114.155.7 with SMTP id c7mr13297220wae.27.1249559302749; Thu, 
	06 Aug 2009 04:48:22 -0700 (PDT)
In-Reply-To: <d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
Date: Thu, 6 Aug 2009 17:18:22 +0530
Message-ID: <5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Thu, 06 Aug 2009 11:48:29 -0000

On Thu, Aug 6, 2009 at 4:16 PM, Vladimir 'phcoder'
Serbinenko<phcoder@gmail.com> wrote:
>>> It's not an issue. Just bypass the syslinux and boot the kernel you
>>> want with options you want and initrd you want using linux and initrd
>>> commands
>>>> Thanks
>>>>
>>
>> I have done that and here is the menu entry
>>
>> ```````````````````
>> menuentry "gparted"
>> {
>> loopback loop (hd0,2)/gparted-live-0.4.5-2.iso
>> linux (loop)/live/vmlinuz1 union=3Daufs boot=3Dlive noswap noprompt
>> vga=3D791 toram ip=3Dfrommedia nolocales isofrom=3D/gparted-live-0.4.5-2=
.iso
>> initrd (loop)/live/initrd1.img
>> }
>> `````````````````````````
>>
>> and grub reports "invalid magic number " =A0Obviously the
>> gparted-live-0.4.5-2.iso is located at the second partition of my usb
>> stick and the file system is reiserfs. =A0The options with kernel is
>> collected from the syslinux.cfg file
>>
> Are you sure your kernel /live/vmlinuz1 is correct? Check that iso was
> copied correctly (chacksum)
>>

Thanks for your kind guidance.
The kernel path is correct. But after getting your response, I have
downloaded the iso again and overwrite the existing one in usb-stick.
Also check the md5sum and it is correct. And something *NEW* has
happend this time. No more error like before ( invalid magic number )
.  Though not sucees yet. Now grub display "Linux-bzimage" and just
stick there. No further progress.


