Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IKkSV-0006NX-Le
	for mharc-grub-devel@gnu.org; Mon, 13 Aug 2007 20:40:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IKkSU-0006LM-1h
	for grub-devel@gnu.org; Mon, 13 Aug 2007 20:40:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IKkST-0006KT-Jg
	for grub-devel@gnu.org; Mon, 13 Aug 2007 20:40:29 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IKkST-0006KP-GR
	for grub-devel@gnu.org; Mon, 13 Aug 2007 20:40:29 -0400
Received: from fk-out-0910.google.com ([209.85.128.190])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alex.roman@gmail.com>) id 1IKkST-0000UR-4u
	for grub-devel@gnu.org; Mon, 13 Aug 2007 20:40:29 -0400
Received: by fk-out-0910.google.com with SMTP id 19so1539042fkr
	for <grub-devel@gnu.org>; Mon, 13 Aug 2007 17:40:28 -0700 (PDT)
DKIM-Signature: a=rsa-sha1; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=OB5euUMs3U13klqZZFqZRvlcxra7O54Om0P0JgwApg84DfBQ5x6BdR1Ll2ThBwayUVh/VXK4MXp/AH9Hlcdoib2e57uI11SJ8Vt77bHp6vRSLL3l6tbp51nFS9AGHDI1yOJrSA+nuU8RLBESSzE7PoUyAbRGFjT3MHrR4AVpnuU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=LUitGcxmLGMT0UalgpHKc8TKQHcpbX5rW067Ttlpsv0AaItgX75iHMV9yxqGy/+M/0EKe2m1HWrKEdK0p5/EUFjoQLv2TyvVrOqcQ06WTkdFB/5RxuTdfTGFz4plMHxvwIktm+TUfrZdR7/VBbE+9mNdRG2VGFDZtaACE3lvpyg=
Received: by 10.86.3.2 with SMTP id 2mr5141740fgc.1187052027997;
	Mon, 13 Aug 2007 17:40:27 -0700 (PDT)
Received: by 10.86.91.3 with HTTP; Mon, 13 Aug 2007 17:40:27 -0700 (PDT)
Message-ID: <8c0c43de0708131740j60a74092q436f5e73a7ea91a9@mail.gmail.com>
Date: Mon, 13 Aug 2007 20:40:27 -0400
From: "Alex Roman" <alex.roman@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8c0c43de0708120914i6e759dbar83f286e826f02a48@mail.gmail.com>
	<87bqdb5o4s.fsf@xs4all.nl>
	<8c0c43de0708131144y7bc5c627m16811695945a1818@mail.gmail.com>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: Using GRUB2 for booting from CD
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
X-List-Received-Date: Tue, 14 Aug 2007 00:40:30 -0000

OK, I've done the following in grub-emu...

I have a map file that looks like this:
(fd0) floppy.img
(cd0) grub2-iso.iso

grub2-iso.iso is an iso I generate using genisoimage (mkisofs). I can
mount it just fine.

floppy.img is a floppy image I generate... It contains grub, basically
and a few modules.

I run grub-emu -d grub2 -m mapfile -r fd0

grub2 is my build directory.

I tried ls (cd0)/ but that did not work. The iso9660_mount function is
saying that it couldn't read the superblock.

Then I saw on your (Marco) blog about the loopback command. So I tried
it as follows:

loopback cd1 (host)/path/to/grub2-iso.iso

Now, ls (cd1)/ goes a bit further, it can read the superblock, but it
says it couldn't find the magic "CD001". I printed the data it reads
from the ISO and it's all 0's...


Am I doing anything wrong from what you can see here? I'd like to know
if it's something I'm doing wrong in my procedure or in my code...



Thanks!

-- 
Alex Roman <alex.roman@gmail.com>


