Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LjvjF-0004Ks-8C
	for mharc-grub-devel@gnu.org; Wed, 18 Mar 2009 09:22:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LjvjD-0004KA-El
	for grub-devel@gnu.org; Wed, 18 Mar 2009 09:22:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ljvj9-0004Io-Tp
	for grub-devel@gnu.org; Wed, 18 Mar 2009 09:22:39 -0400
Received: from [199.232.76.173] (port=51607 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ljvj9-0004If-NO
	for grub-devel@gnu.org; Wed, 18 Mar 2009 09:22:35 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:45866)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <usercheg@gmail.com>) id 1Ljvj8-0002lT-Js
	for grub-devel@gnu.org; Wed, 18 Mar 2009 09:22:35 -0400
Received: by fxm10 with SMTP id 10so43094fxm.42
	for <grub-devel@gnu.org>; Wed, 18 Mar 2009 06:22:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vCP2KJ7OSH+K+C1aESrkcEfikC6nPyigGhDeo8j5b2U=;
	b=uC3al1IHd4M4Tv2Knsu5tMSek5zj0o/KCEjY7ntnOOIipeFcrQ7hxctV8k8v2606M2
	knH73Hwhp8AtswhR9hpsr9dhPZbCxHcoBWFAXElxZdHkuJIb75ZqpPcF+DkBUpA2Rd2i
	CDQT668VGLLogumJ6ubPOFgn2LEgHVLCQOlFo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=FckTQXfUB9+TIMmz2/niErT48+FwzRTPRsktLFfMBSjyB9hVjtxTWGj3ydaI7qQ6Dm
	GV8WWfxe3uKZj6k4YjP2NRtj8bBHCLnt05gtGyzXsz5N3KxOgIROFM9gnG7fFVFdpSqn
	15R1XrwsNpUz1wFN9syVggup2eY7qjkKuvgRI=
MIME-Version: 1.0
Received: by 10.204.113.203 with SMTP id b11mr417237bkq.109.1237382549772; 
	Wed, 18 Mar 2009 06:22:29 -0700 (PDT)
In-Reply-To: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>
References: <fd8d61830903180608l2ad4b32ag8122fbc748c64515@mail.gmail.com>
Date: Wed, 18 Mar 2009 15:22:29 +0200
Message-ID: <fd8d61830903180622w622c5892wf92ad2d7de73ad00@mail.gmail.com>
From: uzer cheg <usercheg@gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: multiboot module in grub2 --with-platform=efi --target=i386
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
X-List-Received-Date: Wed, 18 Mar 2009 13:22:39 -0000

Dear all,

I'm trying to run Xen Dom0 kernel on my Xserve.
As I see I need Grub's entry like this:

menuentry "Xen 3.3 unstable -i386
{
=A0=A0search --set /boot/xen-3.3.gz
=A0=A0multiboot /boot/xen-3.3.gz
=A0=A0module /boot/vmlinuz-2.6.29-rc8-tip root=3DLABEL=3D/ ro console=3Dtty=
0
=A0=A0module /boot/initrd-2.6.29-rc8-tip.img
}

I just downloaded from svn latest grub2 (revision 2032) and tried to build =
it.
# cd grub2
# ./configure --with-platform=3Defi --target=3Di386
# make
# ./grub-mkimage -d . -o grub.efi apple appleldr boot cat chain
configfile cpio date ext2 echo fat gpt help hexdump hfs hfsplus
iso9660 linux ls normal pc reboot reiserfs scsi search sleep xfs
multiboot module

I got error message
# grub-mkimage: error: cannot stat ./multiboot.mod

I think that make did not build=A0multiboot.mod for efi.
Help me please.
Tell me please how to enable multiboot and module support in efi grub2?

Thank you in advance.


