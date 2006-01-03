Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EtqTi-0004HR-1B
	for mharc-grub-devel@gnu.org; Tue, 03 Jan 2006 13:01:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EtqTd-0004GA-IC
	for grub-devel@gnu.org; Tue, 03 Jan 2006 13:01:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EtqTb-0004Ek-Al
	for grub-devel@gnu.org; Tue, 03 Jan 2006 13:01:40 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EtqTb-0004Ef-19
	for grub-devel@gnu.org; Tue, 03 Jan 2006 13:01:39 -0500
Received: from [194.109.24.27] (helo=smtp-vbr7.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EtqUr-0007lS-4U
	for grub-devel@gnu.org; Tue, 03 Jan 2006 13:02:57 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr7.xs4all.nl (8.13.3/8.13.3) with ESMTP id k03HxtJr041730
	for <grub-devel@gnu.org>; Tue, 3 Jan 2006 18:59:56 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: grub-devel@gnu.org
From: Marco Gerards <mgerards@xs4all.nl>
Date: Tue, 03 Jan 2006 18:59:58 +0100
Message-ID: <87zmmdfazl.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Bison detection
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
X-List-Received-Date: Tue, 03 Jan 2006 18:01:42 -0000

Hi,

Because there were some bug reports regarding the detection of bison
(it accepted and used other yacc implementations, while we really
need bison) I changed the autoconf test.  It works for me.  I hope
the problems are fixed now.

Thanks,
Marco



