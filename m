Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LCysp-0003Z5-DQ
	for mharc-grub-devel@gnu.org; Wed, 17 Dec 2008 11:04:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LCysn-0003Wc-AL
	for grub-devel@gnu.org; Wed, 17 Dec 2008 11:04:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LCysk-0003Sg-Kx
	for grub-devel@gnu.org; Wed, 17 Dec 2008 11:04:20 -0500
Received: from [199.232.76.173] (port=33049 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LCysk-0003SR-8r
	for grub-devel@gnu.org; Wed, 17 Dec 2008 11:04:18 -0500
Received: from www2.bccnetworks.net ([67.151.65.238]:11336
	helo=ns1.bccnetworks.net)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pbrunnen@bccglobal.com>) id 1LCysj-0002zi-QP
	for grub-devel@gnu.org; Wed, 17 Dec 2008 11:04:17 -0500
Received: from localhost (localhost [127.0.0.1])
	by ns1.bccnetworks.net (Postfix) with ESMTP id DB38016798
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 11:04:13 -0500 (EST)
Received: from ns1.bccnetworks.net ([127.0.0.1])
	by localhost (mailgate.bccnetworks.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id 31885-09 for <grub-devel@gnu.org>;
	Wed, 17 Dec 2008 11:04:12 -0500 (EST)
Received: from gw-mail1.roc.in.bccnetworks.net (unknown [74.43.172.134])
	by ns1.bccnetworks.net (Postfix) with SMTP id 5A03B16782
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 11:04:12 -0500 (EST)
Received: from localhost (localhost [127.0.0.1])
	by gw-mail1.roc.in.bccnetworks.net (Postfix) with ESMTP id 9CA30106F5
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 11:04:12 -0500 (EST)
X-Virus-Scanned: amavisd-new at 
Received: from gw-mail1.roc.in.bccnetworks.net ([127.0.0.1])
	by localhost (gw-mail1.roc.in.bccnetworks.net [127.0.0.1]) (amavisd-new,
	port 10024) with ESMTP id NpQL2PMqm44N for <grub-devel@gnu.org>;
	Wed, 17 Dec 2008 11:04:07 -0500 (EST)
Received: from gw-mail1.roc.in.bccnetworks.net
	(gw-mail1.roc.in.bccnetworks.net [10.10.0.57])
	by gw-mail1.roc.in.bccnetworks.net (Postfix) with ESMTP id 9FD0B106EE
	for <grub-devel@gnu.org>; Wed, 17 Dec 2008 11:04:07 -0500 (EST)
Date: Wed, 17 Dec 2008 11:04:07 -0500 (EST)
From: =?utf-8?Q?Peter_Brunnengr=C3=A4ber?= <pbrunnen@bccglobal.com>
To: grub-devel@gnu.org
Message-ID: <4330235.45221229529847227.JavaMail.root@gw-mail1.roc.in.bccnetworks.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
X-Originating-IP: [74.39.186.44]
X-Mailer: Zimbra 5.0.6_GA_2313.SuSEES10 (ZimbraWebClient - SAF3
	(Mac)/5.0.6_GA_2313.SuSEES10)
X-Virus-Scanned: amavisd-new at mailgate.bccnetworks.net
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Question on debugging EFI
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
X-List-Received-Date: Wed, 17 Dec 2008 16:04:21 -0000

Hello all,
  I am attempting to boot an xserve with the EFI build of grub2.
I can get success on my macbook with the build, but the xserve hangs at "Welcome to Grub!"

I would like to help debug this to get it going.  Anyone?

Thanks!  -Cheers, Peter


