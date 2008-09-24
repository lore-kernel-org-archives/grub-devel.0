Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiXKa-0007a7-27
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 12:35:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiXKX-0007Zs-Ut
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:35:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiXKW-0007ZU-Iz
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:35:09 -0400
Received: from [199.232.76.173] (port=41376 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiXKW-0007ZR-A6
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:35:08 -0400
Received: from aybabtu.com ([69.60.117.155]:58163)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiXKW-0000ZT-8B
	for grub-devel@gnu.org; Wed, 24 Sep 2008 12:35:08 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiX86-00046k-1w
	for grub-devel@gnu.org; Wed, 24 Sep 2008 18:22:18 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiXIo-0000uJ-S3
	for grub-devel@gnu.org; Wed, 24 Sep 2008 18:33:22 +0200
Date: Wed, 24 Sep 2008 18:33:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924163322.GA31610@thorin>
References: <20080920203745.GA27562@pina.cat> <20080924103424.GK6973@thorin>
	<20080924160724.GA10087@pina.cat>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="17pEHd4RhPHOinZp"
Content-Disposition: inline
In-Reply-To: <20080924160724.GA10087@pina.cat>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Menu control for NPAGE and PPAGE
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
X-List-Received-Date: Wed, 24 Sep 2008 16:35:10 -0000


--17pEHd4RhPHOinZp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Sep 24, 2008 at 06:07:24PM +0200, Carles Pina i Estany wrote:
> 
> New patch is attached. I also improved some other thing.
> 
> Feedback is welcomed :-)

There seems to be an off-by-one problem.  Try with the attached grub.cfg.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."

--17pEHd4RhPHOinZp
Content-Type: text/plain; charset=us-ascii
Content-Disposition: attachment; filename="grub.cfg"

menuentry 1 {
	blah
}
menuentry 2 {
	blah
}
menuentry 3 {
	blah
}
menuentry 4 {
	blah
}
menuentry 5 {
	blah
}
menuentry 6 {
	blah
}
menuentry 7 {
	blah
}
menuentry 8 {
	blah
}
menuentry 9 {
	blah
}
menuentry 10 {
	blah
}
menuentry 11 {
	blah
}

--17pEHd4RhPHOinZp--


