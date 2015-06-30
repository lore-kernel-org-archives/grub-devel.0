Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Z9v6c-0002oO-GR
	for mharc-grub-devel@gnu.org; Tue, 30 Jun 2015 08:57:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60767)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@linux.vnet.ibm.com>) id 1Z9v6a-0002nZ-EI
	for grub-devel@gnu.org; Tue, 30 Jun 2015 08:57:41 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@linux.vnet.ibm.com>) id 1Z9v6T-0006EG-6k
	for grub-devel@gnu.org; Tue, 30 Jun 2015 08:57:40 -0400
Received: from e24smtp01.br.ibm.com ([32.104.18.85]:48386)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@linux.vnet.ibm.com>) id 1Z9v6S-0006CR-Ra
	for grub-devel@gnu.org; Tue, 30 Jun 2015 08:57:33 -0400
Received: from /spool/local
	by e24smtp01.br.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use
	Only! Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@linux.vnet.ibm.com>;
	Tue, 30 Jun 2015 09:57:31 -0300
Received: from d24dlp01.br.ibm.com (9.18.248.204)
	by e24smtp01.br.ibm.com (10.172.0.143) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 30 Jun 2015 09:57:30 -0300
X-Helo: d24dlp01.br.ibm.com
X-MailFrom: pfsmorigo@linux.vnet.ibm.com
X-RcptTo: grub-devel@gnu.org
Received: from d24relay02.br.ibm.com (d24relay02.br.ibm.com [9.13.184.26])
	by d24dlp01.br.ibm.com (Postfix) with ESMTP id CFD173520062
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 08:56:20 -0400 (EDT)
Received: from d24av02.br.ibm.com (d24av02.br.ibm.com [9.8.31.93])
	by d24relay02.br.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
	t5UCtxFq1769730
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 09:56:00 -0300
Received: from d24av02.br.ibm.com (localhost [127.0.0.1])
	by d24av02.br.ibm.com (8.14.4/8.14.4/NCO v10.0 AVout) with ESMTP id
	t5UCvOY1028995
	for <grub-devel@gnu.org>; Tue, 30 Jun 2015 09:57:24 -0300
Received: from london.ltc.br.ibm.com ([9.8.9.255])
	by d24av02.br.ibm.com (8.14.4/8.14.4/NCO v10.0 AVin) with ESMTP id
	t5UCvNU5028987; Tue, 30 Jun 2015 09:57:23 -0300
From: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 0/2] Add remaining parts for ppc64le environment
Date: Tue, 30 Jun 2015 09:56:51 -0300
Message-Id: <1435669013-3741-1-git-send-email-pfsmorigo@linux.vnet.ibm.com>
X-Mailer: git-send-email 2.1.0
X-TM-AS-MML: disable
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 15063012-1524-0000-0000-000002FB5FB4
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x
X-Received-From: 32.104.18.85
Cc: Paulo Flabiano Smorigo <pfsmorigo@linux.vnet.ibm.com>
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
X-List-Received-Date: Tue, 30 Jun 2015 12:57:41 -0000

It's almost the same as the one that I sent in the beginning of the year.
The only difference is that the I remove a flag from the first patch.

Paulo Flabiano Smorigo (2):
  Add powerpc little-endian (ppc64le) flags
  Suport for bi-endianess in elf file

 configure.ac           |  8 ++++++
 grub-core/kern/elf.c   | 60 +++++++++++++++++++++++++++++++++++++++--
 grub-core/kern/elfXX.c | 73 ++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 139 insertions(+), 2 deletions(-)

-- 
2.1.0


