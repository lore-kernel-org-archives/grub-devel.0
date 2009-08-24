Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mff8A-0005Oa-QQ
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 15:23:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mff88-0005NB-PI
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:23:00 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mff84-0005Lm-VD
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:23:00 -0400
Received: from [199.232.76.173] (port=41709 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mff84-0005Lj-Q1
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:22:56 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:44585)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Mff84-0000YF-H1
	for grub-devel@gnu.org; Mon, 24 Aug 2009 15:22:56 -0400
Received: by bwz22 with SMTP id 22so2174218bwz.42
	for <grub-devel@gnu.org>; Mon, 24 Aug 2009 12:22:55 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:date:message-id:subject
	:from:to:content-type:content-transfer-encoding;
	bh=uuZ9VALCgxQ0g1XVu9UAoDBEa1fGiccDi0oCFG4TqPA=;
	b=x+tP+DNVC6mmrFGJFIk7xipCAc4URsbuBggAtKM3iKW6x9XeXUhby5r1VExAjQ4agL
	3rFKwm40u+xnkEnydQwXf8iJYbr4KRsKY6GgZ57wYm6N4NRgZMBK0a4nBdL8a3Bsh8qW
	qWWZk+1yhXK9YEnKSsEQHsYA4/kPhxCJETAn4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=oMgYjCZup0lTgFRaQyGEY8Buq+yHKyneqtZKx7bnhHnMxUN7w936KVx0sftetWKTg/
	s1qs3AjslMB6iIX1z+J/MZ0Zc0vszwXP1KiYrPaf3GUpT21299zgXvdt9XPVa5XJKO9b
	6G+vwt3v1JDlV0T92peej5qq+azrBbcYFmIg0=
MIME-Version: 1.0
Received: by 10.204.2.205 with SMTP id 13mr1651522bkk.205.1251141775227; Mon, 
	24 Aug 2009 12:22:55 -0700 (PDT)
Date: Mon, 24 Aug 2009 21:22:55 +0200
Message-ID: <d7ead6de0908241222p3e61a83bg5f4cff7e57f26f25@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: [PATCH] UTF-8 to UTF-16 transformation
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
X-List-Received-Date: Mon, 24 Aug 2009 19:23:00 -0000

Splitted from my newtree patch

-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


