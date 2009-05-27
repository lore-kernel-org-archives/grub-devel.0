Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M9Jmb-0005El-7S
	for mharc-grub-devel@gnu.org; Wed, 27 May 2009 10:07:05 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M9JmY-0005B1-9r
	for grub-devel@gnu.org; Wed, 27 May 2009 10:07:02 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M9JmS-00054N-UW
	for grub-devel@gnu.org; Wed, 27 May 2009 10:07:01 -0400
Received: from [199.232.76.173] (port=41007 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M9JmS-00053l-KC
	for grub-devel@gnu.org; Wed, 27 May 2009 10:06:56 -0400
Received: from treacle.ucs.ed.ac.uk ([129.215.16.102]:60133)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <James.Jarvis@ed.ac.uk>) id 1M9JmR-0006pX-TT
	for grub-devel@gnu.org; Wed, 27 May 2009 10:06:56 -0400
Received: from lmtp1.ucs.ed.ac.uk (lmtp1.ucs.ed.ac.uk [129.215.149.64])
	by treacle.ucs.ed.ac.uk (8.13.8/8.13.4) with ESMTP id n4RE64JV001513
	for <grub-devel@gnu.org>; Wed, 27 May 2009 15:06:09 +0100 (BST)
Received: from emperor.ucs.ed.ac.uk (emperor.ucs.ed.ac.uk [194.81.249.143])
	by lmtp1.ucs.ed.ac.uk (8.13.8/8.13.7) with ESMTP id n4RE5xfv016692
	for <grub-devel@gnu.org>; Wed, 27 May 2009 15:06:04 +0100 (BST)
Message-ID: <4A1D48C7.5090407@ed.ac.uk>
Date: Wed, 27 May 2009 15:05:59 +0100
From: James Jarvis <James.Jarvis@ed.ac.uk>
User-Agent: Thunderbird 2.0.0.19 (X11/20090107)
MIME-Version: 1.0
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-Edinburgh-Scanned: at treacle.ucs.ed.ac.uk
	with MIMEDefang 2.60, Sophie, Sophos Anti-Virus, Clam AntiVirus
X-Scanned-By: MIMEDefang 2.60 on 129.215.16.102
X-Scanned-By: MIMEDefang 2.52 on 129.215.149.64
Content-Disposition: inline
X-detected-operating-system: by monty-python.gnu.org: Solaris 10 (beta)
Subject: More trials with grub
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
X-List-Received-Date: Wed, 27 May 2009 14:07:03 -0000

Conscious that I am not a developer but it is useful to get feedback on 
the project I have outlined progress mad so far with * to indicate 
questions/discussion points.

I have been building a fat grub2 (using the fatglue.py script from rEFIT 
project) to use on Intel Macs (mac mini; iMac 8,1; iMac 9,1 etc). This 
works on both 32 and 64 bits architectures. Because the modules don't 
work as fat files I tend to use a monolithic grub image. (FWIW, the idea 
is to have a utility boot CD to pass out to our field operators.)

* Is there mileage in having the modules (when insertion is attempted to 
not only try to insert <modpath>/name.mod but also <modpath>/name.<arch>.mod

Incidentally I have checked that I can insert the non-fat modules from 
the fat grub2 monolithic image.

I have managed to have it boot from CD but it always chokes when trying 
to find the grub.cfg on the CD - even though I have the required 
filesystems in the monolithic grub image. I see in the README CD support 
is not there yet however if someone has that working, tips would be 
appreciated.

Thanks for a great product,

James

-- 
The University of Edinburgh is a charitable body, registered in
Scotland, with registration number SC005336.



