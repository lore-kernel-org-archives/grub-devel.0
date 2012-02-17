Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RyWV1-0003j2-8w
	for mharc-grub-devel@gnu.org; Fri, 17 Feb 2012 17:41:55 -0500
Received: from eggs.gnu.org ([140.186.70.92]:47557)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1RyWUy-0003gz-FP
	for grub-devel@gnu.org; Fri, 17 Feb 2012 17:41:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1RyWUx-0007Iz-2u
	for grub-devel@gnu.org; Fri, 17 Feb 2012 17:41:52 -0500
Received: from nm24-vm0.bullet.mail.ne1.yahoo.com ([98.138.90.34]:24417)
	by eggs.gnu.org with smtp (Exim 4.71)
	(envelope-from <gus_zernial@yahoo.com>) id 1RyWUw-0007I6-IG
	for grub-devel@gnu.org; Fri, 17 Feb 2012 17:41:50 -0500
Received: from [98.138.90.51] by nm24.bullet.mail.ne1.yahoo.com with NNFMP;
	17 Feb 2012 22:41:47 -0000
Received: from [98.138.89.232] by tm4.bullet.mail.ne1.yahoo.com with NNFMP;
	17 Feb 2012 22:41:47 -0000
Received: from [127.0.0.1] by omp1047.mail.ne1.yahoo.com with NNFMP;
	17 Feb 2012 22:41:47 -0000
X-Yahoo-Newman-Property: ymail-3
X-Yahoo-Newman-Id: 798712.20502.bm@omp1047.mail.ne1.yahoo.com
Received: (qmail 91478 invoked by uid 60001); 17 Feb 2012 22:41:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yahoo.com; s=s1024;
	t=1329518507; bh=j293eicgu9nyzpT75LV3+feh/EkZKQrY5lGIOkvuQUk=;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type;
	b=TcXoRwSKM+TEkqpVLVBC9/L2isvtLab36tQFwAv0aT9trZhdl3IQBnXeCJfwhrijuUQqwiqhBFGoijzjf/Km1jQyarEIRBGbQcN19wukXry7QjiIqNPeM+7hdIy8qMUq9reBFrKnEbHVfpghMNBEmEpJz0CW717HbzWqjsRhCfo=
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=s1024; d=yahoo.com;
	h=X-YMail-OSG:Received:X-Mailer:Message-ID:Date:From:Reply-To:Subject:To:MIME-Version:Content-Type;
	b=4FQjFQIUpCllouQFC9R0D4fIS83l1C4BPmzfhhySTjE2zASauj8+2uyHETaG1zHCkYimaoZ3rgdWb82799Uk7cz3p9bHQthAXrHUVjLSRjAY5Duii2ybSOxWNRbnlGLHnLNWTLFd5BvvjQz1k4OxKUi2kqL2qGz4ASa6KLoeVnM=;
X-YMail-OSG: nO._lFgVM1k5BU2i9GF3zX9Bymu66lZjbOBYBJ.g2jyfJxM
	AHmotHodGmMGsbcX9ioAFYk0avEJPFWkzW.eH8ur_LwKgMHoR7TZggekH5Me
	4RLUcobnNnxACzBnFttXA3Fr8ToNAVDa5hK7ojh.RiZ7qjpJPRam3WYleEF0
	ScmaZ4D4bksJsB8fAMRgEpG8ovEWzDsQqnQmF.cd2topRQPfSaBqH0XgQVlB
	Kh5Dl7IqXfB0ABZxI2UZ362garmWzkikwyFM6gE.ZRqyPd5zUCOwX9Ckx_gI
	FChQwXOv.2BxWxEEPxAK0IoeWT7ekrhzrN7ZQjPocUwhefbgDBroMt1ENL_M
	u7MP53WMb4WvToFQG3.43obP2bepUuUyNmitrPKSJaRbdrYJNoJIkB74GLyT
	P9CZdUrit89sa_JApeXIBeC6HTdTmH.tR1xM7oAXDOsj0t5jjlsuo9CT6qEh
	eUXGdlVg_
Received: from [207.204.243.82] by web125701.mail.ne1.yahoo.com via HTTP;
	Fri, 17 Feb 2012 14:41:47 PST
X-Mailer: YahooMailWebService/0.8.116.338427
Message-ID: <1329518507.85889.YahooMailNeo@web125701.mail.ne1.yahoo.com>
Date: Fri, 17 Feb 2012 14:41:47 -0800 (PST)
From: Gus Zernial <gus_zernial@yahoo.com>
Subject: Grub 2 Problem with SSD
To: "grub-devel@gnu.org" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 98.138.90.34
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
X-List-Received-Date: Fri, 17 Feb 2012 22:41:53 -0000

I have a Kubuntu 11.10 on an amd64 system with kernel 3.0.0-16-generic. My grub version is 1.99-12ubuntu5. My root and boot directories were on an OCZ-AGILITY2 SATA II SSD, and /home was and is on conventional SATA hard disks. All was well for several months, untile I suddenly started getting Grub error: out of disk, no boot, drops into grub rescue>.

I tried various things to no avail, then installed a conventional SATA hard disk and dd'd the root partition to it. It would not boot to the new root disk either, giving GRUB error: "ELF header smaller than expected, thereafter dropping again into grub rescue>. So, as root, I then did apt-get update; then apt-get purge grub-common grub-gfxpayload-lists grub-pc grub-pc-bin grub2 grub2-common; then reinstalled grub2 including it's dependencies. At that point and since, I can successfully boot from the conventional SATA hard disk.

My SSD remained as it had been prior to dd'ing it to the conventional SATA hard disk. Hoping to resuscitate it, I hooked it back up again and repeated the apt-get purge and install process that had worked on the conventional SATA hard disk. No dice - when trying to boot from the SSD I'm back to the original Grub error: out of disk, no boot, drops into grub rescue>.

Is there a way to cure the grub2 out of disk error re-establish grub2 booting from the SSD?

Thanks, Gus

