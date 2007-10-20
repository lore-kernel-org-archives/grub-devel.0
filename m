Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IjNtF-0007oU-Gu
	for mharc-grub-devel@gnu.org; Sat, 20 Oct 2007 19:37:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IjNtD-0007lV-SW
	for grub-devel@gnu.org; Sat, 20 Oct 2007 19:37:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IjNtD-0007kc-DV
	for grub-devel@gnu.org; Sat, 20 Oct 2007 19:37:55 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IjNtD-0007kX-7B
	for grub-devel@gnu.org; Sat, 20 Oct 2007 19:37:55 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IjNtD-0003PE-1E
	for grub-devel@gnu.org; Sat, 20 Oct 2007 19:37:55 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IjNt8-0007ll-UE
	for grub-devel@gnu.org; Sun, 21 Oct 2007 01:37:53 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IjNsf-0002hO-Fl
	for grub-devel@gnu.org; Sun, 21 Oct 2007 01:37:21 +0200
Date: Sun, 21 Oct 2007 01:37:21 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071020233721.GA9939@thorin>
References: <1Ihl95-0ez6x60@fwd32.aul.t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1Ihl95-0ez6x60@fwd32.aul.t-online.de>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] grub2 for Cygwin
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
X-List-Received-Date: Sat, 20 Oct 2007 23:37:56 -0000

On Tue, Oct 16, 2007 at 02:03:35PM +0200, Christian Franke wrote:
> A patch vs. current CVS (cvs co -D "2007-10-16 UTC" ...) is available
> here:
> http://franke.dvrdns.org/cygwin/grub/grub2-20071016-cygwin.patch
> A proposed changelog entry is located in the patch itself
> (Changelog.cygwin).

Could you send it as an attachment?  This way it's easier to comment on
it contextualy.

> - "terminal gfxterm", "videotest" and "vbetest" do not work. Characters
> are not visible. This could also be reproduced when compiled on Linux.

Did you load a font file?  See http://grub.enbug.org/gfxterm

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


