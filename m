Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Idlr0-0000qk-8R
	for mharc-grub-devel@gnu.org; Fri, 05 Oct 2007 08:00:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Idlqw-0000i4-C9
	for grub-devel@gnu.org; Fri, 05 Oct 2007 08:00:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Idlqp-0000aj-CW
	for grub-devel@gnu.org; Fri, 05 Oct 2007 08:00:18 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Idlqp-0000aM-24
	for grub-devel@gnu.org; Fri, 05 Oct 2007 08:00:15 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Idlqo-0006rK-9K
	for grub-devel@gnu.org; Fri, 05 Oct 2007 08:00:14 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Idlqm-0005MO-Pb
	for grub-devel@gnu.org; Fri, 05 Oct 2007 14:00:13 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IdlqS-0000or-Fm
	for grub-devel@gnu.org; Fri, 05 Oct 2007 13:59:52 +0200
Date: Fri, 5 Oct 2007 13:59:52 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071005115952.GA32297@thorin>
References: <1191479331.2427.0.camel@mobile.box.org>
	<20071004205358.GC23726@thorin>
	<1191534607.2586.5.camel@mobile.box.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1191534607.2586.5.camel@mobile.box.org>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-Detected-Kernel: Genre and OS details not recognized.
Subject: Re: multiboot code asking for stubs-32.h under x86-64?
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
X-List-Received-Date: Fri, 05 Oct 2007 12:00:25 -0000

On Thu, Oct 04, 2007 at 11:50:07PM +0200, Julio Meca Hansen wrote:
> hmm... a regression test? but... the only thing that's not behaving
> properly in my almost-fully-compiled system is the search for
> stubs-32.h, I suppose the correct behaviour would be to search just for
> stubs.h or in the excessive case, for stubs-64.h, but as I have a pure64
> system there's not any presence of 32bit libraries...
> 
> anyway... if grub-1.95 can support journaled ext3 filesystems, it would
> suffice to me, but I'm not sure and I was quite afraid of messing
> something...
> 
> to be honest, I'm not much of an experienced programmer in linux and
> performing a regression tests looks like a bit difficult, and you're
> refering to wine instructions, but my system, to be clear... just needs
> grub2 in order to obtain the 'stage 1' system status, that's...
> 
> just pure console linux, no aditional libraries, not any kind of X
> server, no desktop, and so on... so I need this step successfully
> fulfilled

Why are you compiling GRUB in 64-bit mode then?  It's not supported yet.

Doesn't the build system automaticaly ressort to 32-bit build for you?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


