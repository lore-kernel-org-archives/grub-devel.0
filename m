Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PKvCh-0004Jn-8B
	for mharc-grub-devel@gnu.org; Tue, 23 Nov 2010 10:54:47 -0500
Received: from [140.186.70.92] (port=40966 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PKvCW-0004EQ-Dr
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:54:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sgi@dskd.dk>) id 1PKvCI-0000Aw-Az
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:54:36 -0500
Received: from designskolenkolding.dk ([217.60.12.73]:11551 helo=mail.dskd.dk)
	by eggs.gnu.org with esmtp (Exim 4.71) (envelope-from <sgi@dskd.dk>)
	id 1PKvCI-0000AI-2b
	for grub-devel@gnu.org; Tue, 23 Nov 2010 10:54:22 -0500
Received: from [172.16.1.8] (217.157.130.7) by exchange2007.dskd.dk
	(172.16.1.12) with Microsoft SMTP Server id 8.1.436.0; Tue, 23 Nov 2010
	16:54:16 +0100
Message-ID: <4CEBE3A8.8030104@dskd.dk>
Date: Tue, 23 Nov 2010 16:54:16 +0100
From: =?ISO-8859-1?Q?S=F8ren_Gr=F8nning_Iversen?= <sgi@dskd.dk>
User-Agent: Mozilla/5.0 (Macintosh; U; Intel Mac OS X 10.6; en-US;
	rv:1.9.2.8) Gecko/20100802 Thunderbird/3.1.2
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Windows 2000 SP2+,
	XP SP1+ (seldom 98)
Subject: GRUB2 EFI and multiboot.mod for use with Xen
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 23 Nov 2010 15:54:45 -0000

  Hi everyone,

Has anybody had any success multibooting a bootia32.efi setup with Xen=20
on a Mac Pro / Xserve?

I have a MacPro1,1 (dual processor dual core Xeon 2.0 GHz) booting=20
nicely with bootia32.efi, but would really like to be able to experiment=20
with having Xen on the same server, since I need to have at least 2-3=20
Linux installations running on that particular type of hardware and=20
would much prefer using virtualization for this ...

I understand that there has been some issues concerning the multiboot=20
module not being built when specifying ./configure --with-platform=3Defi=20
.... -Is this history now?

It seems that Debian includes the multiboot.mod with the=20
grub-efi-i386.deb, but exactly what modules does it depend on? -I have=20
tried creating a GRUB2 image file with the multiboot.mod module=20
included, but it never booted ...

Best regards,

S=F8ren Gr=F8nning Iversen

