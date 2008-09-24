Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KiUqV-0000Vb-8p
	for mharc-grub-devel@gnu.org; Wed, 24 Sep 2008 09:55:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KiUqT-0000Uu-GW
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:55:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KiUqR-0000UH-Tv
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:55:57 -0400
Received: from [199.232.76.173] (port=34421 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KiUqR-0000UA-Js
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:55:55 -0400
Received: from aybabtu.com ([69.60.117.155]:54573)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KiUqR-0002Af-2x
	for grub-devel@gnu.org; Wed, 24 Sep 2008 09:55:55 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KiUe1-0003eH-OJ
	for grub-devel@gnu.org; Wed, 24 Sep 2008 15:43:06 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KiUog-0006MY-SC
	for grub-devel@gnu.org; Wed, 24 Sep 2008 15:54:06 +0200
Date: Wed, 24 Sep 2008 15:54:06 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080924135406.GA24393@thorin>
References: <20080904194559.GG9133@thorin> <1221501383.4278.2.camel@fz.local>
	<48CEA5EB.4000304@nic.fi> <20080917135632.GA23010@thorin>
	<48D114D0.8040509@nic.fi> <1221665040.4339.1.camel@fz.local>
	<20080924094951.GB6973@thorin> <1222254243.4289.0.camel@fz.local>
	<20080924132232.GA22832@thorin> <1222263267.4106.0.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1222263267.4106.0.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] rename update-grub to update-grubcfg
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
X-List-Received-Date: Wed, 24 Sep 2008 13:55:57 -0000

On Wed, Sep 24, 2008 at 03:34:27PM +0200, Felix Zielcke wrote:
> Am Mittwoch, den 24.09.2008, 15:22 +0200 schrieb Robert Millan:
> > On Wed, Sep 24, 2008 at 01:04:03PM +0200, Felix Zielcke wrote:
> > > 	* util/update-grub_lib.in: Make it a stub to `grub-mkconfigig_lib.in'.
> > 
> > Typo (mkconfigig).
> 
> Oh thanks for spotting this. Seems like my concentration isn't that
> great currently :(
> 
> > >      -y)
> > >          echo "$0: warning: Ignoring -y option (no longer needed)." >&2
> > 
> > This option was for compatibility with Debian's update-grub, it's not
> > needed in grub-mkconfig.
> 
> Oh right.
> New patch attached.

Looks fine, it can go in as far as I'm concerned.

Nice work.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


