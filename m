Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MJRDE-0008K0-ES
	for mharc-grub-devel@gnu.org; Wed, 24 Jun 2009 08:04:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MJRDC-0008It-Gv
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:04:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MJRD7-0008Fz-Ak
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:04:21 -0400
Received: from [199.232.76.173] (port=32768 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MJRD7-0008Fs-1h
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:04:17 -0400
Received: from aybabtu.com ([69.60.117.155]:58262)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MJRD6-0008MJ-Fm
	for grub-devel@gnu.org; Wed, 24 Jun 2009 08:04:16 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJQ9v-0004GB-1Q
	for grub-devel@gnu.org; Wed, 24 Jun 2009 12:56:55 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MJRD2-0000NG-L9
	for grub-devel@gnu.org; Wed, 24 Jun 2009 14:04:12 +0200
Date: Wed, 24 Jun 2009 14:04:12 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090624120412.GA1429@thorin>
References: <20090622234859.GA16795@thorin> <1245721895.809.18.camel@mj>
	<20090623115027.GC24028@thorin> <1245791842.3204.8.camel@mj>
	<20090623215507.GA10614@thorin>
	<tlh8h6-i1j.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <tlh8h6-i1j.ln1@ppp121-45-136-118.lns11.adl6.internode.on.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] search -d|--disk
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
X-List-Received-Date: Wed, 24 Jun 2009 12:04:22 -0000

On Wed, Jun 24, 2009 at 12:33:52PM +0930, Arthur Marsh wrote:
>
> Please cc: me when this patch is merged - I'd like to get to the bottom  
> of why:
>
> search --no-floppy --fs-uuid --set bfdeb6d6-0b77-4beb-a63d-bdc3e455b8ea
>
> fails. (See https://savannah.gnu.org/bugs/?26834 )
>
> Being able to only search the correct disk (and produce meaningful  
> debugging output) would help find the source of this problem which  
> prevents automatic booting with GRUB2.

Can't you apply it by hand to do that test?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


