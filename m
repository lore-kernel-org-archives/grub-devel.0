Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IKEZP-0002At-JV
	for mharc-grub-devel@gnu.org; Sun, 12 Aug 2007 10:37:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IKEZO-0002AJ-9g
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:37:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IKEZM-00029o-S8
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:37:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IKEZM-00029g-KQ
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:37:28 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IKEZM-0002gG-9k
	for grub-devel@gnu.org; Sun, 12 Aug 2007 10:37:28 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IKEZG-0004uG-0C
	for grub-devel@gnu.org; Sun, 12 Aug 2007 16:37:22 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IKEdB-0000cL-3t
	for grub-devel@gnu.org; Sun, 12 Aug 2007 16:41:25 +0200
Date: Sun, 12 Aug 2007 16:41:25 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070812144125.GB2260@aragorn>
References: <8c0c43de0708120719u7f233aa3l6d0be015fd23f7a2@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8c0c43de0708120719u7f233aa3l6d0be015fd23f7a2@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: rescue mode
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
X-List-Received-Date: Sun, 12 Aug 2007 14:37:30 -0000

On Sun, Aug 12, 2007 at 10:19:14AM -0400, Alex Roman wrote:
> Is there any way to find out what is causing GRUB2 to enter rescue mode?

I generally try to get normal.mod loaded by hand, and in the process usually
something preventing that is found, which reveals the cause.

I'm not sure if there's a better method.  Maybe GRUB should be made more
verbose when entering rescue mode.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


