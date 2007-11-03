Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IoMKa-00034u-1b
	for mharc-grub-devel@gnu.org; Sat, 03 Nov 2007 12:58:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IoMKY-00032T-Cd
	for grub-devel@gnu.org; Sat, 03 Nov 2007 12:58:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IoMKW-00030R-Lf
	for grub-devel@gnu.org; Sat, 03 Nov 2007 12:58:41 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IoMKW-00030O-FW
	for grub-devel@gnu.org; Sat, 03 Nov 2007 12:58:40 -0400
Received: from kuber.nabble.com ([216.139.236.158])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <bounces@nabble.com>) id 1IoMKV-00073K-M0
	for grub-devel@gnu.org; Sat, 03 Nov 2007 12:58:39 -0400
Received: from isper.nabble.com ([192.168.236.156])
	by kuber.nabble.com with esmtp (Exim 4.63)
	(envelope-from <bounces@nabble.com>) id 1IoMKT-0000N8-W6
	for grub-devel@gnu.org; Sat, 03 Nov 2007 09:58:37 -0700
Message-ID: <13554502.post@talk.nabble.com>
Date: Sat, 3 Nov 2007 09:58:37 -0700 (PDT)
From: CurlyCoconutTree <misfitsskatermonkey@yahoo.com>
To: grub-devel@gnu.org
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-Nabble-From: misfitsskatermonkey@yahoo.com
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 3)
Subject: How do I boot a standalone program in grub (a password checker via
 serial input) before allowing grub to continue booting?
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
X-List-Received-Date: Sat, 03 Nov 2007 16:58:42 -0000


How do I boot a standalone program in grub (1.95) (a password checker via
serial input) before allowing grub to continue booting?  I'm trying to
develop a program that will run, stand alone or with the libraries Grub
gives me access to, parse serial data for a password, store the password to
the MBR, then if valid return to Grub to boot windows... I'm not looking for
a solution, I'm just looking for a place to start!  Grub, is pretty poorly
documented and I wouldn't be posting this is there was more (or I could find
more) info on how to develop for GRUB.  I guess I'd be a 'noob'... I hate
using that term... we all have to start from some where.

-C
-- 
View this message in context: http://www.nabble.com/How-do-I-boot-a-standalone-program-in-grub-%28a-password-checker-via-serial-input%29-before-allowing-grub-to-continue-booting--tf4739931.html#a13554502
Sent from the Grub - Dev mailing list archive at Nabble.com.



