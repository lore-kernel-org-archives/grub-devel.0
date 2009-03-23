Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LlnCe-0003zO-RP
	for mharc-grub-devel@gnu.org; Mon, 23 Mar 2009 12:40:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LlnCd-0003yu-71
	for grub-devel@gnu.org; Mon, 23 Mar 2009 12:40:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LlnCY-0003xK-No
	for grub-devel@gnu.org; Mon, 23 Mar 2009 12:40:42 -0400
Received: from [199.232.76.173] (port=43230 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LlnCY-0003xF-JL
	for grub-devel@gnu.org; Mon, 23 Mar 2009 12:40:38 -0400
Received: from c60.cesmail.net ([216.154.195.49]:17317)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_ARCFOUR_SHA1:16)
	(Exim 4.60) (envelope-from <proski@gnu.org>) id 1LlnCX-0008C9-Tr
	for grub-devel@gnu.org; Mon, 23 Mar 2009 12:40:38 -0400
Received: from unknown (HELO smtprelay2.cesmail.net) ([192.168.1.112])
	by c60.cesmail.net with ESMTP; 23 Mar 2009 12:40:33 -0400
Received: from [192.168.0.22] (static-72-92-88-10.phlapa.fios.verizon.net
	[72.92.88.10])
	by smtprelay2.cesmail.net (Postfix) with ESMTPSA id 2173E34C6D
	for <grub-devel@gnu.org>; Mon, 23 Mar 2009 12:40:56 -0400 (EDT)
From: Pavel Roskin <proski@gnu.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <49C51549.3050200@gmail.com>
References: <49C51549.3050200@gmail.com>
Content-Type: text/plain
Date: Mon, 23 Mar 2009 12:40:31 -0400
Message-Id: <1237826431.25031.13.camel@mj>
Mime-Version: 1.0
X-Mailer: Evolution 2.24.5 (2.24.5-1.fc10) 
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: grub-mkimage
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
X-List-Received-Date: Mon, 23 Mar 2009 16:40:43 -0000

On Sat, 2009-03-21 at 12:26 -0400, Rev. Mr. Gary Meerschaert wrote:
> I am getting an error from grub-mkimage. The error is:
> 
> grub-mkimage: error: diskboot.img is not one sector size
> 
> Does anyone know how I can get this fixed? I am a newbee with grub 
> internals, and I don't have a clue as to ho to size the progam.

First of all, please specify the version of GRUB.  I suggest that you
use the current code from Subversion.  I cannot reproduce your problem
with the current code.

Then check if the problem is in grub-mkimage or in diskboot.img.  If
diskboot.img is 512 bytes long, then grub-mkimage is wrong.  If
diskboot.img is not 512 bytes long, then the problem is in diskboot.img.

In any case, please describe your environment, such as the compiler
version, the arguments to the configure script and whatever else may be
needed for others to reproduce your problem.

-- 
Regards,
Pavel Roskin


