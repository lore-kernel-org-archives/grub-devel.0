Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QuNWt-0006UO-A9
	for mharc-grub-devel@gnu.org; Fri, 19 Aug 2011 07:46:27 -0400
Received: from eggs.gnu.org ([140.186.70.92]:39298)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1QuNWr-0006UI-Bp
	for grub-devel@gnu.org; Fri, 19 Aug 2011 07:46:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1QuNWq-0003Nf-8i
	for grub-devel@gnu.org; Fri, 19 Aug 2011 07:46:25 -0400
Received: from mail-pz0-f44.google.com ([209.85.210.44]:41737)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bakshi12@gmail.com>) id 1QuNWq-0003NX-1K
	for grub-devel@gnu.org; Fri, 19 Aug 2011 07:46:24 -0400
Received: by pzk36 with SMTP id 36so5623568pzk.17
	for <grub-devel@gnu.org>; Fri, 19 Aug 2011 04:46:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=Ody5p/pP516VN25AjLFm7s07FAD5uWqbfJEfPHfqRtE=;
	b=aw214BkuuZ/pmQv48G6dN01wPfXQkti2L5VsQrykZFBpLeQkB24N/AER0w5RhX96u0
	wGTZTQhYIWPczQ9D7P5cUQ2fb5Lmi2VINsV6R4j043qZtdbG/Lq14fqfST9Rxaw33MYH
	VFcJrJSH6eH/DOWq5We9mAyVw5KFOFijVtxkc=
Received: by 10.142.11.6 with SMTP id 6mr412373wfk.72.1313754382003;
	Fri, 19 Aug 2011 04:46:22 -0700 (PDT)
Received: from shiva.selfip.org ([113.21.79.188])
	by mx.google.com with ESMTPS id p7sm2280606pbn.17.2011.08.19.04.46.18
	(version=TLSv1/SSLv3 cipher=OTHER);
	Fri, 19 Aug 2011 04:46:20 -0700 (PDT)
Date: Fri, 19 Aug 2011 17:16:10 +0530
From: "J. Bakshi" <bakshi12@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Subject: can grub boot isolinux.bin file ?
Message-ID: <20110819171610.77d53c2d@shiva.selfip.org>
X-Mailer: Claws Mail 3.7.9 (GTK+ 2.24.4; x86_64-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.210.44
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
X-List-Received-Date: Fri, 19 Aug 2011 11:46:26 -0000

Hello list,

I am trying to boot acronics true image .iso from grub. The .iso has inbuilt syslinux.
After mounting the .iso with loopback I get a folder called isolinux and within
that I get the following

boot.cat      isolinux.bin  kernel.dat    spl.lss
bootmsg.txt   isolinux.cfg  ramdisk.da

To call the syslinux , I have added the following in the grub.cfg

menuentry "Acronics" {
set isofile="/ATIBCD2010E.iso"
loopback loop $isofile
linux  (loop)/isolinux/isolinux.bin
}

But during boot it shows 

error: file not found

What may be the problem here ?

TIA

