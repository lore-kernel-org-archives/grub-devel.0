Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JtOFF-0000VX-Cz
	for mharc-grub-devel@gnu.org; Tue, 06 May 2008 10:34:17 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JtOFD-0000Sf-Ck
	for grub-devel@gnu.org; Tue, 06 May 2008 10:34:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JtOFB-0000PL-8d
	for grub-devel@gnu.org; Tue, 06 May 2008 10:34:14 -0400
Received: from [199.232.76.173] (port=40511 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JtOFB-0000P1-06
	for grub-devel@gnu.org; Tue, 06 May 2008 10:34:13 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JtOFA-0004z9-IK
	for grub-devel@gnu.org; Tue, 06 May 2008 10:34:12 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JtOF3-0002w0-6A
	for grub-devel@gnu.org; Tue, 06 May 2008 16:34:11 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JtOEE-0006Gj-8F
	for grub-devel@gnu.org; Tue, 06 May 2008 16:33:14 +0200
Date: Tue, 6 May 2008 16:33:14 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080506143314.GA23773@thorin>
References: <48086495.1c365e0a.2f2f.107f@mx.google.com>
	<1208542846.6642.30.camel@dukephillips.omgwallhack.org>
	<20080419113401.GA22920@thorin>
	<200804262258.14459.Chris.Knadle@coredump.us>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200804262258.14459.Chris.Knadle@coredump.us>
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
X-List-Received-Date: Tue, 06 May 2008 14:34:15 -0000

On Sat, Apr 26, 2008 at 10:58:14PM -0400, Chris Knadle wrote:
> 
>    I think you're right about TPM, Robert.  :-/
> 
>    I recently acquired a laptop that came with a TPM chip; thankfully I was 
> aware of what TPM was indended to be used for and had read warnings on the 
> matter from privacy advocates.  The laptop came with Vista preloaded, which 
> asked a vague [and perhaps intentionally misleading] question, something 
> along the lines of: "This device has a TPM chip which has not yet been 
> activated, would you like to activate it now?  It will help security if you 
> do."  [To which I answered NO.]
> 
>    And in the BIOS settings, sure enough there are some TPM feature settings 
> that are very clearly not to the benefit of the user/owner:
> 
>    Security Reporting Options: (each below has enable/disable option)
>       BIOS ROM String Reporting
>       ESCD Reporting
>       CMOS Reporting
>       NVRAM Reporting
>       SMBIOS Reporting
>    Clear Security Chip (enable/disable)
>       Note says: "It will not be possible to access already-encrypted data
>                   after these keys are cleared"
> 
>    I think it's pretty clear that the intent is to report the above 
> information to the OS manufacturer rather than to the user or owner.

I'm not sure if this is what you found.  Maybe it's too early, but it's
certainly something that I expect seeing in the near future.  When EFI
starts being deployed out there, new firmware implementations will have
the capability to spy on you all by themselves, since they can trap all
memory accesses and come with a networking stack they can use to call home.

Really scary...

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


