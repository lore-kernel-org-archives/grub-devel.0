Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNosR-0001kG-HA
	for mharc-grub-devel@gnu.org; Sat, 09 Feb 2008 07:32:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNosP-0001jE-Ec
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:32:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNosO-0001iK-4G
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:32:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNosN-0001iG-OH
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:32:11 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNosN-0001zP-Nz
	for grub-devel@gnu.org; Sat, 09 Feb 2008 07:32:11 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNosM-0000c6-5p
	for grub-devel@gnu.org; Sat, 09 Feb 2008 13:32:10 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNoqp-0000fT-FX
	for grub-devel@gnu.org; Sat, 09 Feb 2008 13:30:35 +0100
Date: Sat, 9 Feb 2008 13:30:35 +0100
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080209123035.GA970@thorin>
References: <20080208212900.GA30078@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080208212900.GA30078@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] manpages for everything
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
X-List-Received-Date: Sat, 09 Feb 2008 12:32:13 -0000

On Fri, Feb 08, 2008 at 10:29:00PM +0100, Robert Millan wrote:

> 2008-02-08  Robert Millan  <rmh@aybabtu.com>
> 
> 	* configure.ac: Probe for `help2man'.
> 	* Makefile.in (builddir): New variable.
> 	(HELP2MAN): Likewise.  Set to `true' when @HELP2MAN@ doesn't provide it.
> 	(install-local): For every executable
> 	utility or script that is installed, invoke $(HELP2MAN) to install a
> 	manpage based on --help output.
> 
> 	* util/i386/pc/grub-install.in: Move down `update-grub_lib' sourcing, so
> 	that it doesn't prevent --help from working in build tree.
> 
> 	* util/i386/pc/grub-mkrescue.in (usage): Replace `grub-devel@gnu.org'
> 	with `bug-grub@gnu.org'.
> 	* util/powerpc/ieee1275/grub-mkrescue.in (usage): Likewise.
> 	* util/update-grub.in (usage): New function.
> 	Implement proper argument check, with support for --help and --version
> 	(as well as existing -y).

Committed, with some minor corrections.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


