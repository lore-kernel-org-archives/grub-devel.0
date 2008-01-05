Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JB7rr-0000Hu-Ni
	for mharc-grub-devel@gnu.org; Sat, 05 Jan 2008 07:11:11 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JB7rq-0000H1-Cv
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:11:10 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JB7rp-0000Eu-4S
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:11:09 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JB7rp-0000Eg-1L
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:11:09 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JB7ro-0000zB-U5
	for grub-devel@gnu.org; Sat, 05 Jan 2008 07:11:09 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JB7ri-0002tl-Jd
	for grub-devel@gnu.org; Sat, 05 Jan 2008 13:11:03 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JB7qP-0005Q4-Kn
	for grub-devel@gnu.org; Sat, 05 Jan 2008 13:09:41 +0100
Date: Sat, 5 Jan 2008 13:09:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080105120941.GE20032@thorin>
References: <20080101124728.GA30417@thorin>
	<200801050234.38903.okuji@enbug.org>
	<20080105114936.GD19370@thorin>
	<200801051303.41887.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200801051303.41887.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: opening new context (was: [PATCH] allow user-configurable
	menucolor)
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
X-List-Received-Date: Sat, 05 Jan 2008 12:11:10 -0000

On Sat, Jan 05, 2008 at 01:03:41PM +0100, Yoshinori K. Okuji wrote:
> > Anyway, I wouldn't want to spend much time discussing this.  I assume my
> > proposed change (propagating read/write hooks for global/exported
> > variables) sounds fine?
> 
> Yes.

Ok, committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


