Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NfQiu-0008Mn-LG
	for mharc-grub-devel@gnu.org; Wed, 10 Feb 2010 23:32:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NfQis-0008Ly-Tk
	for grub-devel@gnu.org; Wed, 10 Feb 2010 23:32:14 -0500
Received: from [199.232.76.173] (port=41140 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NfQis-0008Ll-AZ
	for grub-devel@gnu.org; Wed, 10 Feb 2010 23:32:14 -0500
Received: from Debian-exim by monty-python.gnu.org with spam-scanned (Exim
	4.60) (envelope-from <baishuwei@gmail.com>) id 1NfQir-0004qy-LV
	for grub-devel@gnu.org; Wed, 10 Feb 2010 23:32:14 -0500
Received: from mail-px0-f204.google.com ([209.85.216.204]:43464)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <baishuwei@gmail.com>)
	id 1NfQir-0004qk-Bx; Wed, 10 Feb 2010 23:32:13 -0500
Received: by pxi42 with SMTP id 42so573138pxi.5
	for <multiple recipients>; Wed, 10 Feb 2010 20:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type;
	bh=2kyyCBvPtEhQMWRGrPSstA3747Neog+UI2mBJX6SeXQ=;
	b=qSOrKbvOO714RerbcaluZ8531nS+TLR0/kkDdJKWykTrOk5V/hX7n+/9MicitqfoLN
	qbP4QYF+BJ0Zi6Ax5PT+arnDvNrW9Xze+U7xkqhf0Oswa43HW8v/5qwU65fIhrvZDthI
	7Apq3yITPFoMcBVZNQR6uotN6l+LdCY8BnUAE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	b=S7zzezTkBiFBFwqMkZHhRc4Q4cXgtx/gk/f+zw7rK/dUQwyq453MUYKNduBSBlSQW9
	WwmBIhfb4/dQ52a/9rwB83gxyRl5a33aeJViPcecG4/veFJlsPEIDAs6jWSqF6YYBA7l
	sNGzbckn2MF73ryW7KJWFM4g/375ON+c0iDRk=
MIME-Version: 1.0
Received: by 10.140.180.5 with SMTP id c5mr779782rvf.270.1265862731738; Wed, 
	10 Feb 2010 20:32:11 -0800 (PST)
Date: Thu, 11 Feb 2010 12:32:11 +0800
Message-ID: <f3566d61002102032h1c382363v75d584229aec6304@mail.gmail.com>
From: Bai Shuwei <baishuwei@gmail.com>
To: grub-devel@gnu.org, help-grub@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
Subject: how to boot the host system from the USB disk
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 11 Feb 2010 04:32:15 -0000

Hi, All:

    I intall the grub on my usb-disk. I add the configure information
to the memu.list file located in the usb disk. The hard-disk system
can be booted by USB disk. But if i remove the grub installed on the
hardisk, The usb-disk cannot boot the host system. I use the bellow
command to remove the grub
   # dd if=/dev/zero of=/dev/sda bs=446 count=1

 and my menu.list file content is showed bellow

title           Debian GNU/Linux, kernel 2.6.26-2-686
root            (cd)
kernel          /boot/vmlinuz-2.6.26-2-686 root=/dev/hdc ro quiet
initrd          /boot/initrd.img-2.6.26-2-686

title           Debian GNU/Linux, kernel 2.6.26-2-amd64 (single-user mode)
root            (hd0,0)
kernel          /boot/vmlinuz-2.6.26-2-amd64 root=/dev/sda1 ro single
initrd          /boot/initrd.img-2.6.26-2-amd64


   I think my menu.list file is wrong, can somebody can give me idea?
Thanks all!

Best Regards

Bai Shuwei

-- 
Love other people, as same as love yourself!
Don't think all the time, do it by your hands!

E-Mail: baishuwei@gmail.com


