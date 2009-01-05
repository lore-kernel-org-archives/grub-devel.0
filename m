Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LJzG5-0004zu-8G
	for mharc-grub-devel@gnu.org; Mon, 05 Jan 2009 18:53:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LJzG3-0004zp-Lj
	for grub-devel@gnu.org; Mon, 05 Jan 2009 18:53:19 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LJzG1-0004zc-8r
	for grub-devel@gnu.org; Mon, 05 Jan 2009 18:53:18 -0500
Received: from [199.232.76.173] (port=35218 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LJzG1-0004zZ-3Y
	for grub-devel@gnu.org; Mon, 05 Jan 2009 18:53:17 -0500
Received: from sd-green-bigip-145.dreamhost.com ([208.97.132.145]:60292
	helo=homiemail-a3.dreamhost.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <jidanni@jidanni.org>) id 1LJzG0-0000CC-Te
	for grub-devel@gnu.org; Mon, 05 Jan 2009 18:53:17 -0500
Received: from jidanni.org (122-127-36-59.dynamic.hinet.net [122.127.36.59])
	(using TLSv1 with cipher AES256-SHA (256/256 bits))
	(No client certificate requested)
	by homiemail-a3.dreamhost.com (Postfix) with ESMTP id 758ADC5963
	for <grub-devel@gnu.org>; Mon,  5 Jan 2009 15:53:13 -0800 (PST)
To: grub-devel@gnu.org
References: <9f50a7a00901042131t64cd263frfa524b7c9304f905@mail.gmail.com>
From: jidanni@jidanni.org
Date: Tue, 06 Jan 2009 07:53:08 +0800
Message-ID: <8763ktpaxn.fsf@jidanni.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] menu.c clearer instructions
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
X-List-Received-Date: Mon, 05 Jan 2009 23:53:20 -0000

JY> Committed a variant of this patch into the repository.
OK, thanks. Say, three semi-patches of mine remain to be resolved. Their subjects were:
[PATCH] grub-install message should mention --recheck
[semi-PATCH] grub.texi: emergency booting without root passwd
cmdline.c: ESC at any time exits: only mentioned once


