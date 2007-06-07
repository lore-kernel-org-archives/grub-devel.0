Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwLnK-0006Jx-E3
	for mharc-grub-devel@gnu.org; Thu, 07 Jun 2007 13:29:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwLnI-0006JS-F2
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:29:08 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwLnG-0006IY-N2
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:29:07 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HwLnG-0006IK-2j
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:29:06 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HwLnF-0004rJ-Fb
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:29:05 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HwLnE-0000PI-BD
	for grub-devel@gnu.org; Thu, 07 Jun 2007 19:29:04 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HwLnj-0006Mh-Gp
	for grub-devel@gnu.org; Thu, 07 Jun 2007 19:29:35 +0200
Date: Thu, 7 Jun 2007 19:29:35 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070607172935.GB24117@aragorn>
References: <466A581F.4060504@raulete.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <466A581F.4060504@raulete.net>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: grub2 miscelanea questions (1/2)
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
X-List-Received-Date: Thu, 07 Jun 2007 17:29:09 -0000

On Sat, Jun 09, 2007 at 09:34:55AM +0200, adrian15 wrote:
> 6) Compulsory Argument dilemma
> ================================	
> If I run help I can seen things like this:
> 	
> ls [-f|-l|-s] NAME
> 
> and
> 
> [ EXPRESSION ]
> 
> 
> If [ ] means optional it should also mean optional in the case of the
> test alias [ .!!!

Yes, this is inconsistent, but both bracket sets come from very stablished
usage (the [ command at least is ancient).  Also, this inconsistency is not
specific to GRUB, and cannot be fixed without adding another (IMHO worse)
inconsistency, which is not being analogous to the GNU command-line
environment.

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


