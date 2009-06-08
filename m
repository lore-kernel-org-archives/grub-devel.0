Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MDd8T-00008t-VE
	for mharc-grub-devel@gnu.org; Mon, 08 Jun 2009 07:35:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MDd8R-00008e-UZ
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:35:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MDd8M-00007I-Nl
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:35:26 -0400
Received: from [199.232.76.173] (port=48648 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MDd8M-00007F-Hh
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:35:22 -0400
Received: from nougat.ucs.ed.ac.uk ([129.215.13.205]:61751)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <James.Jarvis@ed.ac.uk>) id 1MDd8M-0007Em-2m
	for grub-devel@gnu.org; Mon, 08 Jun 2009 07:35:22 -0400
Received: from lmtp1.ucs.ed.ac.uk (lmtp1.ucs.ed.ac.uk [129.215.149.64])
	by nougat.ucs.ed.ac.uk (8.13.8/8.13.4) with ESMTP id n58BYx6F013419
	for <grub-devel@gnu.org>; Mon, 8 Jun 2009 12:35:04 +0100 (BST)
Received: from emperor.ucs.ed.ac.uk (emperor.ucs.ed.ac.uk [194.81.249.143])
	by lmtp1.ucs.ed.ac.uk (8.13.8/8.13.7) with ESMTP id n58BYxso021087
	for <grub-devel@gnu.org>; Mon, 8 Jun 2009 12:34:59 +0100 (BST)
Message-ID: <4A2CF763.50105@ed.ac.uk>
Date: Mon, 08 Jun 2009 12:34:59 +0100
From: James Jarvis <James.Jarvis@ed.ac.uk>
User-Agent: Thunderbird 2.0.0.19 (X11/20090107)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Edinburgh-Scanned: at nougat.ucs.ed.ac.uk
	with MIMEDefang 2.60, Sophie, Sophos Anti-Virus, Clam AntiVirus
X-Scanned-By: MIMEDefang 2.60 on 129.215.13.205
X-Scanned-By: MIMEDefang 2.52 on 129.215.149.64
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: echo and hello bug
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
X-List-Received-Date: Mon, 08 Jun 2009 11:35:28 -0000

I have submitted a bug in to the bugzilla at

https://savannah.gnu.org/bugs/?26744

in which hello just hangs.

I have tried a few tests around this to see if I can get any output via 
hello from the command line (from menu pressing C) but I cannot. The 
problem also occurs if I use echo. Any suggestions on how I might try to 
fix this (I am happy to test it)?

The fact that both hello and echo seem to exhibit the same problem 
suggests it is not the input as the former is set as a string in the code.

James



-- 
The University of Edinburgh is a charitable body, registered in
Scotland, with registration number SC005336.



