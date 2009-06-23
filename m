Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJ1ve-0000er-HU
	for mharc-grub-devel@gnu.org; Tue, 23 Jun 2009 05:04:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJ1vb-0000dp-Jv
	for grub-devel@gnu.org; Tue, 23 Jun 2009 05:04:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJ1vX-0000cI-VQ
	for grub-devel@gnu.org; Tue, 23 Jun 2009 05:04:31 -0400
Received: from [199.232.76.173] (port=49794 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJ1vX-0000cA-HW
	for grub-devel@gnu.org; Tue, 23 Jun 2009 05:04:27 -0400
Received: from treacle.ucs.ed.ac.uk ([129.215.16.102]:37679)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <James.Jarvis@ed.ac.uk>) id 1MJ1vW-0007HI-Qe
	for grub-devel@gnu.org; Tue, 23 Jun 2009 05:04:27 -0400
Received: from lmtp1.ucs.ed.ac.uk (lmtp1.ucs.ed.ac.uk [129.215.149.64])
	by treacle.ucs.ed.ac.uk (8.13.8/8.13.4) with ESMTP id n5N93n6N015938
	for <grub-devel@gnu.org>; Tue, 23 Jun 2009 10:03:54 +0100 (BST)
Received: from emperor.ucs.ed.ac.uk (emperor.ucs.ed.ac.uk [194.81.249.143])
	by lmtp1.ucs.ed.ac.uk (8.13.8/8.13.7) with ESMTP id n5N93hUS006783
	for <grub-devel@gnu.org>; Tue, 23 Jun 2009 10:03:48 +0100 (BST)
Message-ID: <4A409A6F.109@ed.ac.uk>
Date: Tue, 23 Jun 2009 10:03:43 +0100
From: James Jarvis <James.Jarvis@ed.ac.uk>
User-Agent: Thunderbird 2.0.0.19 (X11/20090107)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Edinburgh-Scanned: at treacle.ucs.ed.ac.uk
	with MIMEDefang 2.60, Sophie, Sophos Anti-Virus, Clam AntiVirus
X-Scanned-By: MIMEDefang 2.60 on 129.215.16.102
X-Scanned-By: MIMEDefang 2.52 on 129.215.149.64
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: Compile success on Mac iMac8,1 10.5.7 Xcode 3.1.3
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
X-List-Received-Date: Tue, 23 Jun 2009 09:04:31 -0000

Hope this is useful as a test case:

Sucessful build of grub2 on Apple Mac OS X

Grub version: SVN 2364
Model: Imac 8,1
OS: Mac OS X 10.5.7
Boot ROM Version: IM81.00C1.B00
Xcode: 3.1.3
Target: efi, 64 bit version

Resulting efi grub works to boot MacOSX

Caveat: configure gave warning about objconv. Needed to download and 
compile objconv from http://www.agner.org/optimize/ (use g++ line in 
README and install reulting objconv to /usr/bin). Is there an Apple 
equivalent of objconv???

James






-- 
The University of Edinburgh is a charitable body, registered in
Scotland, with registration number SC005336.



