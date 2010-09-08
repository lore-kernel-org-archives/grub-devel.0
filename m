Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtAby-00086P-81
	for mharc-grub-devel@gnu.org; Tue, 07 Sep 2010 22:42:10 -0400
Received: from [140.186.70.92] (port=50697 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtAbv-000857-8g
	for grub-devel@gnu.org; Tue, 07 Sep 2010 22:42:08 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1OtAbu-0005O2-6q
	for grub-devel@gnu.org; Tue, 07 Sep 2010 22:42:07 -0400
Received: from mail-yx0-f169.google.com ([209.85.213.169]:49761)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <teresaejunior@gmail.com>) id 1OtAbu-0005Nx-1x
	for grub-devel@gnu.org; Tue, 07 Sep 2010 22:42:06 -0400
Received: by yxk8 with SMTP id 8so2846814yxk.0
	for <grub-devel@gnu.org>; Tue, 07 Sep 2010 19:42:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:date:from:to:subject
	:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=PW9XqJOxh6wDINcfGn3gZ0nTSswIdp9WyWGo3kpRhHc=;
	b=NMy/AvRn88cnz13ZD0fQW93C20kDoqZa/XWhDGKfTG+dzJFK0Z5uou5ojm8MNVPC8K
	3dN7GLr4RghsDus24aXECwfPA8+NnzGSdDSN2a8WQREqxYY0Z5BB9vQO+gedT6tACfho
	kZeJ6Bdt8H6YZ+Z8WhAP4poi6Ysb0WCgSutXE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	b=ooWiFi7d3J//AtijNVTkWOLkhaZcOKyAPUJglqO5UH3OYIWjr49sKR5+YJuPu4nUaT
	JRYzaJEdj4IqwzhNBcEMwItEGdujzI8kQoQmECk1NAHqtT7MhvmtDf+6wZNM+QjfGJPk
	9kTMt/ORO5gybBAoxh7fhdaRIkIWCPFq4YorQ=
Received: by 10.101.69.6 with SMTP id w6mr1089186ank.207.1283913725444;
	Tue, 07 Sep 2010 19:42:05 -0700 (PDT)
Received: from localhost ([189.65.170.60])
	by mx.google.com with ESMTPS id i30sm12484766anh.9.2010.09.07.19.42.03
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Tue, 07 Sep 2010 19:42:05 -0700 (PDT)
Date: Tue, 7 Sep 2010 23:42:20 -0300
From: Teresa e Junior <teresaejunior@gmail.com>
To: grub-devel@gnu.org
Message-ID: <20100907234220.54cf8040@gmail.com>
X-Mailer: Claws Mail 3.7.6 (GTK+ 2.20.1; i486-pc-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: LiveCD bootloader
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
X-List-Received-Date: Wed, 08 Sep 2010 02:42:08 -0000

Hello, GRUB developers!

I'm fighting to replace isolinux with GRUB2 in the Live System I'm
about to release. I already got the CD to boot with GRUB2, generating
the ISO with grub-mkrescue. I think there must be some smarter way to
do this, but I can't find out.

But due to some features I need (not the eyecandy), I noticed the CD
only boots without gfx support (which is the most important for me).

I already tried using --modules="linux ext2 fshelp ls boot pc coreui vbe
png jpeg gettext gfxmode" without any success. Tried some burg-mkisofs
and xorriso commands, but I believe I miss something. Typing
`configfile /grub.cfg' won't help either.

Your help will be very appreciated, for we've been struggling for not
a few hours!

Teresa e Junior

