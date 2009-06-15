Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MGI3P-0007EZ-NZ
	for mharc-grub-devel@gnu.org; Mon, 15 Jun 2009 15:41:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MGI3N-0007Da-6s
	for grub-devel@gnu.org; Mon, 15 Jun 2009 15:41:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MGI3I-0007BP-T0
	for grub-devel@gnu.org; Mon, 15 Jun 2009 15:41:12 -0400
Received: from [199.232.76.173] (port=51430 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MGI3I-0007BI-OS
	for grub-devel@gnu.org; Mon, 15 Jun 2009 15:41:08 -0400
Received: from mx20.gnu.org ([199.232.41.8]:61444)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <usercheg@gmail.com>) id 1MGI3I-0007DP-7O
	for grub-devel@gnu.org; Mon, 15 Jun 2009 15:41:08 -0400
Received: from mail-ew0-f224.google.com ([209.85.219.224])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1MGI3E-0003p1-Tj
	for grub-devel@gnu.org; Mon, 15 Jun 2009 15:41:05 -0400
Received: by ewy24 with SMTP id 24so1377660ewy.42
	for <grub-devel@gnu.org>; Mon, 15 Jun 2009 12:41:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=OnQjjAg4u5SmpEInWj8jWY1MH9Woe3R+DrFTVB0tCHE=;
	b=atZUA41m3GHDAbgDrW42ORf27dn3BM5w8BbtHqdkQhGJKqP1gZ/Mo4D8Qe/n4aM6RP
	1/FqNm6AM5RmmI0RIYVi9Rqkxc65yR/XkNZ2vH54XsFSm1/UndyPvEMfgHLN9KJeLBYG
	4ol24sV8lgeY77eiHuRdw5lrmrf8HIsGqFJw4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=OhiPY0Dam7Djsra371UQrFi7MOtBXXXGi407bjfNdbAwkRbEV3htHlODX5R6kkieiL
	ZrYkpzDhZ+lZa90E4bjxgu1WRmG4IWA1CrdL7xU6LMCYB4MpoJvlYMJNnNN4MIs6+2DO
	cLjsx+hPphQ8mNBvsHotE3VtwtwIyPGKAZS4I=
MIME-Version: 1.0
Received: by 10.210.68.17 with SMTP id q17mr2193941eba.76.1245094862836; Mon, 
	15 Jun 2009 12:41:02 -0700 (PDT)
Date: Mon, 15 Jun 2009 22:41:02 +0300
Message-ID: <fd8d61830906151241n64598813me2aad1eb3b5a6408@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: how to boot Xen Dom0 in Grub2 SVN trunk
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
X-List-Received-Date: Mon, 15 Jun 2009 19:41:13 -0000

Dear all,
I'd like to ask you for an advice=A0regarding Xen Dom0 support in
current Grub2 trunk.
Has anybody tried to boot Xen Dom0 by Grub2 on latest versions (r=A02322
for instance)?

I installed Debian Linux 5.0 (lenny) with Dom0.
It works fine and loads in Xen Dom0 via legacy grub supplied by Debian.
Than I got latest grub2 via svn and built it as usual. Also I made
custom=A0/grub2/core.img by grub-mkimage
On start=A0computer loads old legacy grub. Than it loads grub2 as
# kernel /grub2/core.img
Grub2 starts fine and I try to load Xen.
menuentry "xen" {

         multiboot /boot/xen-3.2-1-amd64.gz dom0_mem=3D640M
         module /boot/vmlinuz-2.6.26-1-amd64 root=3D/dev/mapper/mainVG-root=
LV ro
         module /boot/initrd.img-2.6.26-1-amd64

}

It tries to boot and crash with message
...
(XEN) Early fatal page fault at e008:ffff828c801da4a2 ... etc
(XEN) Stack dump

I tried to load xen by using command
multiboot /boot/xen-3.2-1-amd64.gz dom0_mem=3D640M

Result was the same.


Please remeber that the same Xen Dom0 boots Ok via grub legacy.

Do I have to add any special commands to grub2.cfg ?

Is it Xen's fault and do I have to upgrade it?


Thank you in advance.


