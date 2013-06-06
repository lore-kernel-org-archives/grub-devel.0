Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UkccY-0002Qz-CQ
	for mharc-grub-devel@gnu.org; Thu, 06 Jun 2013 12:01:02 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54366)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UkccV-0002OY-JG
	for grub-devel@gnu.org; Thu, 06 Jun 2013 12:01:00 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UkccT-00069k-R7
	for grub-devel@gnu.org; Thu, 06 Jun 2013 12:00:59 -0400
Received: from mail-lb0-f169.google.com ([209.85.217.169]:35630)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1UkccT-00069S-KR
	for grub-devel@gnu.org; Thu, 06 Jun 2013 12:00:57 -0400
Received: by mail-lb0-f169.google.com with SMTP id d10so3263935lbj.28
	for <grub-devel@gnu.org>; Thu, 06 Jun 2013 09:00:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=date:from:to:subject:message-id:x-mailer:mime-version:content-type
	:content-transfer-encoding;
	bh=+dgz8mRDMMyu10Qh40qV2woUr4ZwgMxgPwYMy7eLCho=;
	b=kazlEOzqEu7y2glc4ikUGgw2d+WKGVQhH7ozqZ8OB2rogqUD/DydOP5mhUn3xFpvEq
	RyKApxtdZgHGL+8Nhci4q+aPnJmHb69MxtXFEg1Oso8IyC0ef/gwRbd4Z9yLwcsZw1DB
	7G4T3sYcw6rC6WlDGxbtMz95Ua2NJ8GWOWoL9BxzPmZiMgSzQBATErc6nOFIeNQujQwg
	ZpO8wImVjtoyV7NSK5ZJww4xzCINBDPPlOPtxRGTK19NuDsRSkx2HyEUxrWrC6xI0mVv
	J4tiIiHyfYIKbRqKSYuRbcRxMnUARINAjYCvOWYTzhpDXLrxzGHGsT/MV+8Pzgbnu/Me
	sgJg==
X-Received: by 10.152.42.171 with SMTP id p11mr465674lal.79.1370534456552;
	Thu, 06 Jun 2013 09:00:56 -0700 (PDT)
Received: from opensuse.site (ppp79-139-160-84.pppoe.spdop.ru. [79.139.160.84])
	by mx.google.com with ESMTPSA id x8sm3666566lae.10.2013.06.06.09.00.55
	for <grub-devel@gnu.org> (version=SSLv3 cipher=RC4-SHA bits=128/128);
	Thu, 06 Jun 2013 09:00:56 -0700 (PDT)
Date: Thu, 6 Jun 2013 20:00:55 +0400
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: grub-devel@gnu.org
Subject: What's up with bzr repo?
Message-ID: <20130606200055.0642574a@opensuse.site>
X-Mailer: Claws Mail 3.9.0 (GTK+ 2.24.18; x86_64-suse-linux-gnu)
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 209.85.217.169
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
X-List-Received-Date: Thu, 06 Jun 2013 16:01:00 -0000

bor@opensuse:~> bzr ls bzr://bzr.savannah.gnu.org/grub/trunk
Server does not understand Bazaar network protocol 3, reconnecting.  (Upgrade the server to avoid this.)
Server does not understand Bazaar network protocol 2, reconnecting.  (Upgrade the server to avoid this.)
bzr: ERROR: Generic bzr smart protocol error: Server is not a Bazaar server: Received bad protocol version marker: "failed to open trace file: [Errno 13] Permission denied: '/var/lib/bzr/.bzr.log'\n"
bor@opensuse:~> 


web access works.

