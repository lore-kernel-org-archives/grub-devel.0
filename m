Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KhRzU-0004pp-2I
	for mharc-grub-devel@gnu.org; Sun, 21 Sep 2008 12:40:56 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KhRzS-0004pX-7p
	for grub-devel@gnu.org; Sun, 21 Sep 2008 12:40:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KhRzO-0004nj-Ag
	for grub-devel@gnu.org; Sun, 21 Sep 2008 12:40:53 -0400
Received: from [199.232.76.173] (port=43463 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KhRzO-0004nY-2v
	for grub-devel@gnu.org; Sun, 21 Sep 2008 12:40:50 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:57133)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KhRzM-0002um-Cc
	for grub-devel@gnu.org; Sun, 21 Sep 2008 12:40:49 -0400
Received: from [85.180.63.225] (e180063225.adsl.alicedsl.de [85.180.63.225])
	by mrelayeu.kundenserver.de (node=mrelayeu0) with ESMTP (Nemesis)
	id 0MKwh2-1KhRzK2iJy-0007XI; Sun, 21 Sep 2008 18:40:46 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1221414487.4662.5.camel@fz.local>
References: <20080822125823.GC20330@thorin> <1219410801.4450.56.camel@fz.local>
	<1220050444.11557.11.camel@fz.local>
	<1220051014.7979.6.camel@dv> <1220088538.10913.9.camel@fz.local>
	<1220148681.7450.14.camel@dv> <1220353928.4101.26.camel@fz.local>
	<1220355051.5555.9.camel@dv> <1220552460.18782.43.camel@fz.local>
	<1220911350.4142.4.camel@fz.local>  <20080908223211.GA19076@thorin>
	<1220947788.4222.3.camel@fz.local>  <1221080802.9695.9.camel@dv>
	<1221414487.4662.5.camel@fz.local>
Content-Type: text/plain
Date: Sun, 21 Sep 2008 18:40:45 +0200
Message-Id: <1222015245.4080.4.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19U/QBsKNQQZfcb5Tp9LLbLLnAyVMob7iJoPvL
	h+sAGIQB3/72FU96KxVr+R0MJPSCH91H4JknRkzUAduwbR0/4B
	11c4YQkDUCRFhmxu2n56YziVVnnF056
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6? (barebone, rare!)
Subject: Re: [RFC] DISTLIST and gendistlist.sh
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
X-List-Received-Date: Sun, 21 Sep 2008 16:40:54 -0000

Am Sonntag, den 14.09.2008, 19:48 +0200 schrieb Felix Zielcke:
> Am Mittwoch, den 10.09.2008, 17:06 -0400 schrieb Pavel Roskin:
> 
> > I'm fine with this, but it would be great to hear from Okuji, since he
> > is making the releases.
> 
> Yes, again something both maintainers should look at. But if I
> understood Marco correctly then he actually wants to make the 1.97
> release.
> Okuji seems to be hard to reach currently.

As short-term solution I have now just commited that autogen.sh calls
gendistlist.sh



