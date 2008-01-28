Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJQLV-00012b-CO
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 04:32:05 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJQLT-00012T-7J
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:32:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJQLS-00012H-49
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:32:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJQLR-00012E-V2
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:32:02 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJQLR-0006le-MD
	for grub-devel@gnu.org; Mon, 28 Jan 2008 04:32:01 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJQLQ-0007P0-0s
	for grub-devel@gnu.org; Mon, 28 Jan 2008 10:32:00 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJQJw-0007kO-7b
	for grub-devel@gnu.org; Mon, 28 Jan 2008 10:30:28 +0100
Date: Mon, 28 Jan 2008 10:30:28 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080128093028.GA29689@thorin>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080128090910.GC13368@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: GRUB_MOD_GAP for non-ieee1275 ELF platforms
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
X-List-Received-Date: Mon, 28 Jan 2008 09:32:03 -0000

On Mon, Jan 28, 2008 at 10:09:10AM +0100, Robert Millan wrote:
> > Also, I don't see how GRUB_MOD_GAP would not be defined to 0x8000 for
> > i386-ieee1275 platform considering that
> > include/grub/i386/ieee1275/kernel.h simply includes
> > include/grub/powerpc/ieee1275/kernel.h
> 
> Sounds strange.. I'm wondering that myself.  Will check..

Ah, right.  The problem is not on i386-ieee1275 but on i386-linuxbios,
which uses util/elf/grub-mkimage.c.

So, we define GRUB_MOD_GAP for every port that wants to use ELF ?  Or we
put the fallback only in grub-mkimage.c ?  I don't like either of the
solutions very much :-(

What do you suggest?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


