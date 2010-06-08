Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OLysZ-00045m-Pz
	for mharc-grub-devel@gnu.org; Tue, 08 Jun 2010 09:30:07 -0400
Received: from [140.186.70.92] (port=39115 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OLysS-0003sl-4M
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:30:06 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OLynE-00044M-49
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:24:43 -0400
Received: from mail-gy0-f169.google.com ([209.85.160.169]:51800)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OLynE-00043v-1x
	for grub-devel@gnu.org; Tue, 08 Jun 2010 09:24:36 -0400
Received: by gyg4 with SMTP id 4so3769927gyg.0
	for <grub-devel@gnu.org>; Tue, 08 Jun 2010 06:24:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=sMelWGeP5ve3nwZ0pitOYLg93JZGovnZiH7U7wymQOs=;
	b=G8wpSyDu9ECtFhw94yM6K5jjAMdIHSvcsm8/E1Tm6QNbXCbruC/17ESHPMjlwU2db5
	NDNxK2rr7/BGdfHUR/+aGFzaKt7/HGtbXmEPC4mGRWmu2J+ia7cAXqb/LshJYSHRYokM
	i6IBrQx+jJOSOBjW1HZQLUQ6mSTmEddSluBjs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=SeQOTGsPkS5wdlPY+yEdzaIm7dmUGYysdWA7l7W1b3oVfmaWVNEeRS46aU68S78A4E
	mv/pPXu+oCBpVB3ihpk0JvNSzvk06xfZpSlx+OgBiu3lMVlwqCwNdZiT9acdhEEKJxUg
	enwbk1k6MZKB5yWRfn/UKcsgtBjDFrYBcGRoA=
Received: by 10.229.215.203 with SMTP id hf11mr3445839qcb.271.1276003474204; 
	Tue, 08 Jun 2010 06:24:34 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.220.159.148 with HTTP; Tue, 8 Jun 2010 06:24:14 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 8 Jun 2010 18:54:14 +0530
Message-ID: <AANLkTilKs-ThT8cpNJfu5bKcemDsQEopIGI_o-w5ujyK@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: grub2 uefi disk cache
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
X-List-Received-Date: Tue, 08 Jun 2010 13:30:07 -0000

In the link http://blog.fpmurphy.com/2010/03/grub2-efi-support.html ,
the author F P Murphy mentions that disk cache size assumed for grub2
uefi leads to longer boot times when compared to grub2 bios. According
to him, in (grub2-source-dir)/include/grub/disk.h

lines

/* The size of a disk cache in sector units.  */
#define GRUB_DISK_CACHE_SIZE    8
#define GRUB_DISK_CACHE_BITS    3

should be changed to

/* The size of a disk cache in sector units.  */
#ifdef GRUB_MACHINE_EFI
#define GRUB_DISK_CACHE_SIZE    8192
#define GRUB_DISK_CACHE_BITS     13
#else
#define GRUB_DISK_CACHE_SIZE    8
#define GRUB_DISK_CACHE_BITS    3
#endif

for faster boot.

Is this change needed? I have about 4-5 sec gap between "Welcome to
GRUB" and the GRUB2 boot menu in UEFI x86_64.

