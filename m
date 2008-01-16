Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JF8e7-0004ox-Mr
	for mharc-grub-devel@gnu.org; Wed, 16 Jan 2008 08:49:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JF8e6-0004nk-0b
	for grub-devel@gnu.org; Wed, 16 Jan 2008 08:49:34 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JF8e2-0004ks-00
	for grub-devel@gnu.org; Wed, 16 Jan 2008 08:49:32 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JF8e1-0004kd-PQ
	for grub-devel@gnu.org; Wed, 16 Jan 2008 08:49:29 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JF8e1-0001Ph-DL
	for grub-devel@gnu.org; Wed, 16 Jan 2008 08:49:29 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JF8dt-00074O-HZ
	for grub-devel@gnu.org; Wed, 16 Jan 2008 14:49:23 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JF8cE-0006x3-64
	for grub-devel@gnu.org; Wed, 16 Jan 2008 14:47:38 +0100
Date: Wed, 16 Jan 2008 14:47:38 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080116134738.GB26595@thorin>
References: <fmavb2$kp5$3@ger.gmane.org> <20080115180919.GC21853@thorin>
	<fmiuqc$vo1$2@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <fmiuqc$vo1$2@ger.gmane.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Using GRUB2 with CoreBoot (formerly known as LinuxBIOS) 3/3:
	grub-mkimage should create streamable ELFs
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
X-List-Received-Date: Wed, 16 Jan 2008 13:49:34 -0000

On Tue, Jan 15, 2008 at 06:42:20PM +0000, Patrick Georgi wrote:
> Am Tue, 15 Jan 2008 19:09:19 +0100 schrieb Robert Millan:
> >   - I heard CoreBoot was deprecating ELF for size reasons.
> Version 3 splits them up, yes. Version 2 will keep ELF.

What do you mean "splits" ?  Is ELF supported as a build option?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


