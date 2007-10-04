Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IdXiH-000841-22
	for mharc-grub-devel@gnu.org; Thu, 04 Oct 2007 16:54:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IdXiF-00083G-D7
	for grub-devel@gnu.org; Thu, 04 Oct 2007 16:54:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IdXiD-00082z-Pg
	for grub-devel@gnu.org; Thu, 04 Oct 2007 16:54:26 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IdXiD-00082t-Lg
	for grub-devel@gnu.org; Thu, 04 Oct 2007 16:54:25 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IdXiD-0007RX-7r
	for grub-devel@gnu.org; Thu, 04 Oct 2007 16:54:25 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IdXiB-00049f-Kx
	for grub-devel@gnu.org; Thu, 04 Oct 2007 22:54:24 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IdXhm-0006GP-Mk
	for grub-devel@gnu.org; Thu, 04 Oct 2007 22:53:58 +0200
Date: Thu, 4 Oct 2007 22:53:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071004205358.GC23726@thorin>
References: <1191479331.2427.0.camel@mobile.box.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1191479331.2427.0.camel@mobile.box.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: multiboot code asking for stubs-32.h under x86-64?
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
X-List-Received-Date: Thu, 04 Oct 2007 20:54:27 -0000

On Thu, Oct 04, 2007 at 08:28:51AM +0200, Julio Meca Hansen wrote:
> 
> How can I cleanly compile grub2 without this error? grub-1.95 compiles
> just fine, but not the cvs version, so something must have changed since
> that...

If the bug is not obvious, sounds like a regression test [1] would be helpful.

[1] e.g. see http://www.winehq.org/site/docs/winedev-guide/x1344

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


