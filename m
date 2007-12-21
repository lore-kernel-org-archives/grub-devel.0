Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J5mwr-0006mG-En
	for mharc-grub-devel@gnu.org; Fri, 21 Dec 2007 13:50:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J5mwp-0006iW-Jb
	for grub-devel@gnu.org; Fri, 21 Dec 2007 13:50:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J5mwo-0006gE-Pj
	for grub-devel@gnu.org; Fri, 21 Dec 2007 13:50:15 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J5mwo-0006fl-Ib
	for grub-devel@gnu.org; Fri, 21 Dec 2007 13:50:14 -0500
Received: from rv-out-0910.google.com ([209.85.198.191])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1J5mwo-00037J-5t
	for grub-devel@gnu.org; Fri, 21 Dec 2007 13:50:14 -0500
Received: by rv-out-0910.google.com with SMTP id c27so571317rvf.6
	for <grub-devel@gnu.org>; Fri, 21 Dec 2007 10:50:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=NaDqnRtAyt/gJYZh7Rj3KRZyjigWDdUmV9KpMVTcikg=;
	b=paFdZM2ETQdJnnAMmncvaIwxOu7gxZ9Xl/c2TB/qBPvUfy2OUZPa6krLnNTamX2lb0M438oaWLLv6TrfsGwPsOl8nsm1BiznY3Wocl0fWq3FmVDCXUg9dGlfirzqdjXCWn0H5n98vImF70TucHWvCPXdlviQ+RxL31JK4Bwf8GE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Gf2voizzFMTFwrNJcdb8Ryd4RbuX4UEcTujSQzIrggDw9wGag/6RFsc4ejEUFG7cL05yUSbEu2YQSVb33na0E9AVxiZVjMo/XscZyJLmuNoj0LD0JajgsRt+JCLWTP/w7IO/rXX7lhF16/pvv4TXNYvUITjsEaR6KTuYMK1fiVc=
Received: by 10.140.134.15 with SMTP id h15mr963154rvd.48.1198263011448;
	Fri, 21 Dec 2007 10:50:11 -0800 (PST)
Received: by 10.141.82.5 with HTTP; Fri, 21 Dec 2007 10:50:11 -0800 (PST)
Message-ID: <ca0f59980712211050i1651eb20k52a219b333e94f4d@mail.gmail.com>
Date: Sat, 22 Dec 2007 02:50:11 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Creating grub/grub2/grldr.mbr bootrom with makerom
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
X-List-Received-Date: Fri, 21 Dec 2007 18:50:16 -0000

makerom is a new tool in the GRUB Utilities project. It can be used to
create bootrom image using grub legacy, grub2 and grldr.mbr.

grub legacy/grub4dos:
makerom rom_xxx.img stage2 grub.bin

grub2:
makerom rom_xxx.img core.img grub2.bin

grldr.mbr:
makerom -s 0 rom_xxx.img grldr.mbr grldr.bin

rom_xxx.img stands for one of the following files:

rom_isa.img: Header for ISA bootrom
rom_pci.img: Header for PCI bootrom
rom_zisa.img: Header for ISA bootrom, support lzma decompression
rom_zpci.img: Header for PCI bootrom, support lzma decompression

To enable lzma, you should use option -z, and choose one of the
headers that supports lzma:

makerom -z rom_zisa.img stage2 grub.bin

As bootrom has 64K size limit, for image larger than 64K, you must use
compression. For example, the uncompressed stage2 for grub 0.97 is
98K, after compression, image reduced to about 50K.

Also note that compression is performed by external lzma program, you
need to install the lzma package before using the compression
function.

To test the bootrom in qemu:

qemu -option-rom grub.bin ...

Other options supported by makerom:

-m message
The message to display.

-t timeout
Timeout in seconds, default value is 2.

-k key
Hot key, default value SPACE.

-d edx
The value of %edx registry, default value 0.

-s skip
Number of bytes to skip at the beginning of input file, default value
512, which is correct for stage2 and core.img. For grldr.mbr, you
should set this value to 0.

-z
Use lzma to compress input file.

-p parm
Extra options for lzma, it can be used to adjust compression ratio.
The program to invoke is lzma in windows, and lzma_alone in Linux. The
default command line is:

lzma_alone e -si -so

-v
Show verbose information.

You can download source code and windows binaries at:

http://download.gna.org/grubutil/

-- 
Bean


