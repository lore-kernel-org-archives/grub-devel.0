Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KM3Xm-0008JA-3U
	for mharc-grub-devel@gnu.org; Thu, 24 Jul 2008 12:19:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KM3Xj-0008Hn-EZ
	for grub-devel@gnu.org; Thu, 24 Jul 2008 12:19:51 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KM3Xi-0008H3-C4
	for grub-devel@gnu.org; Thu, 24 Jul 2008 12:19:50 -0400
Received: from [199.232.76.173] (port=51295 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KM3Xh-0008Gh-RF
	for grub-devel@gnu.org; Thu, 24 Jul 2008 12:19:49 -0400
Received: from aybabtu.com ([69.60.117.155]:49642)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KM3Xh-0001Lu-C9
	for grub-devel@gnu.org; Thu, 24 Jul 2008 12:19:49 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KM3Rb-00014U-7i
	for grub-devel@gnu.org; Thu, 24 Jul 2008 18:13:32 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KM3Wa-0006Jd-Om
	for grub-devel@gnu.org; Thu, 24 Jul 2008 18:18:41 +0200
Date: Thu, 24 Jul 2008 18:18:40 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080724161840.GA24143@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: gfxterm distinction between fg color and cursor color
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
X-List-Received-Date: Thu, 24 Jul 2008 16:19:51 -0000


Why does gfxterm make a distinction between foreground color and cursor
color?  Do we really want this?

Currently, the variable-based hooks for changing colors have no effect in
cursor color because of this.

How about supressing separate handling of cursor color, and simply use the
foreground color to draw it?

Or maybe it'd be better to have setcolor() set cursor color implicitly?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


