Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOtRR-0002W9-NF
	for mharc-grub-devel@gnu.org; Tue, 12 Feb 2008 06:36:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOtRQ-0002Vg-64
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:36:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOtRO-0002VE-Bm
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:36:47 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOtRO-0002VB-8s
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:36:46 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOtRN-0004Nb-UV
	for grub-devel@gnu.org; Tue, 12 Feb 2008 06:36:46 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOtRL-0002Rj-62
	for grub-devel@gnu.org; Tue, 12 Feb 2008 12:36:45 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOtPX-00055E-Q7
	for grub-devel@gnu.org; Tue, 12 Feb 2008 12:34:51 +0100
Date: Tue, 12 Feb 2008 12:34:51 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080212113451.GB19144@thorin>
References: <20080212005113.nlirwi2ko4gkg80s@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080212005113.nlirwi2ko4gkg80s@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Rename update-grub to grub-update?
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
X-List-Received-Date: Tue, 12 Feb 2008 11:36:48 -0000

On Tue, Feb 12, 2008 at 12:51:13AM -0500, Pavel Roskin wrote:
> Hello!
> 
> All grub binaries installed in $prefix/bin and $prefix/sbin start with  
> "grub-" except mbchk and update-grub.  mbchk is probably not meant to  
> be grub specific, but update-grub is.
> 
> I think it would be logical to rename update-grub to grub-update.  
> Objections?

I picked this name for historical reasons, since it was aimed at replacing
a Debian-specific script that performed the same functionality.

Calling it "update-grub" has a big advantage: for many GRUB Legacy users,
when seeing a script called like this they will instantly know what it
does.

That aside, I agree the name is quite unfortunate.  What would you think of
postponing this untill GRUB Legacy has been replaced?  It's already a big leap
to migrate from GRUB Legacy to GRUB 2;  I suggest we don't make it bigger yet.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


