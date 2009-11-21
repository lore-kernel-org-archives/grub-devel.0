Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NBuN9-00042W-2p
	for mharc-grub-devel@gnu.org; Sat, 21 Nov 2009 13:07:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NBuN7-00041x-Rt
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:07:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NBuN3-0003zc-3L
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:07:45 -0500
Received: from [199.232.76.173] (port=48296 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NBuN2-0003zX-QN
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:07:40 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:54064 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1NBuN2-0000QW-DA
	for grub-devel@gnu.org; Sat, 21 Nov 2009 13:07:40 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NBuN0-0001re-1e; Sat, 21 Nov 2009 19:07:38 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>)
	id 1NBuMz-0001IV-1a; Sat, 21 Nov 2009 19:07:37 +0100
Date: Sat, 21 Nov 2009 19:07:37 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091121180737.GA4956@thorin>
References: <4B07158F.2020404@gmail.com> <20091121154357.GA988@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20091121154357.GA988@thorin>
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
X-List-Received-Date: Sat, 21 Nov 2009 18:07:46 -0000

On Sat, Nov 21, 2009 at 04:43:57PM +0100, Robert Millan wrote:
> On Fri, Nov 20, 2009 at 11:17:51PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> > Example menu is available at
> > http://grub.gibibit.com/files/overlay_2009-07-19.tar.gz
> 
> Colin, we would need to know more details about the theme support files.
> 
> Are all the theme files in that tarball written by you?  Which images did
> you make yourself?  I'm specially interested in the terminal-box ones.
> 
> Also, of the files that you made yourself, I'm considering that we could
> use them in order to make a default GRUB theme.  Were they intended to be
> merged in GRUB?  (i.e. can we assume that they are covered under your
> contributor agreement?)

I'm thinking that it'd be best to let distributors handle this.  If you can
just grab the files (both theme files and images) in that tarball made by
yourself and put them under an appropiate license (i.e. anything compatible
with GPLv3), then we could just package them up and push them to Debian.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


