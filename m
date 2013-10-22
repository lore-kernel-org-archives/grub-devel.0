Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYl7H-0006YM-3M
	for mharc-grub-devel@gnu.org; Tue, 22 Oct 2013 19:11:59 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59681)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1VYl76-0006Xq-W5
	for grub-devel@gnu.org; Tue, 22 Oct 2013 19:11:56 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1VYl6z-0000z9-34
	for grub-devel@gnu.org; Tue, 22 Oct 2013 19:11:48 -0400
Received: from e9.ny.us.ibm.com ([32.97.182.139]:33958)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <pfsmorigo@br.ibm.com>) id 1VYl6y-0000yA-U8
	for grub-devel@gnu.org; Tue, 22 Oct 2013 19:11:41 -0400
Received: from /spool/local
	by e9.ny.us.ibm.com with IBM ESMTP SMTP Gateway: Authorized Use Only!
	Violators will be prosecuted
	for <grub-devel@gnu.org> from <pfsmorigo@br.ibm.com>;
	Tue, 22 Oct 2013 19:11:36 -0400
Received: from d01dlp02.pok.ibm.com (9.56.250.167)
	by e9.ny.us.ibm.com (192.168.1.109) with IBM ESMTP SMTP Gateway:
	Authorized Use Only! Violators will be prosecuted; 
	Tue, 22 Oct 2013 19:11:35 -0400
Received: from b01cxnp23032.gho.pok.ibm.com (b01cxnp23032.gho.pok.ibm.com
	[9.57.198.27])
	by d01dlp02.pok.ibm.com (Postfix) with ESMTP id 5D2F16E803F
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 19:11:33 -0400 (EDT)
Received: from d01av02.pok.ibm.com (d01av02.pok.ibm.com [9.56.224.216])
	by b01cxnp23032.gho.pok.ibm.com (8.13.8/8.13.8/NCO v10.0) with ESMTP id
	r9MNBYoZ66453734
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 23:11:34 GMT
Received: from d01av02.pok.ibm.com (loopback [127.0.0.1])
	by d01av02.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVout) with ESMTP id
	r9MNBYc4031921
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 21:11:34 -0200
Received: from imap.linux.ibm.com (maier.raleigh.ibm.com [9.37.253.158])
	by d01av02.pok.ibm.com (8.14.4/8.13.1/NCO v10.0 AVin) with ESMTP id
	r9MNBX1n031875
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 21:11:34 -0200
Received: by imap.linux.ibm.com (Postfix, from userid 48)
	id 3F11D1600127; Tue, 22 Oct 2013 19:11:33 -0400 (EDT)
Received: from 9.78.134.214 ([9.78.134.214]) by imap.linux.ibm.com (Horde
	Framework) with HTTP; Tue, 22 Oct 2013 19:11:33 -0400
Date: Tue, 22 Oct 2013 19:11:32 -0400
Message-ID: <20131022191132.Horde.XcjG25ir309SZwYk2RxA69A@imap.linux.ibm.com>
From: Paulo Flabiano Smorigo/Brazil/IBM <pfsmorigo@br.ibm.com>
To: grub-devel@gnu.org
Subject: New module added: load progress
User-Agent: Internet Messaging Program (IMP) H4 (5.0.22)
Content-Type: text/plain; charset=ISO-8859-1; format=flowed; DelSp=Yes
MIME-Version: 1.0
Content-Disposition: inline
X-TM-AS-MML: No
X-Content-Scanned: Fidelis XPS MAILER
x-cbid: 13102223-7182-0000-0000-000008D953E3
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.4.x-2.6.x [generic]
X-Received-From: 32.97.182.139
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
X-List-Received-Date: Tue, 22 Oct 2013 23:11:57 -0000

Hi All,

After a couple of weeks of development and with a great help from  
Vladimir Serbinenko I committed today [1] the load progress module.  
The idea is to display the current status of a loading file in grub.  
It works both for local and remote files (network).

An example of the progress module in action:
---
Loading Linux...
                              [ vmlinuz-3.6.10-4  16.47MiB  85%  4.49MiB/s ]
---

Feel free to test and maybe send some feedbacks. icedphoenix will add  
the gfx support for the progress module soon.

[1]  
http://git.savannah.gnu.org/gitweb/?p=grub.git;a=commit;h=0d711431c713741a7e1d9c8c44a74d804855198e

-- 
Paulo Flabiano Smorigo
Software Engineer
Linux Technology Center - IBM Systems & Technology Group


