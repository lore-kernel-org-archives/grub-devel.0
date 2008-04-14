Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JlNUq-0004ip-Ka
	for mharc-grub-devel@gnu.org; Mon, 14 Apr 2008 08:09:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JlNUp-0004hT-EJ
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:09:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JlNUo-0004f7-10
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:09:15 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JlNUn-0004f3-PI
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:09:13 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JlNUm-0000UE-AX
	for grub-devel@gnu.org; Mon, 14 Apr 2008 08:09:13 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JlNUl-00019I-9J
	for grub-devel@gnu.org; Mon, 14 Apr 2008 14:09:11 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JlNUL-0006SM-IF
	for grub-devel@gnu.org; Mon, 14 Apr 2008 14:08:45 +0200
Date: Mon, 14 Apr 2008 14:08:45 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080414120845.GA24784@thorin>
References: <20080326220948.xw0fmregqocog0s0@webmail.spamcop.net>
	<20080413110842.GB20737@thorin> <1208135351.5319.16.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1208135351.5319.16.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Native CD test results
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
X-List-Received-Date: Mon, 14 Apr 2008 12:09:15 -0000

On Sun, Apr 13, 2008 at 09:09:11PM -0400, Pavel Roskin wrote:
> 
> But we could use -Werror-implicit-function-declaration for the compilers
> that understand it.  Missing declarations can cause some pretty weird
> errors.

They do :-(

I'm fine with your proposed change.  Does anyone object?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


