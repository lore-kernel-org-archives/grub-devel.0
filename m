Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N3WRi-0006D7-P2
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2009 10:57:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N3WRg-0006CZ-7R
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:57:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N3WRb-0006Bc-Ea
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:57:47 -0400
Received: from [199.232.76.173] (port=41685 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N3WRb-0006BX-87
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:57:43 -0400
Received: from mail-bw0-f215.google.com ([209.85.218.215]:45654)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bakshi12@gmail.com>) id 1N3WRa-00029N-Li
	for grub-devel@gnu.org; Thu, 29 Oct 2009 10:57:42 -0400
Received: by bwz7 with SMTP id 7so2439006bwz.26
	for <grub-devel@gnu.org>; Thu, 29 Oct 2009 07:57:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=ChwgocXkilfTdtexmbiSJeE6753GdbTrJ/wCLmsyIXg=;
	b=cCLpeLH22aROUrDqwhcp8bF4MBQ79+ZN62DfuRa8FAU3rOg11oi9AYgQFw/7RyGA/R
	ATAcDEY2LDgwy0HRiJQXRYp7vv7gDhmcj8PcIUHV1Dtq6KrM+5JcLWAVq5c+ixW3bMXs
	n+QKmyZg0WIP5jamINAJIeUZ5absc2D2A9WA0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=WuhxLShinmIr4zd/coPSeZdFfCmzCNoiKx49ewZIrE2yxn//x0LQG+N6qsjtMzaGnb
	+ThQUpHuFNhZ/S20xQ3VVdpSkPbiIxLA6OxFVo/KwuUXBo6T+J7nDvILMBrlMgWFYPJ7
	6K18Cu6HJNGoArvwAfxvbrOebbd28OEsqof1Y=
Received: by 10.204.48.212 with SMTP id s20mr105215bkf.101.1256828260271;
	Thu, 29 Oct 2009 07:57:40 -0700 (PDT)
Received: from shiva.selfip.org ([115.187.38.58])
	by mx.google.com with ESMTPS id p9sm4247017fkb.0.2009.10.29.07.57.36
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 29 Oct 2009 07:57:39 -0700 (PDT)
Date: Thu, 29 Oct 2009 20:20:00 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091029202000.61a00e31@shiva.selfip.org>
X-Mailer: Claws Mail 3.7.3 (GTK+ 2.18.2; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: success booting hdt.c32 module with memdisk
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
X-List-Received-Date: Thu, 29 Oct 2009 14:57:48 -0000

Hello list,

Finally I got success booting hdt.c32 module ( hdt = hardware detection tool) with the latest floppy image released by hdt team. hdt.c32 is a syslinux module. As per their suggestion the following config works for me from usb stick.

menuentry HDT {
linux16 /memdisk
initrd16 /<hdt_floppy_image>
}

Though it would be nice to see grub's power to directly load syslinux module like this one :-)

HDT is really a must to have collection in the tool collection. It does not need to load an OS to collect info of your H/W. you can know more from  http://syslinux.zytor.com/wiki/index.php/Hdt_(Hardware_Detection_Tool)

cheers 


