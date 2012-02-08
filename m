Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1RvAlF-00019U-4k
	for mharc-grub-devel@gnu.org; Wed, 08 Feb 2012 11:52:49 -0500
Received: from eggs.gnu.org ([140.186.70.92]:52471)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mjg@redhat.com>) id 1RvAl8-0000ki-75
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:52:47 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mjg@redhat.com>) id 1RvAku-0000df-FD
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:52:42 -0500
Received: from mx1.redhat.com ([209.132.183.28]:1027)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mjg@redhat.com>) id 1RvAku-0000dL-7p
	for grub-devel@gnu.org; Wed, 08 Feb 2012 11:52:28 -0500
Received: from int-mx02.intmail.prod.int.phx2.redhat.com
	(int-mx02.intmail.prod.int.phx2.redhat.com [10.5.11.12])
	by mx1.redhat.com (8.14.4/8.14.4) with ESMTP id q18GqQB6015138
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Wed, 8 Feb 2012 11:52:26 -0500
Received: from cavan.codon.org.uk (ovpn-113-122.phx2.redhat.com [10.3.113.122])
	by int-mx02.intmail.prod.int.phx2.redhat.com (8.13.8/8.13.8) with ESMTP
	id q18GqOTo015793
	(version=TLSv1/SSLv3 cipher=AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Wed, 8 Feb 2012 11:52:25 -0500
Received: from nat-pool-rdu.redhat.com ([66.187.233.202]
	helo=2530p.boston.devel.redhat.com)
	by cavan.codon.org.uk with esmtpsa (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.72) (envelope-from <mjg@redhat.com>) id 1RvAko-00011F-Hn
	for grub-devel@gnu.org; Wed, 08 Feb 2012 16:52:22 +0000
From: Matthew Garrett <mjg@redhat.com>
To: grub-devel@gnu.org
Subject: Some improvements to EFI GOP support 
Date: Wed,  8 Feb 2012 11:51:54 -0500
Message-Id: <1328719918-4789-1-git-send-email-mjg@redhat.com>
X-SA-Do-Not-Run: Yes
X-SA-Exim-Connect-IP: 66.187.233.202
X-SA-Exim-Mail-From: mjg@redhat.com
X-SA-Exim-Scanned: No (on cavan.codon.org.uk); SAEximRunCond expanded to false
X-Scanned-By: MIMEDefang 2.67 on 10.5.11.12
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.132.183.28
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
X-List-Received-Date: Wed, 08 Feb 2012 16:52:47 -0000

Add support for grabbing the EDID on GOP devices, along with picking the
better GOP device when we have more than one (Thanks, Apple).


