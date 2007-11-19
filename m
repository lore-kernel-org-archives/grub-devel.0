Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Iu8Bx-0004I7-4t
	for mharc-grub-devel@gnu.org; Mon, 19 Nov 2007 10:05:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Iu8Bv-0004Hu-Ua
	for grub-devel@gnu.org; Mon, 19 Nov 2007 10:05:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Iu8Bv-0004Hi-DM
	for grub-devel@gnu.org; Mon, 19 Nov 2007 10:05:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Iu8Bv-0004Hf-An
	for grub-devel@gnu.org; Mon, 19 Nov 2007 10:05:39 -0500
Received: from wr-out-0506.google.com ([64.233.184.224])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <urjaman@gmail.com>) id 1Iu8Bu-0002Hn-SW
	for grub-devel@gnu.org; Mon, 19 Nov 2007 10:05:39 -0500
Received: by wr-out-0506.google.com with SMTP id 37so672251wra
	for <grub-devel@gnu.org>; Mon, 19 Nov 2007 07:05:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	bh=5yYhQt7O88fqYumtG3b2NKcTtgikB/He5byOkkMymWE=;
	b=apD72yO/enniATZHYl5WqCmMFIo9FhlGdNRo84AHTi4pj/9le3h3BERH6sGiTmbiMxiMGr7G5WXyncDy9qoa0v7DfMyT74dMlcNBZLJGHsSl+ErTEquWL+uHee5niCMtI5vekiXQx49LYei2qA++mNM3ptBBuzdHThz6rVklhr8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=Ri8bF0wS15ggWpdaJ0DJN8bS/tQZ5wXOwPYNYhJ+pSbP1pXiqXE9UQdI4JAc+u2bfC51fp09t+vvfqv6ZGI+qMYF+0EiBHJjh6qH/nblTFFeUPHDTSOjI2mYTodeE1FUVCinnpZts34RgLCAe2ebA9ZKJ7SJP9dusaQdOYpxKRc=
Received: by 10.90.87.5 with SMTP id k5mr6916048agb.1195484732330;
	Mon, 19 Nov 2007 07:05:32 -0800 (PST)
Received: by 10.90.120.7 with HTTP; Mon, 19 Nov 2007 07:05:32 -0800 (PST)
Message-ID: <460f92b70711190705t6665188bs810f64bfa5e3186b@mail.gmail.com>
Date: Mon, 19 Nov 2007 17:05:32 +0200
From: UrJiZ <urjaman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6 (Google crawlbot)
Subject: ISA Option ROM booting capability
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
X-List-Received-Date: Mon, 19 Nov 2007 15:05:40 -0000

I thought that someone might like to test the ROM booting capability,
so I made a tarball of my grub2/romboot directory (stripped all
binaries). The file can be downloaded from
http://88.193.31.35:8080/urjaman/romboot.tar.gz (or if that server is
down then http://rapidshare.com/files/70800517/romboot.tar.gz.html ).
A short howto follows.

You will need:
- grub2 sources and all grub2 compilation requirements
- nasm
- romboot.tar.gz

For testing, the easiest way (for me atleast) is qemu. Bochs might work too.

first configure and build grub2 normally
then unpack the tarball to the grub2 folder, it will create a new
folder called romboot.
then:
cd romboot
<modify modules.lst if you like to>
<take a look at romgrub.asm, grub-mkrom (it's a shell script),
romchk.c if you like to>
./grub-mkrom
then you will (if all went ok) have core.img and romboot.bin in that
folder (for the first run it also compiles romchk)

Testing:
I've only tested using qemu and real hardware, so here it goes for qemu:
qemu -option-rom romgrub.bin <some file for a hard disk, even
/dev/null will work>
Be ready to press scroll lock when qemu comes up. (I've missed it a
few times...)

The real hardware part is (i think) too long to explain here, and it's
the same as with romos, so:
http://rayer.ic.cz/romos/romose.htm


-- 
urjaman


