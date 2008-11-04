Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxQTo-0003i9-Mo
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 13:18:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxQTo-0003hw-3L
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:18:16 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxQTl-0003hi-F8
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:18:15 -0500
Received: from [199.232.76.173] (port=39916 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxQTl-0003he-C2
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:18:13 -0500
Received: from igw3.br.ibm.com ([32.104.18.26]:59024)
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_AES_256_CBC_SHA1:32) (Exim 4.60)
	(envelope-from <mrabran@linux.vnet.ibm.com>) id 1KxQTk-0002sH-V6
	for grub-devel@gnu.org; Tue, 04 Nov 2008 13:18:13 -0500
Received: from d24relay01.br.ibm.com (unknown [9.8.31.16])
	by igw3.br.ibm.com (Postfix) with ESMTP id 79983390103
	for <grub-devel@gnu.org>; Tue,  4 Nov 2008 16:16:38 -0200 (BRDT)
Received: from d24av02.br.ibm.com (d24av02.br.ibm.com [9.18.232.47])
	by d24relay01.br.ibm.com (8.13.8/8.13.8/NCO v9.1) with ESMTP id
	mA4IHlNB3768548
	for <grub-devel@gnu.org>; Tue, 4 Nov 2008 15:17:47 -0300
Received: from d24av02.br.ibm.com (loopback [127.0.0.1])
	by d24av02.br.ibm.com (8.12.11.20060308/8.13.3) with ESMTP id
	mA4II6Yi003215
	for <grub-devel@gnu.org>; Tue, 4 Nov 2008 16:18:06 -0200
Received: from [9.18.253.73] (dyn536766.br.ibm.com [9.18.253.73])
	by d24av02.br.ibm.com (8.12.11.20060308/8.12.11) with ESMTP id
	mA4II5Ei003195; Tue, 4 Nov 2008 16:18:06 -0200
From: Manoel <mrabran@linux.vnet.ibm.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1225815138.15410.19.camel@localhost.localdomain>
References: <1224622323.31194.81.camel@localhost.localdomain>
	<1224784802.9254.56.camel@manoel-laptop>
	<1224788935.16720.38.camel@localhost.localdomain>
	<1224885201.7358.53.camel@manoel-laptop> <1225127982.4991.7.camel@dv>
	<1225814725.6767.20.camel@manoel-laptop>
	<1225815138.15410.19.camel@localhost.localdomain>
Content-Type: text/plain
Date: Tue, 04 Nov 2008 16:18:05 -0200
Message-Id: <1225822685.6767.28.camel@manoel-laptop>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.1 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (tstamp-)
Cc: Carlos Roberto do Nascimento Costa <crncosta@linux.vnet.ibm.com>,
	Hollis Blanchard <hollisb@us.ibm.com>
Subject: PPC64 mlongcall gcc flag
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
X-List-Received-Date: Tue, 04 Nov 2008 18:18:16 -0000

I did this patch to add a  gcc flag to the modules compilation. Is that
the correct place to put this flag?

Also I would like to know what the command "cursor-on" and "cursor-off"
do in OLPC firmware (they dont exist in PowerPC firmware). 
How can I attain the same funcionality in PowerPC machine? Or is it
unnecessary in PowerPC firmware?


-- 
Best Regards,

Manoel Abranches <mrabran@linux.vnet.ibm.com>
IBM Linux Technology Center Brazil



