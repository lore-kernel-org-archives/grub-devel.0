Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VZNr8-0003BE-Co
	for mharc-grub-devel@gnu.org; Thu, 24 Oct 2013 12:33:54 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36055)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lczerner@redhat.com>) id 1VZMBP-0006lr-16
	for grub-devel@gnu.org; Thu, 24 Oct 2013 10:46:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lczerner@redhat.com>) id 1VZMB7-0007je-K4
	for grub-devel@gnu.org; Thu, 24 Oct 2013 10:46:42 -0400
Received: from mx1.redhat.com ([209.132.183.28]:64523)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lczerner@redhat.com>) id 1VZMB7-0007jH-C3
	for grub-devel@gnu.org; Thu, 24 Oct 2013 10:46:25 -0400
Received: from int-mx01.intmail.prod.int.phx2.redhat.com
	(int-mx01.intmail.prod.int.phx2.redhat.com [10.5.11.11])
	by mx1.redhat.com (8.14.4/8.14.4) with ESMTP id r9OEkLIc019179
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=OK)
	for <grub-devel@gnu.org>; Thu, 24 Oct 2013 10:46:22 -0400
Received: from dhcp-1-142.brq.redhat.com (dhcp-1-142.brq.redhat.com
	[10.34.1.142])
	by int-mx01.intmail.prod.int.phx2.redhat.com (8.13.8/8.13.8) with ESMTP
	id r9OEkJYc007964
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-SHA bits=256 verify=NO)
	for <grub-devel@gnu.org>; Thu, 24 Oct 2013 10:46:21 -0400
Date: Thu, 24 Oct 2013 16:46:19 +0200 (CEST)
From: =?ISO-8859-15?Q?Luk=E1=A8_Czerner?= <lczerner@redhat.com>
X-X-Sender: lczerner@localhost.localdomain
To: grub-devel@gnu.org
Subject: How to pick a kernel to boot ?
Message-ID: <alpine.LFD.2.00.1310241641560.21353@localhost.localdomain>
User-Agent: Alpine 2.00 (LFD 1167 2008-08-23)
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; charset=US-ASCII
X-Scanned-By: MIMEDefang 2.67 on 10.5.11.11
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 209.132.183.28
X-Mailman-Approved-At: Thu, 24 Oct 2013 12:33:53 -0400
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
X-List-Received-Date: Thu, 24 Oct 2013 14:46:49 -0000

Hi,

I have a simple question about grub2 which I can not find satisfying
answer to.

What is a proper way to pick a kernel to boot from in case I have
multiple kernels installed ? Note that picking the right kernel from
the menu is not an option I do not always have access to the
console.

With grub legacy, this was easy. Simply edit

 /boot/grub/menu.lst

and pick the right number. All the information I need are in that
file.

So what is a recommended way to do this with grub2 ?


Thanks!
-Lukas

