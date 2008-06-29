Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KD1O2-0000kO-7u
	for mharc-grub-devel@gnu.org; Sun, 29 Jun 2008 14:12:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KD1O0-0000jF-Iu
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:12:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KD1Nz-0000i2-12
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:12:28 -0400
Received: from [199.232.76.173] (port=50012 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KD1Ny-0000hs-TP
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:12:26 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:50155)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KD1Ns-0007w1-W7
	for grub-devel@gnu.org; Sun, 29 Jun 2008 14:12:26 -0400
Received: from fz (e180035071.adsl.alicedsl.de [85.180.35.71])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KD1Nh0g7H-0006HO; Sun, 29 Jun 2008 20:12:09 +0200
Message-ID: <889404A5CBB14C15B464EDBB1AE338A8@fz>
From: "Felix Zielcke" <fzielcke@z-51.de>
To: <grub-devel@gnu.org>
Date: Sun, 29 Jun 2008 20:11:56 +0200
MIME-Version: 1.0
Content-Type: multipart/mixed;
	boundary="----=_NextPart_000_0045_01C8DA24.61481190"
X-Priority: 3
X-MSMail-Priority: Normal
Importance: Normal
X-Mailer: Microsoft Windows Live Mail 12.0.1606
X-MimeOLE: Produced By Microsoft MimeOLE V12.0.1606
X-Provags-ID: V01U2FsdGVkX1+nSYb/vGwT1jVJson9HxQnI/C1qC/iwB91SL+
	GCDpHCdv9HfrzNm21px8K2KFI7O9jW5ogTBoTUxYnQoH9SBi39
	b3MaRO2cZeWtJlAu4W9I9yLepC3DKXs
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: grub-probe detects ext4 wronly as ext2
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
X-List-Received-Date: Sun, 29 Jun 2008 18:12:28 -0000

Dies ist eine mehrteilige Nachricht im MIME-Format.

------=_NextPart_000_0045_01C8DA24.61481190
Content-Type: text/plain;
	format=flowed;
	charset="iso-8859-1";
	reply-type=original
Content-Transfer-Encoding: 7bit

Hello,

I reported this already on Debian as #488235

grub-probe -t fs shows ext2 for a filesystem created with e2fsprogs 1.41WIP 
from Debian experimental
with extent and flex_bg
I didn't get grub-probe working with the loopback device even though I added 
it to device.map it still complained.
The attached image is a 10 mb ext4 made with mkfs.ext4 without any special 
options just the extent and flex_bg features enabled by mke2fs.conf
If I make that on a 100 MB Disk in VMware grub-probe -t fs shows ext2 so I 
think it shouldn't be different on that 10 MB file 

------=_NextPart_000_0045_01C8DA24.61481190
Content-Type: application/octet-stream;
	name="ext4.img.bz2"
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
	filename="ext4.img.bz2"

QlpoOTFBWSZTWdPbjGAAADv/////////////////////////////////////////////4Ai/B9PA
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
fV4C7kinChIae3GMAA==

------=_NextPart_000_0045_01C8DA24.61481190--



