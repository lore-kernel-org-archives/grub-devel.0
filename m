Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZNPI-0004lh-8O
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 07:14:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZNPG-0004lI-Rb
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:14:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZNPB-0004i1-TQ
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:14:42 -0400
Received: from [199.232.76.173] (port=43303 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZNPB-0004hY-6h
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:14:37 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:55635 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MZNPA-0001A1-Ka
	for grub-devel@gnu.org; Fri, 07 Aug 2009 07:14:36 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNP5-0004QB-Tl
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:14:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MZNP5-0001ph-80
	for grub-devel@gnu.org; Fri, 07 Aug 2009 13:14:31 +0200
Date: Fri, 7 Aug 2009 13:14:31 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090807111431.GE6695@thorin>
References: <4A78C925.3010506@sun.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4A78C925.3010506@sun.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: VBE info request bit per Multiboot Specification 1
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
X-List-Received-Date: Fri, 07 Aug 2009 11:14:43 -0000

On Tue, Aug 04, 2009 at 04:49:57PM -0700, Jan Setje-Eilers wrote:
>  <re-send after fixing subscription>
>
>> On Tue, Aug 04, 2009 at 01:37:19PM -0400, Francis Shim wrote:
>>> Hi,
>>>
>>> In the Multiboot specifications (version 1), there is a flag that
>>> the OS Image can set to request that the boot loader provide VBE
>>> information to the OS kernel upon boot up via the Multiboot
>>> Information structure. Legacy GRUB (GRUB1) deos not support this
>>> feature without a patch that is circulating around in OS
>>> development websites;
>>
>> Hi,
>>
>> It's not implemented.  But since you mention that a patched GRUB  
>> Legacy supports it, I assume there are a number of OSes that
>> implement it.
>
>  FWIW, we've got a prototype VESA console for Solaris that uses that
> structure to avoid additional mode switches. In fact, was just looking
> into what this looked like in GRUB 2 when someone pointed this thread
> out to me.
>
>  If the structure is built up compatibly, things should just work.

That's very nice.  I assume it follows the Multiboot spec?  (in theory,
that should suffice, but that's just theory ;-)).

>> Can you provide us with a test case?  This would make an
>> implementation of the GRUB side much easier.
>>
>> Btw, would you like to work on this?  It's not difficult, as we
>> already support something analogous in the Linux loader.
>
>  Unless there's another preferred interface (or someone beats us to it).
> we'll likely end up filling in. Considering the VBE code that's already
> there this is fairly trivial.

Very well!

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


