Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1UUJdR-0000gB-5S
	for mharc-grub-devel@gnu.org; Mon, 22 Apr 2013 12:30:33 -0400
Received: from eggs.gnu.org ([208.118.235.92]:55547)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsitze@gmail.com>) id 1UUJdN-0000Z0-Kh
	for grub-devel@gnu.org; Mon, 22 Apr 2013 12:30:32 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <rsitze@gmail.com>) id 1UUJdH-0001bo-L8
	for grub-devel@gnu.org; Mon, 22 Apr 2013 12:30:29 -0400
Received: from mail-oa0-f41.google.com ([209.85.219.41]:39027)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <rsitze@gmail.com>) id 1UUJdH-0001bZ-HI
	for grub-devel@gnu.org; Mon, 22 Apr 2013 12:30:23 -0400
Received: by mail-oa0-f41.google.com with SMTP id g12so5288025oah.14
	for <grub-devel@gnu.org>; Mon, 22 Apr 2013 09:30:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	bh=L4ljXftsdvwmqj9VIGqYUlVnTofiUA/bFjiUgm6wZxI=;
	b=GMtTuwbh/VrnJEExjMS1Cer/gJINAb0FhIew9Q+VSDUOHXKj6PMPcYFrQlGRMErqm1
	YOelRVWsJj9g0E0h0rdGlPdeSnGvcQ5RhjUHz24pwOOlolnwogGJPeFHCbehuko6PAa0
	aNRsxMMIGWNqbOp0mVvfYeGvF3OTZGPRUATKiZI2yUxKGFeIcqXxsNutuK77CeUX0Dfv
	xI6Xdhujyqf5H7bnYmUbSHTofo1fnbPf8+wivdTXVgwM7liZ+E1tDDskqzzXhO/gbxIg
	PXtIpF3PhYajdykXbez1GXbsGeu7oY66eaaC+KHe0a7c1dpjvTIQcXa2PxTukearXbEm
	0UoA==
X-Received: by 10.60.27.136 with SMTP id t8mr986313oeg.92.1366648222736;
	Mon, 22 Apr 2013 09:30:22 -0700 (PDT)
Received: from [10.10.0.211] ([96.26.25.15])
	by mx.google.com with ESMTPS id w7sm18832202obx.9.2013.04.22.09.30.21
	(version=TLSv1 cipher=ECDHE-RSA-RC4-SHA bits=128/128);
	Mon, 22 Apr 2013 09:30:22 -0700 (PDT)
Message-ID: <5175659B.3000602@gmail.com>
Date: Mon, 22 Apr 2013 11:30:19 -0500
From: "Richard A. Sitze" <rsitze@gmail.com>
User-Agent: Mozilla/5.0 (Windows NT 6.1; WOW64;
	rv:17.0) Gecko/20130328 Thunderbird/17.0.5
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: grub2, PXE boot, and FreeBSD 9.1
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.219.41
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
X-List-Received-Date: Mon, 22 Apr 2013 16:30:32 -0000

After some discussion on the grub-help list, the suggestion was made 
that I bring my latest issue up here.

I resolved a timeout error during early boot (loading normal.mod) by 
applying a patch to tftp.c 
[https://savannah.gnu.org/bugs/download.php?file_id=26133].

That fixed the timeout issue, but led immediately to a new "error: not 
an IP".

I pulled grub2 trunk & built (on freebsd), and this build doesn't 
exhibit the "not an IP" problem - it goes ahead and boots to my grub menu.

So the question on the table is this: is there a specific patch or 
relatively small set of patches that I can use to resolve the "not an 
IP" problem on the (in theory) more stable 2.00 base, so that I'm not 
trying to use the not-so-stable trunk?

Thanks,

-- 
-- Richard Sitze


