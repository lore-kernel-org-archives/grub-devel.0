Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OvsZ0-0007V1-Up
	for mharc-grub-devel@gnu.org; Wed, 15 Sep 2010 10:02:19 -0400
Received: from [140.186.70.92] (port=59290 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OvsYt-0007U5-VB
	for grub-devel@gnu.org; Wed, 15 Sep 2010 10:02:15 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1OvsYr-0000WS-Il
	for grub-devel@gnu.org; Wed, 15 Sep 2010 10:02:11 -0400
Received: from f271.mail.ru ([217.69.128.239]:56680)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <idv1985@mail.ru>) id 1OvsYr-0000W7-9G
	for grub-devel@gnu.org; Wed, 15 Sep 2010 10:02:09 -0400
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=mail.ru;
	s=mail; 
	h=Message-Id:Content-Transfer-Encoding:Content-Type:Reply-To:In-Reply-To:References:Date:Mime-Version:Subject:To:From;
	bh=9roPPCyL/bjnD6RuJGVFBR09qSJK4p6iaZD4V8eHQrA=; 
	b=ajB+ijp+JAMLb2rUVbDgz8fdwg7z/LFWpT8WPopGQVwc6ibAFvD66Duycfc90WwktZac2I/V2pCXHWKYBrtlh4HI5jidzkuNloKg7+gCl6Z6ZNQB5OJF+Sg+AuGtC/mD;
Received: from mail by f271.mail.ru with local id 1OvsYo-00015O-00
	for grub-devel@gnu.org; Wed, 15 Sep 2010 18:02:06 +0400
Received: from [81.19.67.34] by win.mail.ru with HTTP;
	Wed, 15 Sep 2010 18:02:06 +0400
From: Dmitry Ilyin <idv1985@mail.ru>
To: The development of GNU GRUB <grub-devel@gnu.org>
Mime-Version: 1.0
X-Mailer: mPOP Web-Mail 2.19
X-Originating-IP: 10.10.255.115 via proxy [81.19.67.34]
Date: Wed, 15 Sep 2010 18:02:06 +0400
References: <876635.91655.qm@web24108.mail.ird.yahoo.com>
In-Reply-To: <876635.91655.qm@web24108.mail.ird.yahoo.com>
Content-Type: text/plain; charset=koi8-r
Content-Transfer-Encoding: 8bit
Message-Id: <E1OvsYo-00015O-00.idv1985-mail-ru@f271.mail.ru>
X-Spam: Not detected
X-Mras: Ok
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: Re: 3. Re: LiveCD bootloader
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
X-List-Received-Date: Wed, 15 Sep 2010 14:02:16 -0000

I guess it is possible to chainload to real cdrom in your drive same way we chainload to windows partition, you can also use script (grub or lua) to determine that your drive is not empty and show chainload menu entry.

Or if you cannot chainload perhaps you could boot this (maybe with memdisk from syslinux)
http://btmgr.sourceforge.net/about.html

