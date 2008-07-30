Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KOK6e-0007El-GJ
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 18:25:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KOK6d-0007Dn-DS
	for grub-devel@gnu.org; Wed, 30 Jul 2008 18:25:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KOK6b-0007BQ-Ht
	for grub-devel@gnu.org; Wed, 30 Jul 2008 18:25:14 -0400
Received: from [199.232.76.173] (port=33647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KOK6b-0007BE-EB
	for grub-devel@gnu.org; Wed, 30 Jul 2008 18:25:13 -0400
Received: from mendel.bio.caltech.edu ([131.215.12.38]:63720)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mathog@caltech.edu>) id 1KOK6b-0005iU-4G
	for grub-devel@gnu.org; Wed, 30 Jul 2008 18:25:13 -0400
Received: from nobody by mendel.bio.caltech.edu with local (Exim 4.63)
	(envelope-from <mathog@caltech.edu>) id 1KOK6Z-0001rB-1d
	for grub-devel@gnu.org; Wed, 30 Jul 2008 15:25:11 -0700
From: "David Mathog" <mathog@caltech.edu>
To: grub-devel@gnu.org
X-Mailer: NeoMail 1.24
X-IPAddress: 131.215.12.39
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Message-Id: <E1KOK6Z-0001rB-1d@mendel.bio.caltech.edu>
Date: Wed, 30 Jul 2008 15:25:11 -0700
X-detected-kernel: by monty-python.gnu.org: Solaris 8 (1)
Subject: Set the menu choice for next reboot without access to conf file?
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
X-List-Received-Date: Wed, 30 Jul 2008 22:25:15 -0000

We have some systems which are remotely administered and dual boot linux
and Windows.  Under linux there is access to the grub config file, but
under Windows there is not.  The default grub menu option boots Windows. 

On linux

  grub-set-default 1

will tell grub to use the 2nd menu option (and so boot linux instead of
Windows)) only for the next boot, so long as the grub config file is
appropriately configured with "default saved".

If this command were applied from Windows would "grub-set-default"
require access to the grub config file, or does grub-set-default just
store an integer somewhere in the MBR, or elsewhere in the first disk track?

Thanks, 

David Mathog
mathog@caltech.edu
Manager, Sequence Analysis Facility, Biology Division, Caltech


