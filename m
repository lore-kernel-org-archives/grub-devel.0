Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKuUZ-00045F-1c
	for mharc-grub-devel@gnu.org; Fri, 01 Feb 2008 06:55:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKuUW-00044w-Jl
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:55:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKuUV-00044W-99
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:55:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKuUV-00044T-3p
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:55:31 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKuUU-0004Hg-L7
	for grub-devel@gnu.org; Fri, 01 Feb 2008 06:55:30 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKuUS-0008R5-Dn
	for grub-devel@gnu.org; Fri, 01 Feb 2008 12:55:29 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKuSj-0000OT-U6
	for grub-devel@gnu.org; Fri, 01 Feb 2008 12:53:41 +0100
Date: Fri, 1 Feb 2008 12:53:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080201115341.GC1126@thorin>
References: <60931.201.21.145.69.1201836232.squirrel@webmail.sistemafenix.com.br>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <60931.201.21.145.69.1201836232.squirrel@webmail.sistemafenix.com.br>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Gilberto -Problem Grub2 compilation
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
X-List-Received-Date: Fri, 01 Feb 2008 11:55:33 -0000

On Fri, Feb 01, 2008 at 01:23:52AM -0200, gilberto@sistemafenix.com.br wrote:
> make: *** No rule to make target `/usr/include/asm-i486/errno.h', needed
> by `grub_setup-util_i386_pc_biosdisk.o'.  Stop.

Are the Linux headers installed?  In Debian, you can make sure all standard
build components are installed with `apt-get install build-essential'.  I
don't know about others, but it should be simple too.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


