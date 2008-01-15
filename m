Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEoRO-0004mr-7w
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEoRM-0004lT-I1
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:04 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEoRI-0004hv-VR
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:04 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEoRI-0004ho-Ht
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:00 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEoRI-0001Te-E1
	for grub-devel@gnu.org; Tue, 15 Jan 2008 11:15:00 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEoRG-0005BM-L2
	for grub-devel@gnu.org; Tue, 15 Jan 2008 17:14:59 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEoPf-00074P-Ip
	for grub-devel@gnu.org; Tue, 15 Jan 2008 17:13:19 +0100
Date: Tue, 15 Jan 2008 17:13:19 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115161319.GA14019@thorin>
References: <20080113203041.GA25702@thorin> <1200320439.13534.4.camel@dv>
	<20080114142731.GA28109@thorin>
	<20080114234930.i3cws167e68c8osc@webmail.spamcop.net>
	<20080115121257.GF31275@thorin> <20080115122218.GG31275@thorin>
	<20080115094119.foaqlgzcaogckwsw@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080115094119.foaqlgzcaogckwsw@webmail.spamcop.net>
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
X-List-Received-Date: Tue, 15 Jan 2008 16:15:04 -0000

On Tue, Jan 15, 2008 at 09:41:19AM -0500, Pavel Roskin wrote:
> Quoting Robert Millan <rmh@aybabtu.com>:
> 
> >On Tue, Jan 15, 2008 at 01:12:57PM +0100, Robert Millan wrote:
> >>
> >>Ok.  Checked in the first one.  I'll complete the second now.
> >
> >Here.  Please can you test?
> 
> It's working fine for me.  I don't see any difference.

Thank you.   Committed now.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


