Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MXieG-0008Jz-Gu
	for mharc-grub-devel@gnu.org; Sun, 02 Aug 2009 17:31:20 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MXieE-0008JM-GR
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:31:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MXie9-0008He-Tw
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:31:18 -0400
Received: from [199.232.76.173] (port=55222 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MXie9-0008HZ-Lt
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:31:13 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:38185 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MXie9-0005Ez-9P
	for grub-devel@gnu.org; Sun, 02 Aug 2009 17:31:13 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MXie7-0003V1-PM
	for grub-devel@gnu.org; Sun, 02 Aug 2009 23:31:12 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MXie7-0003wj-6P
	for grub-devel@gnu.org; Sun, 02 Aug 2009 23:31:11 +0200
Date: Sun, 2 Aug 2009 23:31:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090802213111.GB15139@thorin>
References: <20090731144632.GA14036@thorin> <4A7337AE.5020505@t-online.de>
	<20090801142523.GB22989@thorin> <4A745A06.4010604@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4A745A06.4010604@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-pe2elf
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
X-List-Received-Date: Sun, 02 Aug 2009 21:31:19 -0000

On Sat, Aug 01, 2009 at 05:06:46PM +0200, Christian Franke wrote:
> Robert Millan wrote:
>> On Fri, Jul 31, 2009 at 08:27:58PM +0200, Christian Franke wrote:
>>   
>>>> First of all, I'm worried that we have discussions to decide things and they
>>>> are later forgotten or ignored.  Bean, please can you provide some explanation
>>>> on what happened?
>>>>
>>>> Also, I think this commit should be reverted (at least the part that adds
>>>> grub-pe2elf).        
>>> I would regret this. Then you could also revert all my Cygwin related 
>>>  additions (some also included in Bean's r1726) because these no 
>>> longer  make much sense unless someone fixes BFD or maintains a ELF 
>>> toolchain  for Cygwin.
>>>     
>>
>> But we supported Cygwin before grub-pe2elf.  What has changed?
>>
>>   
>
> Since ~r1584, util/grub-* could be build and run on Cygwin. Commit r1726  
> added support to build kernel and modules on Cygwin.

There has to be more to it.  I know you were using GRUB on Cygwin before
that commit.  Was this kludge being used since the beginning?  What are
the other options?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


