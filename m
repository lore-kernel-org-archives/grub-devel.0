Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJoLv-0005v1-Qj
	for mharc-grub-devel@gnu.org; Tue, 29 Jan 2008 06:10:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJoLu-0005uN-LD
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:10:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJoLr-0005tA-Nn
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:10:06 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJoLr-0005t3-JW
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:10:03 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJoLr-0002OH-CK
	for grub-devel@gnu.org; Tue, 29 Jan 2008 06:10:03 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JJoLo-0001E8-CF; Tue, 29 Jan 2008 12:10:02 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JJoK7-0005qA-Cq; Tue, 29 Jan 2008 12:08:15 +0100
Date: Tue, 29 Jan 2008 12:08:15 +0100
From: Robert Millan <rmh@aybabtu.com>
To: tgingold@free.fr
Message-ID: <20080129110815.GB21934@thorin>
References: <20080128160905.GA2739@saphi> <20080128165504.GB9715@thorin>
	<20080129051252.GA2504@saphi> <20080129091736.GG30048@thorin>
	<1201602681.479f00799cde3@imp.free.fr>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201602681.479f00799cde3@imp.free.fr>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: IA64 port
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
X-List-Received-Date: Tue, 29 Jan 2008 11:10:06 -0000

On Tue, Jan 29, 2008 at 11:31:21AM +0100, tgingold@free.fr wrote:
> > util/i386/efi/grub-mkimage.c already generates PE, right?  Why a different
> > way to handle this?  Sound like it'd be more consistent to either use elf2pe
> > on both or share the same grub-mkimage.  What do you think?
> 
> Having only one implementation is for sure a goal.  But there are many
> differences between the two implementations:
> 
> * grub-mkimage can only handle PE and I386.
> * grub-mkimage can put modules image in a section.
> * elf2pe can generate PE and PE+ and read I386 or IA64 ELF.
> 
> Enhancing grub-mkimage is not a small work as there are a lot of 32 bits types.
> And in any case we have to test the two implementations (doable).
> 
> In my opinion, there is no need to hurry here.  The both implementations work,
> they do slightly different job, do not require maintainance and we can do
> the merge later.

No objection from me.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


