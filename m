Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBp3G-0007EM-LZ
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 07:26:54 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBp3E-0007DI-W0
	for grub-devel@gnu.org; Sat, 21 Nov 2009 07:26:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBp39-0007BV-Pv
	for grub-devel@gnu.org; Sat, 21 Nov 2009 07:26:52 -0500
Received: from [199.232.76.173] (port=57100 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBp39-0007BS-Nf
	for grub-devel@gnu.org; Sat, 21 Nov 2009 07:26:47 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:42593 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NBp39-0003ik-D3
	for grub-devel@gnu.org; Sat, 21 Nov 2009 07:26:47 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NBp34-00011Q-39; Sat, 21 Nov 2009 13:26:42 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NBp33-0004WY-IM; Sat, 21 Nov 2009 13:26:41 +0100
Date: Sat, 21 Nov 2009 13:26:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091121122641.GA17322@thorin>
References: <4B07158F.2020404@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B07158F.2020404@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: Colin D Bennett <colin@gibibit.com>
Subject: Re: gfxmenu available in experimental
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
X-List-Received-Date: Sat, 21 Nov 2009 12:26:53 -0000

On Fri, Nov 20, 2009 at 11:17:51PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Hello, all. After various delays with various cause I'm proud to
> announce the availability of Colin's gfxmenu into experimental branch of
> grub2.

Very nice!  Thanks Vladimir for reviewing this; and Colin, thank you very much
for your contribution to GRUB.

> Example menu is available at
> http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz . It's not yet
> decided whether central repository for themes will be created.

There could be an official GRUB theme, which would go in our Bazaar repository,
and maybe also a separate  Debian theme (Felix and I need to discuss about
what we like best).  And I guess other distros will want to have their own
branding.

Other than that, it'd be good to have some central facility that could be
used by theme authors.  I'm not sure what kind of resource would be good,
but our Bazaar is NOT the right place.

Perhaps someone who's got more experience with artwork communities could
provide some advice?

Then again, perhaps we don't have to drive this ourselves, and if we do nothing
theme communities for GRUB will eventually take shape elsewhere.

> 3) Forbid your kids to do it. New generation of Free Software devs is
> welcome

Heh.  I guess I need to write some first ;-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


