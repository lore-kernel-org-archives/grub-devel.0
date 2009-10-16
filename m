Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Myrgt-0003ZO-1s
	for mharc-grub-devel@gnu.org; Fri, 16 Oct 2009 14:38:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Myrgq-0003WS-WB
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:38:13 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Myrgm-0003P6-0i
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:38:12 -0400
Received: from [199.232.76.173] (port=50125 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Myrgl-0003Ou-R2
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:38:07 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:58675 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Myrgl-0006Hg-Ax
	for grub-devel@gnu.org; Fri, 16 Oct 2009 14:38:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Myrgj-0002UX-RH
	for grub-devel@gnu.org; Fri, 16 Oct 2009 20:38:06 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Myrgj-0001r3-5c
	for grub-devel@gnu.org; Fri, 16 Oct 2009 20:38:05 +0200
Date: Fri, 16 Oct 2009 20:38:05 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20091016183805.GE7037@thorin>
References: <4AD8514E.2040304@gmail.com> <4AD87D15.7060408@gmail.com>
	<20091016160156.GA4986@nubol.oskuro.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091016160156.GA4986@nubol.oskuro.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Refuse to install on XFS destroying its superblock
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
X-List-Received-Date: Fri, 16 Oct 2009 18:38:13 -0000

On Fri, Oct 16, 2009 at 06:01:56PM +0200, Jordi Mallach wrote:
> On Fri, Oct 16, 2009 at 04:03:01PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> > +  if (memcmp (tmp_img, "XFSB", 4) == 0)
> > +    grub_util_error ("Can't install on XFS.");
> 
> Can this error message give some more detail on what the problem is?

I suggest something like:

  grub_util_warn ("Refusing to overwrite XFS meta-data.");

This is more informative, and with grub_util_warn() user has an opportunity to
override it if she knows what she's doing.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


