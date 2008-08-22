Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KWWAC-0002Cx-PL
	for mharc-grub-devel@gnu.org; Fri, 22 Aug 2008 08:54:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KWWAB-0002Ca-9l
	for grub-devel@gnu.org; Fri, 22 Aug 2008 08:54:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KWWA9-0002CK-8Y
	for grub-devel@gnu.org; Fri, 22 Aug 2008 08:54:46 -0400
Received: from [199.232.76.173] (port=42220 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KWWA9-0002CH-2h
	for grub-devel@gnu.org; Fri, 22 Aug 2008 08:54:45 -0400
Received: from aybabtu.com ([69.60.117.155]:48588)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KWWA8-0001kN-P7
	for grub-devel@gnu.org; Fri, 22 Aug 2008 08:54:44 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KWW17-0001pe-4X
	for grub-devel@gnu.org; Fri, 22 Aug 2008 14:45:25 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KWW8r-0005IV-It
	for grub-devel@gnu.org; Fri, 22 Aug 2008 14:53:25 +0200
Date: Fri, 22 Aug 2008 14:53:25 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080822125325.GA20330@thorin>
References: <1217518526.3641.33.camel@fz-deb.local>
	<1218662214.4063.0.camel@fz.local> <87ej4s1u9z.fsf@xs4all.nl>
	<1219401976.4450.30.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1219401976.4450.30.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] add support for GRUB_GFXMODE variable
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
X-List-Received-Date: Fri, 22 Aug 2008 12:54:47 -0000

On Fri, Aug 22, 2008 at 12:46:16PM +0200, Felix Zielcke wrote:
> Am Mittwoch, den 13.08.2008, 23:26 +0200 schrieb Marco Gerards:
> > >> 2008-07-31  Felix Zielcke  <fzielcke@z-51.de>
> > >>         
> > >> 	* util/update-grub.in (GRUB_GFXMODE): Export variable.
> > >> 	* util/grub.d/00_header.in: Allow the administrator to change default 
> > >> 	gfxmode via ${GRUB_GFXMODE}.
> > 
> > This is Roberts domain ;-)
> > 
> 
> Hello Robert :)
> *ping*
> I still haven't hear anything from you,
> does this look okay or not?

Seems fine.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


