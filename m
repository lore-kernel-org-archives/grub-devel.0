Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEl05-00039Z-TH
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 07:34:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEl04-00039U-Hh
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:34:40 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEl02-00039I-8x
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:34:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEl02-00039F-35
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:34:38 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEl01-0002kc-OS
	for grub-devel@gnu.org; Tue, 15 Jan 2008 07:34:37 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEl00-0004t6-M4
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:34:37 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEkyP-0000Gv-TN
	for grub-devel@gnu.org; Tue, 15 Jan 2008 13:32:57 +0100
Date: Tue, 15 Jan 2008 13:32:57 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115123257.GB924@thorin>
References: <20080113203041.GA25702@thorin> <87lk6r1daf.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87lk6r1daf.fsf@xs4all.nl>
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
X-List-Received-Date: Tue, 15 Jan 2008 12:34:40 -0000

On Tue, Jan 15, 2008 at 01:30:48PM +0100, Marco Gerards wrote:
> Robert Millan <rmh@aybabtu.com> writes:
> 
> > Integer properties are always in big endian.  This (incomplete) patch is my
> > suggested approach to deal with this.  I'd like to receive input about it
> > before I complete it (checking all calls to grub_ieee1275_get_property
> > through GRUB and replacing with grub_ieee1275_get_integer_property when
> > appropiate).
> 
> It looks fine to me.  The Changelog entry is still missing.

Check my last mail!

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


