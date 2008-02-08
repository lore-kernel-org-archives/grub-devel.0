Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JNbzn-0007II-Qp
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2008 17:46:59 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JNbzm-0007Hq-GJ
	for grub-devel@gnu.org; Fri, 08 Feb 2008 17:46:58 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JNbzl-0007HQ-2R
	for grub-devel@gnu.org; Fri, 08 Feb 2008 17:46:58 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JNbzk-0007HI-Rg
	for grub-devel@gnu.org; Fri, 08 Feb 2008 17:46:56 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JNbzk-0005ll-LD
	for grub-devel@gnu.org; Fri, 08 Feb 2008 17:46:56 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JNbzi-0007nf-CM
	for grub-devel@gnu.org; Fri, 08 Feb 2008 23:46:55 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JNby2-0004HM-DC
	for grub-devel@gnu.org; Fri, 08 Feb 2008 23:45:10 +0100
Date: Fri, 8 Feb 2008 23:45:10 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080208224510.GB12839@thorin>
References: <47ACA35C.6080803@t-online.de> <20080208191743.GB24599@thorin>
	<47ACD19B.8040702@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <47ACD19B.8040702@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Create floppy emulation boot CD with grub-mkimage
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
X-List-Received-Date: Fri, 08 Feb 2008 22:46:59 -0000

On Fri, Feb 08, 2008 at 11:03:07PM +0100, Christian Franke wrote:
> 
> Yes, all of my boot CDs work :-)
> 
> Meantime, I found the problem: cdboot.img was > 512 bytes. I forgot to 
> add the ld script necessary for the Cygwin build (-N does not work). 
> Should have checked this first, sorry.

Is this a remaining patch that was needed for Cygwin?

> Now the CD boots, but the result is interesting:
> 
> Real PC: escape to rescue mode, root=hd31, no (cd0) device, no modules.
> 
> VMWare: same.
> 
> VirtualPC: escape to rescue mode, root=cd15, (cd0) exists, normal mode 
> can be started manually.
> 
> VirtualBox: Works as expected.

Interesting, yes.  But no idea what it means :-(

Maybe Bean will know ...

> >If this is a bug, I think it's better to fix it instead of adding 
> >workarounds.
> 
> Yes, but the patch provides the end-user with a simple way to create a 
> fall back boot CD when the normal boot CD does not work for whatever 
> reason. And the patch does not break anything existing.

You could ask Marco or Okuji and see what they think about it.  If they
agree with you, I'll have to shut up ;-)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


