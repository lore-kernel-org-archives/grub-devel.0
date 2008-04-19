Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JnBRr-0000u3-6E
	for mharc-grub-devel@gnu.org; Sat, 19 Apr 2008 07:41:39 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JnBRo-0000ru-T6
	for grub-devel@gnu.org; Sat, 19 Apr 2008 07:41:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JnBRn-0000qJ-52
	for grub-devel@gnu.org; Sat, 19 Apr 2008 07:41:36 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JnBRm-0000q2-W5
	for grub-devel@gnu.org; Sat, 19 Apr 2008 07:41:35 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JnBRm-00070j-U5
	for grub-devel@gnu.org; Sat, 19 Apr 2008 07:41:35 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JnBRl-0003US-92
	for grub-devel@gnu.org; Sat, 19 Apr 2008 13:41:33 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JnBRI-00066e-9V
	for grub-devel@gnu.org; Sat, 19 Apr 2008 13:41:04 +0200
Date: Sat, 19 Apr 2008 13:41:04 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080419114104.GB22920@thorin>
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
	<20080418112203.GB26239@thorin>
	<1208542846.6642.30.camel@dukephillips.omgwallhack.org>
	<4808e96e.0405560a.5eff.2665@mx.google.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4808e96e.0405560a.5eff.2665@mx.google.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: TPM support with SATA drives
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
X-List-Received-Date: Sat, 19 Apr 2008 11:41:37 -0000

On Fri, Apr 18, 2008 at 08:33:07PM +0200, Laurent Dufréchou wrote:
> So, will grub2 will one day support TPM ? ;)

It doesn't really matter.  GRUB 2 is free software, so if it doesn't support
TPM, someone else will provide a modified version.

We can't stop the evil by refusing to implement it, but at least we can speak
out about it, and let people know that TPMs are inherently designed to restrict
against the legitimate owner of a device.

I once came across this comment on slashdot, which summarises the problem
very well IMHO:

  http://it.slashdot.org/comments.pl?sid=221046&cid=17934808

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


