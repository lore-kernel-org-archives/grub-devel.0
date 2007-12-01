Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IyU0Z-0005EV-Qu
	for mharc-grub-devel@gnu.org; Sat, 01 Dec 2007 10:11:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IyU0X-00059Y-PD
	for grub-devel@gnu.org; Sat, 01 Dec 2007 10:11:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IyU0W-00057C-Rn
	for grub-devel@gnu.org; Sat, 01 Dec 2007 10:11:53 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IyU0W-00056x-K3
	for grub-devel@gnu.org; Sat, 01 Dec 2007 10:11:52 -0500
Received: from py-out-1112.google.com ([64.233.166.180])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1IyU0W-0003yy-7Q
	for grub-devel@gnu.org; Sat, 01 Dec 2007 10:11:52 -0500
Received: by py-out-1112.google.com with SMTP id a73so5560123pye
	for <grub-devel@gnu.org>; Sat, 01 Dec 2007 07:11:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type;
	bh=G7VVr+1yuvbb15QCseZTWrV1GjRjx/VbC5gBvozEbQ4=;
	b=Oe+CWHwasCcOojgJQ8K1Me+D4BuIojMuQrca9b63uXoFOvXZStfWAKcNLe12qQF/e5Z1D74y3RNr5frE4xP9MDMttWje49MhXroBejWkFVO3U2GVmGK4qy7fhQxV+uCF3pfEQVyrFDxyNPNTvOI3pheiVTVzvnz53La31tOiGFA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=received:message-id:date:from:to:subject:mime-version:content-type;
	b=a0YHI8OhthLleA1K6Ec0giMXuMpOQAM8Go92j+fepLLSwRANf4RQ6Ulxa079a+IMvfx+TMYn+xRt0Iop48ptyUHPBZgZtoemyZ72tT37bgOCjvZdtlImQ+tHzC6hj6LDmsTgDNXF1b77hrT1RkWeLbMmp4lriB6mupk+EaMTmGc=
Received: by 10.35.98.3 with SMTP id a3mr1029988pym.1196521911612;
	Sat, 01 Dec 2007 07:11:51 -0800 (PST)
Received: by 10.35.48.5 with HTTP; Sat, 1 Dec 2007 07:11:51 -0800 (PST)
Message-ID: <ca0f59980712010711s68a0ef3csd3eb4fd14edf2062@mail.gmail.com>
Date: Sat, 1 Dec 2007 23:11:51 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: multipart/mixed; 
	boundary="----=_Part_4794_1718639.1196521911607"
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Chainloading ntldr and grldr from grub2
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
X-List-Received-Date: Sat, 01 Dec 2007 15:11:54 -0000

------=_Part_4794_1718639.1196521911607
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi,

The idea actually comes from my previous post about converting
core.img to linux kernel format. Instead of combining the header and
the image, we can make the header separate, and load the image as
initrd. This method can be used to load system images like ntldr and
grldr. For example, to chainload ntldr from grub2:

linux loadbin.bin
initrd ntldr

This method is not limited to grub2, it can also be used in boot
loaders which support the linux kernel format, such as
syslinux/lilo/grub.

To compile loadbin.bin, use the following commands:

gcc -nostdlib -DLOADBIN -Wl,-N -o lnxhdr lnxhdr.S
objcopy -O binary lnxhdr lnxhdr.bin

-- 
Bean

------=_Part_4794_1718639.1196521911607
Content-Type: application/zip; name=loadbin.zip
Content-Transfer-Encoding: base64
X-Attachment-Id: f_f9oa6ibn0
Content-Disposition: attachment; filename=loadbin.zip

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
------=_Part_4794_1718639.1196521911607--


