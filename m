Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JGxy0-0000rI-96
	for mharc-grub-devel@gnu.org; Mon, 21 Jan 2008 09:49:40 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JGxxx-0000om-NN
	for grub-devel@gnu.org; Mon, 21 Jan 2008 09:49:37 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JGxxv-0000mQ-Tc
	for grub-devel@gnu.org; Mon, 21 Jan 2008 09:49:37 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JGxxv-0000mL-Qa
	for grub-devel@gnu.org; Mon, 21 Jan 2008 09:49:35 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JGxxv-0004n2-G8
	for grub-devel@gnu.org; Mon, 21 Jan 2008 09:49:35 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JGxxs-0000bY-EX
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:49:34 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JGxwE-0001O4-Ds
	for grub-devel@gnu.org; Mon, 21 Jan 2008 15:47:50 +0100
Date: Mon, 21 Jan 2008 15:47:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080121144750.GA5269@thorin>
References: <20080114141015.GA27293@thorin>
	<20080114203225.GA21792@nubol.oskuro.net>
	<20080114231855.GA18277@thorin>
	<20080115225435.GA21928@nubol.oskuro.net>
	<878x2jxyc2.fsf@xs4all.nl> <1200925099.15198.16.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1200925099.15198.16.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix flickering timeout message for slow terminals
	(gfxterm)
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
X-List-Received-Date: Mon, 21 Jan 2008 14:49:38 -0000

On Mon, Jan 21, 2008 at 09:18:19AM -0500, Pavel Roskin wrote:
> 
> But I still think it would be an overkill.  Even the Linux kernel
> doesn't offer any translation for its boot messages.

But Linux has no user interface.  Well, other than cmdline params, dmesg
and such, but no real user interface that the majority of users would be
exposed to.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


