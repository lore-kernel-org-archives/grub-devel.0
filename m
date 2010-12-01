Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1PNf3E-0001WT-KN
	for mharc-grub-devel@gnu.org; Wed, 01 Dec 2010 00:16:20 -0500
Received: from [140.186.70.92] (port=46181 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1PNf2p-0007nz-K8
	for grub-devel@gnu.org; Wed, 01 Dec 2010 00:16:19 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PNf2X-0003za-C4
	for grub-devel@gnu.org; Wed, 01 Dec 2010 00:15:54 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:63920)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <l.gnanasekar@gmail.com>) id 1PNf2X-0003wK-62
	for grub-devel@gnu.org; Wed, 01 Dec 2010 00:15:37 -0500
Received: by wwc33 with SMTP id 33so290131wwc.30
	for <grub-devel@gnu.org>; Tue, 30 Nov 2010 21:15:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:from:date
	:message-id:subject:to:content-type;
	bh=kkjOKHr+Zv0ZcbJOs2ui7vT1U661gwfTLLVppZDHLDA=;
	b=W6vn3DVE8PU5TuyCbbAjKNQ0KWsPdAEp2H7m1WdEguJ58kHq+JI4CVadChxI/0HZe0
	L9cIf+UnMa9FgEjJcJGvLZelD5iHm1mAAeS9FNKSEnxt5dJCzcc10exx4WUBsnhlxdZq
	sD3pyR9qIDpHBU8r2mihVOBUyr0mK+WC9rfkE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:from:date:message-id:subject:to:content-type;
	b=YatfgUFMG7I8nIgqcZEHDMhYuL0dhcuCUv/372gIePM73Y+2v82svAPcvL2G8AB3TQ
	SPN+s/rU+X6QyRZXfftWAK74/LVyDdB97WfW+n7uRQMOVvPpt/81P7NEbthBt06PI1Vf
	9dfAQNu/W0/6iA9fzhSO7xzg1GuC6LQExTerY=
Received: by 10.216.143.9 with SMTP id k9mr1464076wej.64.1291180535611; Tue,
	30 Nov 2010 21:15:35 -0800 (PST)
MIME-Version: 1.0
Received: by 10.216.241.140 with HTTP; Tue, 30 Nov 2010 21:15:15 -0800 (PST)
From: Gnanasekar Loganathan <l.gnanasekar@gmail.com>
Date: Wed, 1 Dec 2010 10:45:15 +0530
Message-ID: <AANLkTinu8RKBNaifcfQGYRmACg7rtEi+d=6O6itcgvB1@mail.gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: increasing grubenv file size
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
X-List-Received-Date: Wed, 01 Dec 2010 05:16:19 -0000

Hi All,

Is that possible to increase the size of grubenv file?
if so, please share the steps/procedure to increase the size of the
grubenv file.

Thanks,
Gnana

