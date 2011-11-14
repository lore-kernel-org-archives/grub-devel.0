Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RPxo8-0000nf-9D
	for mharc-grub-devel@gnu.org; Mon, 14 Nov 2011 09:46:48 -0500
Received: from eggs.gnu.org ([140.186.70.92]:36306)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RPxo6-0000nZ-93
	for grub-devel@gnu.org; Mon, 14 Nov 2011 09:46:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RPxo5-0002Ie-90
	for grub-devel@gnu.org; Mon, 14 Nov 2011 09:46:46 -0500
Received: from mail-fx0-f41.google.com ([209.85.161.41]:56237)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jeff.chua.linux@gmail.com>) id 1RPxo5-0002IQ-3K
	for grub-devel@gnu.org; Mon, 14 Nov 2011 09:46:45 -0500
Received: by faas10 with SMTP id s10so3354281faa.0
	for <grub-devel@gnu.org>; Mon, 14 Nov 2011 06:46:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=FXr9bBBMJurntx+8j05QVlof//jK7YLsP5f0wXrVmt4=;
	b=Q28NSrOjC6s8cGB355r4c3eINhg8kybUwmxl9gIRdT/w/7tulvbp/XL5BTFlYsFabd
	u6/sMk608sCwp3Kr7YwQ55ZKxW9drzTvrY+IhpEC5ROGsGny6Z7yybJHUx1cbHKb3wSI
	IlOA1VAu/GKy4PsNIiDODtvlMBlPw9aY+RP3Q=
MIME-Version: 1.0
Received: by 10.182.49.1 with SMTP id q1mr4996490obn.48.1321282003434; Mon, 14
	Nov 2011 06:46:43 -0800 (PST)
Received: by 10.182.187.66 with HTTP; Mon, 14 Nov 2011 06:46:43 -0800 (PST)
Date: Mon, 14 Nov 2011 22:46:43 +0800
Message-ID: <CAAJw_Zuq-2J1H8FoFsKQm2DhX-s2eq-pYuoJxoOCecxmJs_Tgg@mail.gmail.com>
Subject: boot/i386/pc/startup_raw.S:115: Error: attempt to move .org backwards
From: Jeff Chua <jeff.chua.linux@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.41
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
X-List-Received-Date: Mon, 14 Nov 2011 14:46:47 -0000

I'm getting this error trying to compile grub2 from bzr. The bzr pull
prior to Nov 11 compiled ok.

System config:

64-bit Linux 3.2.0-rc1 (with COMMAND_LINE_SIZE set to 392 for Linux)
glibc 2.14.90
gcc 4.4.7 20110902 (prerelease)



gcc -DHAVE_CONFIG_H -I. -I..  -Wall -W -I../include -I../include
-DGRUB_MACHINE_PCBIOS=1 -DGRUB_MACHINE=I386_PC -m32
-DGRUB_FILE=\"boot/i386/pc/startup_raw.S\" -I. -I. -I.. -I..
-I../include -I../include     -g -m32 -DASM_FILE=1     -MT
boot/i386/pc/lzma_decompress_image-startup_raw.o -MD -MP -MF
boot/i386/pc/.deps-core/lzma_decompress_image-startup_raw.Tpo -c -o
boot/i386/pc/lzma_decompress_image-startup_raw.o `test -f
'boot/i386/pc/startup_raw.S' || echo './'`boot/i386/pc/startup_raw.S
reed_solomon.c: Assembler messages:
reed_solomon.c:761: Warning: ignoring changed section attributes for .text
boot/i386/pc/startup_raw.S:115: Error: attempt to move .org backwards
make[3]: *** [boot/i386/pc/lzma_decompress_image-startup_raw.o] Error 1
make[3]: Leaving directory `/v6/src2/grub2/grub/grub-core'
make[2]: *** [all] Error 2
make[2]: Leaving directory `/v6/src2/grub2/grub/grub-core'
make[1]: *** [all-recursive] Error 1
make[1]: Leaving directory `/v6/src2/grub2/grub'
make: *** [all] Error 2


Thanks,
Jeff

