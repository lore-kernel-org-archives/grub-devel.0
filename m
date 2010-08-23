Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Onbhd-0001M1-8P
	for mharc-grub-devel@gnu.org; Mon, 23 Aug 2010 14:25:01 -0400
Received: from [140.186.70.92] (port=51427 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Onbha-0001Ld-31
	for grub-devel@gnu.org; Mon, 23 Aug 2010 14:24:59 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnbhY-00061G-Ix
	for grub-devel@gnu.org; Mon, 23 Aug 2010 14:24:58 -0400
Received: from mail-wy0-f169.google.com ([74.125.82.169]:49259)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <skodabenz@gmail.com>) id 1OnbhY-000611-BS
	for grub-devel@gnu.org; Mon, 23 Aug 2010 14:24:56 -0400
Received: by wyg36 with SMTP id 36so7838594wyg.0
	for <grub-devel@gnu.org>; Mon, 23 Aug 2010 11:24:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=vWwWu0/BGGZzldb072yjOKbPuuYx6siQAbIKus+QNU4=;
	b=q1LBUM4IQZQ0Iey4Ln4uGayFNchr5Nm/CutPEGI3OhAO54Io5v/6jHeWB7APtGw0E6
	bt4H72jUoLrgqrc3PaBgCWo2TpNFVlM+a1UicTmkxT0twhLjeA8b+I4HrDTXG5XydyPo
	aZ3ir1hmC9mdDofXcF44RWsiKA9K7AfddLkhU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=QKOaCcdak+RLFedy3YgfXPXTsqfTEvQJFJEz/4Uln6+9dd5u8qdanejCsC/bMMvhGe
	Eg76+soDvFSVlDn5MI2ficn1i16GMtlq/XQBHG+vFpbkHo70I5FUN6qtyFGBbYpZPJaQ
	x6idNpfGmayQgTXhR4+1pUR/QqVrU++zS/A5E=
Received: by 10.227.138.5 with SMTP id y5mr4792989wbt.204.1282587894189; Mon,
	23 Aug 2010 11:24:54 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.227.137.9 with HTTP; Mon, 23 Aug 2010 11:24:34 -0700 (PDT)
From: "KESHAV P.R." <skodabenz@gmail.com>
Date: Mon, 23 Aug 2010 23:54:34 +0530
Message-ID: <AANLkTim3WA4qgaCyDrpR-UX5yNm=W7SvhessDgN74MHe@mail.gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: next release of grub2?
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
X-List-Received-Date: Mon, 23 Aug 2010 18:24:59 -0000

When is the next release of grub2 going to be? Distros like Archlinux
and Fedora do not use intermediate bzr versions like Ubuntu and Debian
do. These distro are using grub 1.98 which is way too old for the
number of revisions bzr repo has seen. Please release 1.98.1 or 1.99
sooner.

I also noticed lots of spam in http://grub.enbug.org/
(http://grub.enbug.org/RecentChanges), seems to have been hacked. This
the only site that currently hosts whatever documentation grub2
carries (atleast for non-BIOS related stuff - like UEFI etc.). Please
correct it. Thank you.

