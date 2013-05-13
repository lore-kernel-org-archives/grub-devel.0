Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ubw6a-0003BY-Rd
	for mharc-grub-devel@gnu.org; Mon, 13 May 2013 13:00:08 -0400
Received: from eggs.gnu.org ([208.118.235.92]:37253)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1UbvYX-0005Y9-A1
	for grub-devel@gnu.org; Mon, 13 May 2013 12:24:58 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1UbvYW-0005ON-6a
	for grub-devel@gnu.org; Mon, 13 May 2013 12:24:57 -0400
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:58935)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <bruce.korb@gmail.com>) id 1UbvYW-0005OH-0a
	for grub-devel@gnu.org; Mon, 13 May 2013 12:24:56 -0400
Received: by mail-wi0-f177.google.com with SMTP id hr14so3150861wib.16
	for <grub-devel@gnu.org>; Mon, 13 May 2013 09:24:54 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=x-received:mime-version:from:date:message-id:subject:to
	:content-type; bh=f3O10xM2cTHrDz8SJ9pbCEHwVZXqqmDRU7sNU89CUyQ=;
	b=E7EKHVpABHmeKRTmLRp7g9/++HhzvH/8P1VmwqlhSZCOTo4LLluy1m/rHkyaaauLOw
	KjAFHlXUFTRhJ2nG9YrWXk2ElW/5vyX/pY9pSq3x0V/gwbF7VCw1CZQDA7CAgirhgVs4
	LpeynF23ArcOA1IGKbw/V66d7UXhz+RUwhJ2fA7vg8ySksc+f8q9Cm2qWi5OciQnX4zm
	ZrkamxB+75tRbBQaHVpDg7W4fv8xFZpR+obcx0V+uBsSKmZ2u4TXUtYADtkrvpHHjbPP
	zD5GaaMMWoRAvobJzoZY9lI1GJayOM79spK/S2Nesz7eMG1+L/77yfdZ3xKxPDwkCsY0
	sKSQ==
X-Received: by 10.180.205.200 with SMTP id li8mr20397938wic.15.1368462294637; 
	Mon, 13 May 2013 09:24:54 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.194.79.34 with HTTP; Mon, 13 May 2013 09:24:34 -0700 (PDT)
From: Bruce Korb <bruce.korb@gmail.com>
Date: Mon, 13 May 2013 09:24:34 -0700
Message-ID: <CAKRnqN+x-DHm69TyKM-XCPQ6MeJWpa29ALe77o5aLGh+sFTd8w@mail.gmail.com>
Subject: Where is GRUB development?
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
X-Mailman-Approved-At: Mon, 13 May 2013 13:00:07 -0400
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
X-List-Received-Date: Mon, 13 May 2013 16:24:58 -0000

I've been Googling around to no particular avail.  I have this
_really_ difficult problem.  I need to boot into single user mode and
GRUB2 has made it so difficult that I am unable to accomplish that.  I
am sure there are reasons for obscuring the obvious in this way, but
such reasons escape me.  If anyone here is still doing GRUB2
development, *please* consider an enhancement to the interface that
will make it obvious and easy to boot into run levels 1 and 3 as well
as 5.  Thank you.

