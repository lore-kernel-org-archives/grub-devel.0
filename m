Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KjxZq-0004ov-Kf
	for mharc-grub-devel@gnu.org; Sun, 28 Sep 2008 10:48:50 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KjxZp-0004oa-Hj
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:48:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KjxZm-0004o1-RE
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:48:49 -0400
Received: from [199.232.76.173] (port=47539 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KjxZm-0004nu-Ma
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:48:46 -0400
Received: from aybabtu.com ([69.60.117.155]:40298)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KjxZm-0004jd-Ex
	for grub-devel@gnu.org; Sun, 28 Sep 2008 10:48:46 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KjxMw-0007m2-7d
	for grub-devel@gnu.org; Sun, 28 Sep 2008 16:35:31 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KjxXs-0006qR-Aw
	for grub-devel@gnu.org; Sun, 28 Sep 2008 16:46:48 +0200
Date: Sun, 28 Sep 2008 16:46:48 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080928144648.GB26133@thorin>
References: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Bug-fix elf.c powerpc ieee1275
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
X-List-Received-Date: Sun, 28 Sep 2008 14:48:49 -0000

On Mon, Sep 29, 2008 at 12:42:36AM +1000, peter cros wrote:
> Hi,
> 
> There is a bug in /kern/elf.c/ (target powerpc, platform ieee1275),
> causing load linux to fail on my powerpc64 g5 and ibook g4 32bit.
> 
> Here is a diff of the fix I found necessary for rev 1878 (bug has existed in
> previous versions).
> 
> It was a one liner -
> 
> diff -pu grubsvn/kern grubtry/kern/elf.c
> ---------------------------------------------
> --- grubsvn/kern/elf.c    2008-09-28 17:27:56.000000000 +1000
> +++ grubtry/kern/elf.c    2008-09-28 23:16:38.000000000 +1000
> @@ -234,7 +234,7 @@ grub_elf32_load (grub_elf_t _elf, grub_e
> 
>      if (load_hook && load_hook (phdr, &load_addr))
>        return 1;
> -    load_addr = phdr->p_paddr;
> +/** pxwdebug - not required -  load_addr = phdr->p_paddr; **/

Hi,

Thanks for pointing this out.  Unless someone understands your change,
we'd need you to explain why this line isn't necessary, and why it was
causing trouble.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


