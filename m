Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HkHUG-0005Tt-Vo
	for mharc-grub-devel@gnu.org; Sat, 05 May 2007 06:27:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HkHUF-0005SY-O6
	for grub-devel@gnu.org; Sat, 05 May 2007 06:27:35 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HkHUF-0005R8-2h
	for grub-devel@gnu.org; Sat, 05 May 2007 06:27:35 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HkHUE-0005Ql-T7
	for grub-devel@gnu.org; Sat, 05 May 2007 06:27:34 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HkHNU-0000OY-RX
	for grub-devel@gnu.org; Sat, 05 May 2007 06:20:36 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HkHNT-0004f2-21; Sat, 05 May 2007 12:20:35 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HkHOZ-0007LP-Ks; Sat, 05 May 2007 12:21:43 +0200
Date: Sat, 5 May 2007 12:21:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070505102143.GB27895@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: Luca Capello <luca@pca.it>, 390473-forwarded@bugs.debian.org
Subject: grub.cfg parser doesn't fail gracefuly on syntax error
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
X-List-Received-Date: Sat, 05 May 2007 10:27:36 -0000


As reported by Luca Capello in Debian BTS:

The following grub.cfg menuentry has a syntax error.  However, grub won't
display an error message and let you continue.  Instead, it will start an
infin loop, rendering the machine unbootable:

  menuentry "test" { $ }

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


