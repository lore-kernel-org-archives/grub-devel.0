Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ijz7a-0007YA-My
	for mharc-grub-devel@gnu.org; Mon, 22 Oct 2007 11:23:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ijz7Y-0007UP-Mi
	for grub-devel@gnu.org; Mon, 22 Oct 2007 11:23:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ijz7V-0007LZ-3l
	for grub-devel@gnu.org; Mon, 22 Oct 2007 11:23:12 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ijz7U-0007LF-JQ
	for grub-devel@gnu.org; Mon, 22 Oct 2007 11:23:08 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Ijz7U-0007YS-Ad
	for grub-devel@gnu.org; Mon, 22 Oct 2007 11:23:08 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Ijz7Q-0003PF-RU
	for grub-devel@gnu.org; Mon, 22 Oct 2007 17:23:05 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Ijz7K-000689-By
	for grub-devel@gnu.org; Mon, 22 Oct 2007 17:22:58 +0200
Date: Mon, 22 Oct 2007 17:22:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071022152258.GA23548@thorin>
References: <471B84B5.2030702@t-online.de> <20071021191932.GA3239@thorin>
	<471BA984.5020305@t-online.de> <ffi8lg$f3t$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ffi8lg$f3t$1@ger.gmane.org>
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
X-List-Received-Date: Mon, 22 Oct 2007 15:23:13 -0000

On Mon, Oct 22, 2007 at 06:31:22AM -0700, walt wrote:
> Christian Franke wrote:
> >Robert Millan wrote:
> >>On Sun, Oct 21, 2007 at 06:56:21PM +0200, Christian Franke wrote:
> >>>Hi,
> >>>
> >>>some recent checkin appearently introduces the following regression:
> >>>
> >>>Compilation fails if configure'd outside of $(srcdir).
> >>>#include "kern/i386/realmode.S" and "kern/i386/loader.S" fail in 
> >>>startup.S.
> >>
> >>Uhm I just noticed that previously existing #includes have relative 
> >>paths,
> >>e.g.:
> >>
> >>#include "lzo1x.S"
> >>
> >>Perhaps I should have done the same instead of adding new include dirs.
> >>
> >>Thoughts?
> >>
> >
> >For kern/i386/pc/startup.S:
> >
> >#include "../realmode.S" // include pc-independent i386 realmode code
> >
> >Should work without any -I option.
> 
> I considered that, but wouldn't it break compilation when building
> in-tree, ie without an obj directory?

Why would it?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


