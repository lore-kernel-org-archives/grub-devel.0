Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mz9Wa-0007uM-OT
	for mharc-grub-devel@gnu.org; Sat, 17 Oct 2009 09:40:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mz9WZ-0007te-3q
	for grub-devel@gnu.org; Sat, 17 Oct 2009 09:40:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mz9WU-0007rF-B8
	for grub-devel@gnu.org; Sat, 17 Oct 2009 09:40:46 -0400
Received: from [199.232.76.173] (port=51853 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mz9WU-0007r9-2H
	for grub-devel@gnu.org; Sat, 17 Oct 2009 09:40:42 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:57687)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1Mz9WT-0000wm-Gi
	for grub-devel@gnu.org; Sat, 17 Oct 2009 09:40:41 -0400
Received: from [85.180.43.35] (e180043035.adsl.alicedsl.de [85.180.43.35])
	by mrelayeu.kundenserver.de (node=mreu2) with ESMTP (Nemesis)
	id 0Ly95N-1MDQh30E7B-0157wG; Sat, 17 Oct 2009 15:40:40 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <20091017125628.GT28534@riva.ucam.org>
References: <4AD9B795.6000201@parallels.com>
	<1255783841.3373.20.camel@fz.local>
	<20091017125628.GT28534@riva.ucam.org>
Content-Type: text/plain; charset="UTF-8"
Date: Sat, 17 Oct 2009 15:40:39 +0200
Message-Id: <1255786839.3373.29.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.28.0 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19yH4eYeWEZc1ufkMjLlVkPKk2Ow1NWcudRcRO
	fCv8vSw9db7mnC++gNLh0dc8DvqP1Ud9nQJBc8Wys7PAY1o1qU
	18IaLGxbm1e0Kd9PYgMfw==
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [patch] incorrect root device while /dev/ on tmpfs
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
X-List-Received-Date: Sat, 17 Oct 2009 13:40:47 -0000

Am Samstag, den 17.10.2009, 13:56 +0100 schrieb Colin Watson:
> On Sat, Oct 17, 2009 at 02:50:41PM +0200, Felix Zielcke wrote:
> > If /dev/disk/by-uuid/abc123 doestn't exit, then this implies
> > that /dev/disk/by-uuid is not a directory.
> 
> I think you are misreading the original patch. Check it again ...
> 

Ok thanks to Vladimir on IRC I got it now.
But I don't think it's a good idea to use root=UUID=
if /dev/disk/by-uuid doestn't exist at all.

The only case I can imagine where this would work, would be booting from
a livecd, chrooting to the installed system, which still has the disk
devices in the static dev so you don't need to bind mount /dev.
But that should be only a one time situation.

If in the then booted system /dev/disk/by-uuid still doesn't exist, I
don't think the initrd supports root=UUID= and then every boot would
fail as long as GRUB_LINUX_DISABLE_UUID=true isn't set.

-- 
Felix Zielcke
Proud Debian Maintainer and GNU GRUB developer



