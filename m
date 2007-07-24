Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IDL2t-0004u0-Ej
	for mharc-grub-devel@gnu.org; Tue, 24 Jul 2007 10:07:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IDL2s-0004tv-H8
	for grub-devel@gnu.org; Tue, 24 Jul 2007 10:07:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IDL2q-0004ti-UH
	for grub-devel@gnu.org; Tue, 24 Jul 2007 10:07:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IDL2q-0004tf-Rc
	for grub-devel@gnu.org; Tue, 24 Jul 2007 10:07:24 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IDL2q-0007EM-9W
	for grub-devel@gnu.org; Tue, 24 Jul 2007 10:07:24 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IDL2R-0008M7-TS
	for grub-devel@gnu.org; Tue, 24 Jul 2007 16:07:00 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IDL55-0006Nq-3A
	for grub-devel@gnu.org; Tue, 24 Jul 2007 16:09:43 +0200
Date: Tue, 24 Jul 2007 16:09:43 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070724140943.GA24390@aragorn>
References: <JLMXNM$DFEB6C036BD038EF9A61DB2967428865@libero.it>
	<46A51FC8.8050402@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <46A51FC8.8050402@gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: Re: Implentation of password and lock commands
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
X-List-Received-Date: Tue, 24 Jul 2007 14:07:26 -0000

On Mon, Jul 23, 2007 at 11:38:16PM +0200, Julien RANC wrote:
> Hi everyone,
> 
> I am currently trying to get involved actively in the Grub 2 
> development. I decided to start by (re)implementing the commands 
> "password" and "lock" from Grub Legacy, that are currently missing in 
> Grub 2.
> 
> For now, I can successfully set a password in the grub.cfg file, read 
> it, retrieve it, and block access to command line and edition mode until 
> the password is verified. This seems to me a good start :)
> 
> I hope I will have a first patch to propose in the weeks to come.

Nice.  Perhaps you could send what you have now so that others (esp the
maintainers) can comment on it?

> As I 
> am in the beginning of this implementation, I was wondering if there was 
> anything more than what was implemented in Grub Legacy that was 
> required, wished, or though about concerning this matter ? All comments 
> and suggestions are indeed welcomed.

Debian has a list of things that are needed to replace GRUB Legacy as the
default bootloader:

  http://wiki.debian.org/GrubTransition

There's also this command list comparison, which may provide some indication:

  http://grub.enbug.org/CommandList

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


