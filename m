Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OnmxV-0006EO-ID
	for mharc-grub-devel@gnu.org; Tue, 24 Aug 2010 02:26:09 -0400
Received: from [140.186.70.92] (port=51055 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OnmxS-0006EA-4x
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:26:07 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnmxQ-000205-Ga
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:26:06 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:46263)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnmxQ-0001zv-9h
	for grub-devel@gnu.org; Tue, 24 Aug 2010 02:26:04 -0400
Received: by wye20 with SMTP id 20so96275wye.0
	for <grub-devel@gnu.org>; Mon, 23 Aug 2010 23:26:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=P9YjP8kFxZ6Ok67254UNSXdKUZcVV0MTGVx5MG8Bikk=;
	b=pY4DSOtAqCyIMLtKvHYXVkvXgH2JmgrEJL/p4rcOpXOhjKxGB2e1+z5IDFhjD1OU/A
	HKHQIeeT++NSontKu2/43y7cwZv4I/ghgnaATureUgqQHExR7yJFo4mh5HbmkUElqUgw
	SJiG3WbLeMpMleHApKYir2sHoz0u0zfPpOEO0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=SRgb3B7GeILEGexamNo2pTV2PVIxvSWXYfrKNIhHZJGLKP899Ya9HhJSCclelTDT+E
	vNH1gZRPLU/PAHQRkKNTjJJhwMcCUXzURXFCpSGuoo14m1FICAwug3fXVDp+E6L7N6iL
	ihhNQn9l9cLtk/QxxaaHIfuelYE5DJi9Z+QBw=
Received: by 10.227.132.129 with SMTP id b1mr5590988wbt.5.1282631163210; Mon,
	23 Aug 2010 23:26:03 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Mon, 23 Aug 2010 23:25:43 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Tue, 24 Aug 2010 11:55:43 +0530
Message-ID: <AANLkTiks-h0psAB2wE4+4YJEAJTH6yNRs++9k8h=C5XU@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: next release of grub2?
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
X-List-Received-Date: Tue, 24 Aug 2010 06:26:07 -0000

I am trying to package grub2 for efi for archlinux
http://aur.archlinux.org/packages.php?ID=39904 and
http://aur.archlinux.org/packages.php?ID=39905 .

The link for new version
http://www.gnu.org/software/grub/manual/grub.html#Obtaining-and-Building-GRUB
- ftp://alpha.gnu.org/gnu/grub/grub-1.98-r2613.tar.gz does not exist.
In my system I manually compile the bzr version but I cannot do the
same for packaging, I need a release version accoding to Archlinux
Guidelines.

The GRUB manual has good info, but only for bios systems. It does not
talk about compiling and setting up grub2 for efi, coreboot and other
firmwares grub2 supports. Those info are still available only at
http://grub.enbug.org . Maybe you guys should move that site to
http://www.gnu.org/software/grub .

Regards

Keshav

