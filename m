Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IQKzy-0001di-Ef
	for mharc-grub-devel@gnu.org; Wed, 29 Aug 2007 06:42:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IQKzw-0001c0-UE
	for grub-devel@gnu.org; Wed, 29 Aug 2007 06:42:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IQKzv-0001aA-EL
	for grub-devel@gnu.org; Wed, 29 Aug 2007 06:42:08 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IQKzv-0001Zs-3A
	for grub-devel@gnu.org; Wed, 29 Aug 2007 06:42:07 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IQKzu-0001C1-M3
	for grub-devel@gnu.org; Wed, 29 Aug 2007 06:42:06 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1IQKzs-0005L4-Fu; Wed, 29 Aug 2007 12:42:05 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1IQKzb-0001Ym-I5; Wed, 29 Aug 2007 12:41:47 +0200
Date: Wed, 29 Aug 2007 12:41:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070829104147.GA5929@thorin>
References: <20070721142514.5925ce05.kevin@lacqui.com>
	<20070826213601.af4c80b6.dn.tlp@gmx.net>
	<20070828100605.GA8000@thorin>
	<20070828175447.f2f2616f.dn.tlp@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20070828175447.f2f2616f.dn.tlp@gmx.net>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Cc: kevin@lacqui.com
Subject: Re: [PATCH] Build issues with parallel make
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
X-List-Received-Date: Wed, 29 Aug 2007 10:42:09 -0000

On Tue, Aug 28, 2007 at 05:54:47PM +0200, Simon Peter wrote:
> > Btw, could you please include a ChangeLog entry with your patch?
> 
> Sure. The new version (including aforementioned fixes) against latest
> CVS head is attached.

+       * genmk.rb: Added support for finer-grained dependency
+       control: Source files can depend on headers now. Fixes parallel
+       make dependency problems.
+       * conf/i386-pc.rmk: Added proper source file dependencies for
+       grub-setup and grub-probe.
+       * conf/i386-efi.rmk: Dito.
+       * conf/powerpc-ieee1275.rmk: Dito.

There was a minor problem.  ChangeLog entries should describe the actual
changes, rather than their effect.  I fixed this for you.

Thank you!

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


