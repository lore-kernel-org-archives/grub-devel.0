Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JH6ld-0002PQ-5L
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 19:13:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JH6lb-0002NC-DU
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:13:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JH6lW-0002FG-Qg
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:13:27 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JH6lW-0002F6-Nf
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:13:22 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JH6lW-0006WN-Lr
	for grub-devel@gnu.org; Mon, 21 Jan 2008 19:13:22 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JH6lU-0001XU-Mm
	for grub-devel@gnu.org; Tue, 22 Jan 2008 01:13:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JH6k4-00080d-RI
	for grub-devel@gnu.org; Tue, 22 Jan 2008 01:11:52 +0100
Date: Tue, 22 Jan 2008 01:11:52 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080122001152.GA30766@thorin>
References: <94a0ccbc0801211605kf1b82fexa8943beca43e6422@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <94a0ccbc0801211605kf1b82fexa8943beca43e6422@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Re: gfxterm / font from grub.cfg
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
X-List-Received-Date: Tue, 22 Jan 2008 00:13:28 -0000

On Tue, Jan 22, 2008 at 12:05:49AM +0000, Oleg Strikov wrote:
> 
> It's my fault! I've forgotten `insmod font` command first, but..
> Mb i do not understand grub cfg  processing procedure...but i think that we
> should print out smth like `command not found` if it is so?

This is a known bug.  But I thought it was fixed.  Are you running the
latest version?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


