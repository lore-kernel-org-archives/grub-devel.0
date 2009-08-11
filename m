Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaqtI-0001Nz-BA
	for mharc-grub-devel@gnu.org; Tue, 11 Aug 2009 08:55:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaqtF-0001Le-Ko
	for grub-devel@gnu.org; Tue, 11 Aug 2009 08:55:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaqtA-0001Gz-De
	for Grub-devel@gnu.org; Tue, 11 Aug 2009 08:55:44 -0400
Received: from [199.232.76.173] (port=40697 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Maqt9-0001Go-7Z
	for Grub-devel@gnu.org; Tue, 11 Aug 2009 08:55:39 -0400
Received: from mail-pz0-f197.google.com ([209.85.222.197]:65138)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1Maqt8-00012J-Na
	for Grub-devel@gnu.org; Tue, 11 Aug 2009 08:55:38 -0400
Received: by pzk35 with SMTP id 35so3717594pzk.24
	for <Grub-devel@gnu.org>; Tue, 11 Aug 2009 05:55:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=crb9MoZudiTWWS2XfbwrhhKNE/VghJIKbvwSExJhf5Q=;
	b=M0QHFXzhvjkjqgSfIE8KG9e+WAtQDDIiS+j0OlZ+dSZmkvyP3Xu8QXWLS4OPE0jo5h
	KE1UBJzn05IIo5UDVvn5IjE6hPz1WusVyqxJ42CRPq8QfXOlbrauedEAdHrdi9t/bokr
	KIWKeTWkmRh131wDlY49iducSotIavDtj4LTo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=r/kpWwOYVZj9OA2rjIpZpGtVmaOPNIdPtJBQc4BdJmBj+t7+p/wldmzAdKIKgudAHZ
	XTHZba5hpDaiJLpX2xl6Ogfxupri68uFQtnZvqzAUvmpJcvyO0pw1g/H526lwPkwbpSP
	puEx9F3MSx5onE5ss+rzl9kSlkWKjS3ttPTc0=
MIME-Version: 1.0
Received: by 10.114.181.2 with SMTP id d2mr8409812waf.40.1249995336655; Tue, 
	11 Aug 2009 05:55:36 -0700 (PDT)
Date: Tue, 11 Aug 2009 18:25:36 +0530
Message-ID: <5277f7fa0908110555q63df081dj27e01b7b9173e450@mail.gmail.com>
From: "J.Bakshi" <bakshi12@gmail.com>
To: Grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: what is equivalent grub2 entry of this grub-legacy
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
X-List-Received-Date: Tue, 11 Aug 2009 12:55:46 -0000

Hello list,

I am trying to convert one grub-legacy entry to grub2.

The legacy is

```````````````````````````````````
title     Console (Boots to the shell)\n Normal vga, verbose kernel
messages, and\n no automatic graphical environment.
kernel /pmagic/bzImage noapic load_ramdisk=1 prompt_ramdisk=0 rw
vga=normal sleep=10 consoleboot keymap=us
initrd /pmagic/initramfs
map --unmap=0:0xff

title
pause

title     Help\n Displays help texts.
terminal console
cat /boot/grub/message.txt
pause
clear
cat /boot/grub/message2.txt
pause
clear
cat /boot/grub/message3.txt
pause
configfile /boot/grub/grub4dos.lst
````````````````````````````

And the grub2 entry I have made for this is

````````````````````````````````````````````
menuentry "Console (Boots to the shell)\n Normal vga, verbose linux
messages, and\n no automatic graphical environment."
{
set root=(hd0,2)
linux /pmagic/bzImage noapic load_ramdisk=1 prompt_ramdisk=0 rw
vga=normal sleep=10 consoleboot keymap=us
initrd /pmagic/initramfs
drivemap --unmap=0:0xff
}

menuentry "Help\n Displays help texts."
{
set root=(hd0,2)
terminal console
cat /pmagic/message.txt
pause
clear
cat /pmagic/message2.txt
pause
clear
cat /pmagic/message3.txt
pause
}
```````````````````````````
Problem is Grub2 reports error on pause and "terminal console" as well
as "drivemap --unmap=0:0xff". What is the usage of "terminal console"
and "drivemap --unmap=0:0xff" ?
Is there any eqivalent of pause command in grub2 ?
Please enlighten me.
Thanks


