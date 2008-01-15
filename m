Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEkgu-0002Kb-OK
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 07:14:52 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEkgs-0002IH-IV
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:14:50 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEkgq-0002Fs-QT
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:14:50 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEkgq-0002Fg-J5
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:14:48 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEkgq-00082G-A4
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:14:48 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEkgo-0004od-97
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:14:47 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEkf3-0008U1-Iv
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:12:57 +0100
Date: Tue, 15 Jan 2008 13:12:57 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115121257.GF31275@thorin>
References: <20080113203041.GA25702@thorin> <1200320439.13534.4.camel@dv>
	<20080114142731.GA28109@thorin>
	<20080114234930.i3cws167e68c8osc@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080114234930.i3cws167e68c8osc@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix endianess in IEEE-1275 integer properties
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
X-List-Received-Date: Tue, 15 Jan 2008 12:14:50 -0000

On Mon, Jan 14, 2008 at 11:49:30PM -0500, Pavel Roskin wrote:
> Quoting Robert Millan <rmh@aybabtu.com>:
> 
> >>> Again, some testing on Apple/IBM/Genesi hardware would be nice.
> >>
> >>It doesn't apply cleanly,
> >
> >It depends on my previous patch, "restrict parsing of `available'".
> 
> Applied both, everything is fine on PowerMac G3.

Ok.  Checked in the first one.  I'll complete the second now.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


