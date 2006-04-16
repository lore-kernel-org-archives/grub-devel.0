Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FV8w4-0006Av-HB
	for mharc-grub-devel@gnu.org; Sun, 16 Apr 2006 11:13:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FV8w2-00069o-L3
	for grub-devel@gnu.org; Sun, 16 Apr 2006 11:13:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FV8w0-00069B-9L
	for grub-devel@gnu.org; Sun, 16 Apr 2006 11:13:09 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FV8w0-000693-4C
	for grub-devel@gnu.org; Sun, 16 Apr 2006 11:13:08 -0400
Received: from [64.233.162.201] (helo=nz-out-0102.google.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FV8wS-0002PB-5S
	for grub-devel@gnu.org; Sun, 16 Apr 2006 11:13:36 -0400
Received: by nz-out-0102.google.com with SMTP id i28so412361nzi
	for <grub-devel@gnu.org>; Sun, 16 Apr 2006 08:13:07 -0700 (PDT)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:cc:mime-version:content-type:content-transfer-encoding:content-disposition;
	b=JKRPMG7u/a5XdI9nOU72hhqp7lV0W8uF405jWdfUlAd/+JCTAQ3AQp0A7b1XYUxzCxj56Wby0M4ae0ErTmLeErEcORgg3KCn8ZX+FVN9vVzS+Rn6eYoreRbyivbacil0Wy+MCcuzhEL2CbsqPqz53juxXmVUpSo/UVwfz9k1OXY=
Received: by 10.65.11.16 with SMTP id o16mr1539648qbi;
	Sun, 16 Apr 2006 08:13:07 -0700 (PDT)
Received: by 10.64.131.15 with HTTP; Sun, 16 Apr 2006 08:13:07 -0700 (PDT)
Message-ID: <85e0e3140604160813k5cdcbe8dk57d472a0c60883bb@mail.gmail.com>
Date: Sun, 16 Apr 2006 20:43:07 +0530
From: Niklaus <niklaus@gmail.com>
To: bug-grub@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Cc: grub-devel@gnu.org
Subject: Gnu Grub booting from CD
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
X-List-Received-Date: Sun, 16 Apr 2006 15:13:10 -0000

Hi,
 I have a bootable CD and normal ISO9660 data CD , both has linux on it.
 I don't have the BIOS password and hence cannot change the bios
startup options.

1) Is there any way to boot the CD from grub command line ?

2) Can i access the data in ISO9660 from grub command line ?

I can boot a floppy like root(fd0)
chainloader +1
boot

simlarly windows partition like root(hd0,2)
chainloader +1
boot

Is there anything for bootable CD .

How to access data in ISO CD . Can we do it like ext2 of harddisk.

Regards
Nik


