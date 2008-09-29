Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KkKFG-0008Bz-Qc
	for mharc-grub-devel@gnu.org; Mon, 29 Sep 2008 11:01:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KkKFF-0008B7-2l
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:01:05 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KkKFE-0008Ac-De
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:01:04 -0400
Received: from [199.232.76.173] (port=58978 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KkKFE-0008AZ-AP
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:01:04 -0400
Received: from aybabtu.com ([69.60.117.155]:50414)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KkKFE-0006KK-2T
	for grub-devel@gnu.org; Mon, 29 Sep 2008 11:01:04 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KkK2I-0001qS-FO
	for grub-devel@gnu.org; Mon, 29 Sep 2008 16:47:42 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KkKDP-0003Qe-CQ
	for grub-devel@gnu.org; Mon, 29 Sep 2008 16:59:11 +0200
Date: Mon, 29 Sep 2008 16:59:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080929145911.GB12979@thorin>
References: <20080926081627.GA8732@pina.cat> <20080926083411.GA8845@pina.cat>
	<1222427611.4210.1.camel@fz.local> <20080926121909.GB9530@pina.cat>
	<20080928133907.GC23805@thorin> <20080928214954.GB5259@pina.cat>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080928214954.GB5259@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: localization of Grub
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
X-List-Received-Date: Mon, 29 Sep 2008 15:01:05 -0000

On Sun, Sep 28, 2008 at 11:49:54PM +0200, Carles Pina i Estany wrote:
> >   - gettextise the util tools, so they can be translated as normal
> >   programs.
> 
> ok! (I guess/hope that will be more "burocratic" work than new work)

It _is_ technical work I think, but less fun than the other part :-/

> I don't expect to have time until 22th October (aprox.). I have more
> interest in the second part (it's "newer") than first part, but first
> part has a practical and fast effects with (I think) less investment.

The second part also builds on the first, to some extent.  I.e. if you want
to test gettext support in GRUB itself, you need some strings to translate,
and these are provided by the .mo files which are only built if the build
system supports that, etc.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


