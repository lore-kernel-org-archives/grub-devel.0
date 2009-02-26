Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LceDf-0007e3-94
	for mharc-grub-devel@gnu.org; Thu, 26 Feb 2009 06:15:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LceDc-0007bw-FP
	for grub-devel@gnu.org; Thu, 26 Feb 2009 06:15:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LceDa-0007ar-Ho
	for grub-devel@gnu.org; Thu, 26 Feb 2009 06:15:55 -0500
Received: from [199.232.76.173] (port=37659 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LceDa-0007aT-7x
	for grub-devel@gnu.org; Thu, 26 Feb 2009 06:15:54 -0500
Received: from wf-out-1314.google.com ([209.85.200.172]:39023)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bique.alexandre@gmail.com>) id 1LceDZ-0007jp-Vc
	for grub-devel@gnu.org; Thu, 26 Feb 2009 06:15:54 -0500
Received: by wf-out-1314.google.com with SMTP id 28so550325wfc.24
	for <grub-devel@gnu.org>; Thu, 26 Feb 2009 03:15:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=I37M9k7oKs3Rl1iDa3S3krL4YgPTRS/sqrehdoSg9+c=;
	b=dcY8Ad4oIiMo8jWFpcBJFvd8lQG9KSKQNseT/YeHhLtDf18RFqcOz5KMs53MkpAf5p
	8lwGY5+1OxiHV0KJbuuth6aRh0/aZjh/vUur/5kE4NNRPEB3bPjdDMjpnvLnQHeUeVz7
	n7esCJf0rMKttqgSXzsy161RYzAnw9w+dIfB0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=Ebo/+NeWQ/96VA0aw0aQ6Qy9oSsC7X5o+GVfnjsYc7uFRr3+ZMZZEs1/CEnmbQSeec
	H61Tqg5+InLzwuzVhchInmtRcvK6s4pf6WavbUW2AYmyMXYUR8Y6FgWMTQzhJ+12CSXP
	w4C+EDr6cNT9opK1VN4pSYV7W9k41c8vWWoVU=
MIME-Version: 1.0
Received: by 10.142.157.6 with SMTP id f6mr613723wfe.248.1235646951637; Thu, 
	26 Feb 2009 03:15:51 -0800 (PST)
Date: Thu, 26 Feb 2009 11:15:51 +0000
Message-ID: <5d3bb3090902260315n30ef082epd4321488c5c245cd@mail.gmail.com>
From: Alexandre Bique <bique.alexandre@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Building grub2 for windows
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
X-List-Received-Date: Thu, 26 Feb 2009 11:15:56 -0000

Hi,

I am trying to build grub2-svn for windows by using mingw32 or cygwin
but it fails to generate valid windows executables (grub-setup,
grub-mkimage, etc...).

My configure line:
./configure --prefix $HOME/grub-install

using mingw32, msys, gcc 3.4.5 (mingw-vista special r3), binutils 2.19.1

I also tried with cygwin, gcc 3.4.4, binutils 2.18.50.20080625.

So is it possible to build grub2-svn for windows ? If yes, is it
possible to build it on linux using mingw32 ? What the configure line
should looks like ?

Thank you very much.

-- 
Alexandre Bique


