Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Myrbl-0006JN-4I
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 14:32:57 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Myrbj-0006JH-HC
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:32:55 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Myrbf-0006Ii-0q
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:32:55 -0400
Received: from [199.232.76.173] (port=60435 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Myrbe-0006Ic-Un
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:32:50 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45498 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Myrbe-0005MO-Gr
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:32:50 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Myrbc-0002Tq-Hq
	for grub-devel@gnu.org; Fri, 16 Oct 2009 20:32:49 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Myrbb-0001py-UH
	for grub-devel@gnu.org; Fri, 16 Oct 2009 20:32:47 +0200
Date: Fri, 16 Oct 2009 20:32:47 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091016183247.GB7037@thorin>
References: <b2ac5deb0910070652y4ebecc46o7d7cdc1012f9dbcb@mail.gmail.com>
	<1254926336.2818.5.camel@fz.local>
	<b2ac5deb0910120521w5ea01b0eje50500ee46ec878b@mail.gmail.com>
	<b1ebdcad0910121636j5fa9a946o24950fe0148f8d1@mail.gmail.com>
	<20091014164624.GB1739@thorin>
	<ad2655cb0910150944o42c37ed6w3b05d7fddab28733@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ad2655cb0910150944o42c37ed6w3b05d7fddab28733@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Handling multiple cores by GRUB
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
X-List-Received-Date: Fri, 16 Oct 2009 18:32:55 -0000

On Thu, Oct 15, 2009 at 05:44:03PM +0100, James Courtier-Dutton wrote:
> 2009/10/14 Robert Millan <rmh@aybabtu.com>:
> > But I don't think this would be desireable except in very specific situations,
> > and I'm not sure which ones.  Perhaps loading a compressed file would be an
> > example (so that uncompression and disk poll can be done in parallel).
> >
> 
> Not specifically related, but why is grub reading a file from a USB
> stick so slow when compared with say reading the HD.
> I mean slow, it is about 20 times slower here.

Are you using our own driver, or the BIOS' one?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


