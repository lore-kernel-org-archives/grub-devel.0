Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MB7hn-0004YY-GQ
	for mharc-grub-devel@gnu.org; Mon, 01 Jun 2009 09:37:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MB7hl-0004Xh-G3
	for grub-devel@gnu.org; Mon, 01 Jun 2009 09:37:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MB7hf-0004VG-02
	for grub-devel@gnu.org; Mon, 01 Jun 2009 09:37:31 -0400
Received: from [199.232.76.173] (port=60351 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MB7he-0004Uo-5a
	for grub-devel@gnu.org; Mon, 01 Jun 2009 09:37:26 -0400
Received: from c60.cesmail.net ([216.154.195.49]:12409)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1MB7hd-0006rE-NT
	for grub-devel@gnu.org; Mon, 01 Jun 2009 09:37:25 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 01 Jun 2009 09:37:24 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 59B1234C6D
	for <grub-devel@gnu.org>; Mon,  1 Jun 2009 09:40:24 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Mon, 01 Jun 2009 09:37:23 -0400
Message-Id: <1243863443.11160.10.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.26.1 (2.26.1-2.fc11) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Data loss at savannah.gnu.org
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
X-List-Received-Date: Mon, 01 Jun 2009 13:37:34 -0000

Hello!

It looks like savannah.gnu.org has suffered a data loss.  The last valid
backup is for April.  Please see http://savannah.gnu.org/ for details.

My git mirror git://repo.or.cz/grub2.git should be up-to-date, as it was
mirrored by a cron job twice an hour.

Since now having a repository affects out effectiveness, we may opt to
switch to a git repository.  The git service is down now, but the status
report says it will be restarted soon:
http://lists.gnu.org/archive/html/savannah-users/2009-05/msg00023.html

Alternatively, we could convert the git repository at repo.or.cz to
Subversion.

-- 
Regards,
Pavel Roskin


