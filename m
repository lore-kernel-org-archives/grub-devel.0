Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EuGqb-0008Bf-Uh
	for mharc-grub-devel@gnu.org; Wed, 04 Jan 2006 17:11:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EuGqY-0008BB-7D
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:11:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EuGqU-0008Ag-RT
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:11:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EuGqU-0008AB-3S
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:11:02 -0500
Received: from [70.85.101.37] (helo=lax.l-calh-stingco.net)
	by monty-python.gnu.org with esmtp
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA:24) (Exim 4.34) id 1EuGrx-0002P6-2P
	for grub-devel@gnu.org; Wed, 04 Jan 2006 17:12:33 -0500
Received: from h54.c17.b96.tor.eicat.ca ([66.96.17.54] helo=[192.168.0.105])
	by lax.l-calh-stingco.net with esmtpsa (TLSv1:RC4-SHA:128)
	(Exim 4.52) id 1EuGoj-00025g-4S
	for grub-devel@gnu.org; Wed, 04 Jan 2006 16:09:13 -0600
Mime-Version: 1.0 (Apple Message framework v746.2)
Content-Transfer-Encoding: 7bit
Message-Id: <A9669FCD-AA42-4C55-8F67-EA5F1F4A618C@brucemaudesign.com>
Content-Type: text/plain; charset=US-ASCII; delsp=yes; format=flowed
To: The development of GRUB 2 <grub-devel@gnu.org>
From: Mark Guertin <guertin@brucemaudesign.com>
Date: Wed, 4 Jan 2006 17:09:11 -0500
X-Mailer: Apple Mail (2.746.2)
X-AntiAbuse: This header was added to track abuse,
	please include it with any abuse report
X-AntiAbuse: Primary Hostname - lax.l-calh-stingco.net
X-AntiAbuse: Original Domain - gnu.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - brucemaudesign.com
X-Source: 
X-Source-Args: 
X-Source-Dir: 
Subject: download page needs update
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
X-List-Received-Date: Wed, 04 Jan 2006 22:11:08 -0000

hey all

The docs for downloading grub2 need a small update ( http:// 
www.gnu.org/software/grub/grub-2-download.en.html )

savannah's anon access has changed, did a bit of digging and found  
the info, it's now pserver

so the current line:

cvs -z3 -d:ext:anoncvs@savannah.gnu.org:/cvsroot/grub co grub2

should be changed to:

cvs -z3 -d:pserver:anonymous@cvs.sv.gnu.org:/cvsroot/grub co grub2


I added this info temporarily to the wiki page at: http:// 
grub.enbug.org/TestingOnPowerPC  -- which can probably go away once  
the download page is updated.

Mark


