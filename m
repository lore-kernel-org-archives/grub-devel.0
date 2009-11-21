Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBpyH-00044b-8W
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 08:25:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBpyF-00043M-Ds
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:25:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBpyA-00040c-QX
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:25:47 -0500
Received: from [199.232.76.173] (port=50160 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBpyA-00040U-JS
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:25:42 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:39836 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NBpy9-0004FX-9q
	for grub-devel@gnu.org; Sat, 21 Nov 2009 08:25:41 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBpy8-0001AL-0B
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:25:40 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1NBpy7-0002hO-Fn
	for grub-devel@gnu.org; Sat, 21 Nov 2009 14:25:39 +0100
Date: Sat, 21 Nov 2009 14:25:39 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091121132539.GC17544@thorin>
References: <20091119222257.GA1189@pina.cat> <20091120133620.GA5413@thorin>
	<4B07D189.7000302@gmail.com> <20091121115051.GB20456@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091121115051.GB20456@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: grub-mkrescue and hard links
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 21 Nov 2009 13:25:47 -0000

On Sat, Nov 21, 2009 at 11:50:51AM +0000, Carles Pina i Estany wrote:
> 
> Hello,
> 
> On Nov/21/2009, Vladimir '??-coder/phcoder' Serbinenko wrote:
> 
> > On a side note: when I did:
> > ./grub-mkrescue -o grub.iso overlay
> > it added a directory named overlay to iso. E.g: I had a folder
> > overlay/boot instead of /boot on iso
> 
> for me too. Yesterday I did then:
> ./grub-mkrescue -o grub.iso overlay/*
> 
> I don't know if Robret did on purpose or not. I forgot to ask.

It wasn't on purpose.  But I think I fixed this on my last commit (ironically,
this wasn't on purpose either).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


