Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IjgKv-0002Wf-0x
	for mharc-grub-devel@gnu.org; Sun, 21 Oct 2007 15:19:45 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IjgKt-0002TL-5N
	for grub-devel@gnu.org; Sun, 21 Oct 2007 15:19:43 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IjgKr-0002QV-Fg
	for grub-devel@gnu.org; Sun, 21 Oct 2007 15:19:42 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IjgKr-0002QH-Ai
	for grub-devel@gnu.org; Sun, 21 Oct 2007 15:19:41 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IjgKr-00065L-2K
	for grub-devel@gnu.org; Sun, 21 Oct 2007 15:19:41 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IjgKo-00015f-UR
	for grub-devel@gnu.org; Sun, 21 Oct 2007 21:19:39 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IjgKj-0000yV-8x
	for grub-devel@gnu.org; Sun, 21 Oct 2007 21:19:33 +0200
Date: Sun, 21 Oct 2007 21:19:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071021191932.GA3239@thorin>
References: <471B84B5.2030702@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <471B84B5.2030702@t-online.de>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] startup.S does not find includes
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
X-List-Received-Date: Sun, 21 Oct 2007 19:19:43 -0000

On Sun, Oct 21, 2007 at 06:56:21PM +0200, Christian Franke wrote:
> Hi,
> 
> some recent checkin appearently introduces the following regression:
> 
> Compilation fails if configure'd outside of $(srcdir).
> #include "kern/i386/realmode.S" and "kern/i386/loader.S" fail in startup.S.

Uhm I just noticed that previously existing #includes have relative paths,
e.g.:

  #include "lzo1x.S"

Perhaps I should have done the same instead of adding new include dirs.

Thoughts?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


