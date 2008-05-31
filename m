Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K2TIY-0005qJ-OK
	for mharc-grub-devel@gnu.org; Sat, 31 May 2008 11:47:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K2TIX-0005qD-0i
	for grub-devel@gnu.org; Sat, 31 May 2008 11:47:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K2TIW-0005q1-1U
	for grub-devel@gnu.org; Sat, 31 May 2008 11:47:12 -0400
Received: from [199.232.76.173] (port=56309 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K2TIV-0005py-Ou
	for grub-devel@gnu.org; Sat, 31 May 2008 11:47:11 -0400
Received: from aybabtu.com ([69.60.117.155]:40334)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K2TIV-00021s-J6
	for grub-devel@gnu.org; Sat, 31 May 2008 11:47:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K2THx-0005Mm-Ax
	for grub-devel@gnu.org; Sat, 31 May 2008 17:46:37 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K2TII-0000WO-M9
	for grub-devel@gnu.org; Sat, 31 May 2008 17:46:58 +0200
Date: Sat, 31 May 2008 17:46:58 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080531154658.GB14263@thorin>
References: <200805311642.14955.michael@gorven.za.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200805311642.14955.michael@gorven.za.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] vt100 cursor on and off sequences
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
X-List-Received-Date: Sat, 31 May 2008 15:47:13 -0000

On Sat, May 31, 2008 at 04:42:14PM +0200, Michael Gorven wrote:
> I've been testing GRUB using the serial terminal and noticed that there was no 
> cursor (and that my terminal window also lost its cursor after running GRUB). 
> I looked into this today and found that the escape sequences for turning the 
> cursor on and off were the wrong way round. The attached patch fixes this so 
> that the serial terminal now has a cursor :-)

Committed; thanks!

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


