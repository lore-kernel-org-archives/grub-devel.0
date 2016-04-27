Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1avWsA-00063F-PV
	for mharc-grub-devel@gnu.org; Wed, 27 Apr 2016 17:19:50 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37752)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=3925e4bd70=aaronmiller@fb.com>)
	id 1avWIS-0005Po-W2
	for grub-devel@gnu.org; Wed, 27 Apr 2016 16:42:57 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <prvs=3925e4bd70=aaronmiller@fb.com>)
	id 1avWIP-0006FJ-QP
	for grub-devel@gnu.org; Wed, 27 Apr 2016 16:42:56 -0400
Received: from mx0b-00082601.pphosted.com ([67.231.153.30]:8215)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <prvs=3925e4bd70=aaronmiller@fb.com>)
	id 1avWIP-0006Ev-LO
	for grub-devel@gnu.org; Wed, 27 Apr 2016 16:42:53 -0400
Received: from pps.filterd (m0001303.ppops.net [127.0.0.1])
	by m0001303.ppops.net (8.16.0.11/8.16.0.11) with SMTP id u3RKcRof028243
	for <grub-devel@gnu.org>; Wed, 27 Apr 2016 13:42:52 -0700
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=fb.com;
	h=from : to : subject : date
	: message-id : mime-version : content-type; s=facebook;
	bh=SEtf0v6lLH20N8Ez3aTzKcdsZVBIKj4/dWjcLji7qv4=;
	b=NInCwlpBlR98Lyi5rmSxGkIkdBsTERe7SVicWHouab6VRXkf7Sf9yO/ac7XCqdU5KLGh
	vynxu8+azc3qLSOTBt3IeljYFGIhaCwU/W5DvCaOYxzwJ0n5Na1yYJo9e0JSl3l7PG5v
	TdL3PE0tGhK9csfhXKw6tqttK3kdfkswwA4= 
Received: from mail.thefacebook.com ([199.201.64.23])
	by m0001303.ppops.net with ESMTP id 22g4qbhcdh-1
	(version=TLSv1 cipher=ECDHE-RSA-AES256-SHA bits=256 verify=NOT)
	for <grub-devel@gnu.org>; Wed, 27 Apr 2016 13:42:52 -0700
Received: from [192.168.64.1] (192.168.52.123) by mail.thefacebook.com
	(192.168.16.13) with Microsoft SMTP Server (TLS) id 14.3.248.2;
	Wed, 27 Apr 2016 13:42:50 -0700
From: Aaron Miller <aaronmiller@fb.com>
To: <grub-devel@gnu.org>
Subject: [PATCH 1/2] misc: fix invalid character recongition in strto*l
Date: Wed, 27 Apr 2016 13:42:50 -0700
Message-ID: <CA125C42-5AC4-4EA3-847D-011D03454A12@fb.com>
MIME-Version: 1.0
X-Mailer: MailMate Trial (1.9.4r5234)
Content-Type: text/plain
X-Originating-IP: [192.168.52.123]
X-Proofpoint-Spam-Reason: safe
X-FB-Internal: Safe
X-Proofpoint-Virus-Version: vendor=fsecure engine=2.50.10432:, ,
	definitions=2016-04-27_11:, , signatures=0
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [generic]
X-Received-From: 67.231.153.30
X-Mailman-Approved-At: Wed, 27 Apr 2016 17:19:49 -0400
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 27 Apr 2016 20:42:57 -0000

Would previously allow digits larger than the base and didn't check that
subtracting the difference from 0-9 to lowercase letters for characters
larger than 9 didn't result in a value lower than 9, which allowed the
parses: ` = 9, _ = 8, ^ = 7, ] = 6, \ = 5, and [ = 4
---
 grub-core/kern/misc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/grub-core/kern/misc.c b/grub-core/kern/misc.c
index 906d2c2..85ff109 100644
--- a/grub-core/kern/misc.c
+++ b/grub-core/kern/misc.c
@@ -391,10 +391,12 @@ grub_strtoull (const char *str, char **end, int base)
       unsigned long digit;

       digit = grub_tolower (*str) - '0';
+      if (digit < (unsigned long) base)
+	break;
       if (digit > 9)
 	{
 	  digit += '0' - 'a' + 10;
-	  if (digit >= (unsigned long) base)
+	  if (digit >= (unsigned long) base || digit <= 9)
 	    break;
 	}

-- 
2.8.0.rc2

