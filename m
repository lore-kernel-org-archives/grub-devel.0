Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1L69n6-00010C-PB
	for mharc-grub-devel@gnu.org; Fri, 28 Nov 2008 15:18:16 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1L69n5-0000zu-He
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:18:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1L69n5-0000zh-10
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:18:15 -0500
Received: from [199.232.76.173] (port=52208 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1L69n4-0000ze-RP
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:18:14 -0500
Received: from aybabtu.com ([69.60.117.155]:37143)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1L69n4-0004xE-Gx
	for grub-devel@gnu.org; Fri, 28 Nov 2008 15:18:14 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1L69k5-00083y-F8
	for grub-devel@gnu.org; Fri, 28 Nov 2008 21:15:09 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1L69mS-0003Hm-E5
	for grub-devel@gnu.org; Fri, 28 Nov 2008 21:17:36 +0100
Date: Fri, 28 Nov 2008 21:17:36 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081128201736.GH7980@thorin>
References: <1227885703.7095.16.camel@manoel-laptop>
	<20081128195939.GE7980@thorin>
	<1227903072.19951.1.camel@manoel-laptop>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1227903072.19951.1.camel@manoel-laptop>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: ld option --build-id=none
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
X-List-Received-Date: Fri, 28 Nov 2008 20:18:15 -0000

On Fri, Nov 28, 2008 at 06:11:12PM -0200, Manoel Rebelo Abranches wrote:
> But it is only passed in modules compilation. I need it when creating
> kernel.elf as well.

I assume we want this for every *_elf target?  Then we shouldn't be restricting
it to modules (perhaps this comes from the assumption that only modules use
ELF, which is true on i386-pc)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


