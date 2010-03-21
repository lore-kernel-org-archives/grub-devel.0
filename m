Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NtHP9-0003HS-74
	for mharc-grub-devel@gnu.org; Sun, 21 Mar 2010 05:25:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NtHP6-0003Gl-FT
	for grub-devel@gnu.org; Sun, 21 Mar 2010 05:25:04 -0400
Received: from [140.186.70.92] (port=34980 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NtHP4-0003FP-7v
	for grub-devel@gnu.org; Sun, 21 Mar 2010 05:25:03 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from
	<SRS0=wEhztI=LB=arcadiaclub.com=venom00@yourhostingaccount.com>)
	id 1NtHP2-0006PY-PO
	for grub-devel@gnu.org; Sun, 21 Mar 2010 05:25:02 -0400
Received: from mailout07.yourhostingaccount.com ([65.254.253.58]:34463)
	by eggs.gnu.org with esmtp (Exim 4.69) (envelope-from
	<SRS0=wEhztI=LB=arcadiaclub.com=venom00@yourhostingaccount.com>)
	id 1NtHP2-0006PS-NO
	for grub-devel@gnu.org; Sun, 21 Mar 2010 05:25:00 -0400
Received: from mailscan14.yourhostingaccount.com ([10.1.15.14]
	helo=mailscan14.yourhostingaccount.com)
	by mailout07.yourhostingaccount.com with esmtp (Exim)
	id 1NtHOz-0000gq-8p
	for grub-devel@gnu.org; Sun, 21 Mar 2010 05:24:57 -0400
Received: from impout02.yourhostingaccount.com ([10.1.55.2]
	helo=impout02.yourhostingaccount.com)
	by mailscan14.yourhostingaccount.com with esmtp (Exim)
	id 1NtHOz-00033X-1L
	for grub-devel@gnu.org; Sun, 21 Mar 2010 05:24:57 -0400
Received: from authsmtp10.yourhostingaccount.com ([10.1.18.10])
	by impout02.yourhostingaccount.com with NO UCE
	id vlQw1d0010D2B7u0000000; Sun, 21 Mar 2010 05:24:56 -0400
X-EN-OrigOutIP: 10.1.18.10
X-EN-IMPSID: vlQw1d0010D2B7u0000000
Received: from net-188-216-36-190.cust.dsl.vodafone.it ([188.216.36.190]
	helo=venomobile)
	by authsmtp10.yourhostingaccount.com with esmtpa (Exim)
	id 1NtHOy-0001es-9K
	for grub-devel@gnu.org; Sun, 21 Mar 2010 05:24:56 -0400
From: "venom00" <venom00@arcadiaclub.com>
To: <grub-devel@gnu.org>
Date: Sun, 21 Mar 2010 10:24:54 +0100
Message-ID: <BE86E58CC8204E068EBBEBF0F5AEA589@venomobile>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailer: Microsoft Office Outlook 11
X-MimeOLE: Produced By Microsoft MimeOLE V6.1.7600.16385
Thread-Index: AcrI2F1oyVpJa8yqS62phflHdOny2A==
X-EN-UserInfo: d8dc1dcfc9ab7478c9a97826fdb9bccb:833ee22af04a8401b4e4dc458274df6c
X-EN-AuthUser: venom00@arcadiaclub.com
Sender: "venom00" <venom00@arcadiaclub.com>
X-EN-OrigIP: 188.216.36.190
X-EN-OrigHost: net-188-216-36-190.cust.dsl.vodafone.it
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: User input in grub2 module
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Mar 2010 09:25:04 -0000

Hello, I'm making a GRUB2 module and I need to take user input (parameters
are not good in my case), is there a sort of getc() or scanf()? Something
like grub_scanf() maybe. I've been looking for it without results.

Thanks in advance,
venom00



