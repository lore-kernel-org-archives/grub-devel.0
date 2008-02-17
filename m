Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JQjvH-0001Xf-3z
	for mharc-grub-devel@gnu.org; Sun, 17 Feb 2008 08:51:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JQjvE-0001XM-Um
	for grub-devel@gnu.org; Sun, 17 Feb 2008 08:51:12 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JQjvD-0001XA-Ib
	for grub-devel@gnu.org; Sun, 17 Feb 2008 08:51:12 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JQjvD-0001X7-Cw
	for grub-devel@gnu.org; Sun, 17 Feb 2008 08:51:11 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JQjvC-0007aq-VH
	for grub-devel@gnu.org; Sun, 17 Feb 2008 08:51:11 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JQjuv-00032R-NU
	for grub-devel@gnu.org; Sun, 17 Feb 2008 14:50:54 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JQjsd-0004FZ-76
	for grub-devel@gnu.org; Sun, 17 Feb 2008 14:48:31 +0100
Date: Sun, 17 Feb 2008 14:48:31 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080217134831.GC15576@thorin>
References: <47B4BE63.5050703@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47B4BE63.5050703@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Detect line wrap and ESC in pager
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
X-List-Received-Date: Sun, 17 Feb 2008 13:51:13 -0000

On Thu, Feb 14, 2008 at 11:19:15PM +0100, Christian Franke wrote:
> The pager=1 setting is not effective for files with very long (or no) lines.
> This patch fixes this and allows to disable the pager with ESC.
> The latter is useful in conjunction with the "abort cat command" patch.

Why not with 'q|Q' ?  Then it would be consistent with less(1)

Or it could even handle both...

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


