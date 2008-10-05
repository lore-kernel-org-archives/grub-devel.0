Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KmRJi-0006vq-3U
	for mharc-grub-devel@gnu.org; Sun, 05 Oct 2008 06:58:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KmRJg-0006uM-M2
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:58:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KmRJd-0006sO-2Q
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:58:21 -0400
Received: from [199.232.76.173] (port=56912 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KmRJc-0006sE-Jr
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:58:20 -0400
Received: from aybabtu.com ([69.60.117.155]:51265)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KmRJc-0008Nk-A8
	for grub-devel@gnu.org; Sun, 05 Oct 2008 06:58:20 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KmR65-000469-9u
	for grub-devel@gnu.org; Sun, 05 Oct 2008 12:44:22 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KmRHi-0003pE-Aa
	for grub-devel@gnu.org; Sun, 05 Oct 2008 12:56:22 +0200
Date: Sun, 5 Oct 2008 12:56:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081005105622.GB5541@thorin>
References: <20080928200814.GA20816@thorin>
	<460f92b70809290131g5f1ffb7rc1bb32589ea971a8@mail.gmail.com>
	<20080929150739.GC12979@thorin>
	<ca0f59980809291015t3c04dbb5g8aa91d8aeb56e0a8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980809291015t3c04dbb5g8aa91d8aeb56e0a8@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: strange iso9660 bug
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
X-List-Received-Date: Sun, 05 Oct 2008 10:58:25 -0000

On Tue, Sep 30, 2008 at 01:15:21AM +0800, Bean wrote:
> 
> Hi,
> 
> Rockridge is supported in iso9660. However, the image file has three
> namespaces, iso9660, joliet and rockridge. Currently, the priority is:
> 
> joliet > rockridge > iso9660
> 
> So only files in joliet is showed.
> 
> It's possible to change priority, but what if we need to access files
> in the other namespace ? Perhaps we can control it with variables, for
> example: disable_joliet, disable_rockridge, etc.

Sounds fine to me.  But I'd also change the default priorities so that they
match with those in isoinfo, linux, grub legacy, etc.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


