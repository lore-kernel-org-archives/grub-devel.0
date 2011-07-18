Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1QisXz-00016P-67
	for mharc-grub-devel@gnu.org; Mon, 18 Jul 2011 14:28:03 -0400
Received: from eggs.gnu.org ([140.186.70.92]:34536)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QisXw-00015a-6Q
	for grub-devel@gnu.org; Mon, 18 Jul 2011 14:28:01 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QisXu-0005zC-Fg
	for grub-devel@gnu.org; Mon, 18 Jul 2011 14:27:59 -0400
Received: from mail-fx0-f52.google.com ([209.85.161.52]:62707)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <skodabenz@gmail.com>) id 1QisXu-0005yl-2W
	for grub-devel@gnu.org; Mon, 18 Jul 2011 14:27:58 -0400
Received: by fxd18 with SMTP id 18so5711863fxd.39
	for <grub-devel@gnu.org>; Mon, 18 Jul 2011 11:27:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=TbLGnRytpKOmWCR1um4yt4myw0diObumAl/NcMH79Aw=;
	b=mXPrKUKZ8vD8wAoFo7og9hUZKy1jiiOsUBQrpf55TNURxI3wLJ/hABfHtJ7SMg5lI4
	esYqo4zOznyOWRaAeCzyXGiYBJ1x89Lup4Jyxgt289a3LEbdND4RPuWMFSV5p2J+Q2ub
	bkiaO9mCpwCPE4voeUO/zHVpncEwe7CctVL2Y=
MIME-Version: 1.0
Received: by 10.204.48.79 with SMTP id q15mr1871094bkf.215.1311013675157; Mon,
	18 Jul 2011 11:27:55 -0700 (PDT)
Received: by 10.204.121.198 with HTTP; Mon, 18 Jul 2011 11:27:55 -0700 (PDT)
Date: Mon, 18 Jul 2011 23:57:55 +0530
Message-ID: <CAH0pPxRo-ObDk+0e54WEc=KBKin7FhR4V9hhNuSQgF7HABLMPg@mail.gmail.com>
Subject: --no-floppy option for grub-mkconfig
From: "KESHAV P.R." <skodabenz@gmail.com>
To: grub-devel <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
X-Received-From: 209.85.161.52
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 18 Jul 2011 18:28:01 -0000

Hi,
     Please provide a --no-floppy option for grub-mkconfig since
grub.cfg file generation takes a long time without it in some systems
(https://bugs.launchpad.net/ubuntu/+source/grub2/+bug/42565). On a
side note I think its better to make --no-floppy behaviour default
with a --allow-floppy option required for probing floppy disks,
instead of the other way round. Thanks in advance.

Regards.

Keshav

