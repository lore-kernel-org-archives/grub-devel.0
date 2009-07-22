Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MTfyI-0003Bx-Ik
	for mharc-grub-devel@gnu.org; Wed, 22 Jul 2009 13:51:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MTfyH-0003Bm-5F
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:51:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MTfyC-00037O-GP
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:51:16 -0400
Received: from [199.232.76.173] (port=48689 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MTfyC-00037F-DI
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:51:12 -0400
Received: from aybabtu.com ([69.60.117.155]:39640)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MTfyB-00063M-VJ
	for grub-devel@gnu.org; Wed, 22 Jul 2009 13:51:12 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTesP-0007B2-DP
	for grub-devel@gnu.org; Wed, 22 Jul 2009 18:41:09 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MTfy8-0002NV-Jb
	for grub-devel@gnu.org; Wed, 22 Jul 2009 19:51:08 +0200
Date: Wed, 22 Jul 2009 19:51:08 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090722175108.GM8706@thorin>
References: <d7ead6de0907210645g58c9b157t1e16dc4b94e96b31@mail.gmail.com>
	<1248192179.27068.18.camel@mj>
	<d7ead6de0907211317h44838027g2bbf40cb5dc227a6@mail.gmail.com>
	<1248211531.18091.5.camel@mj>
	<d7ead6de0907211450ma824fe7u8669e1db0dadb170@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907211450ma824fe7u8669e1db0dadb170@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: [PATCH] Support FreeBSD in osdetect.lua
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
X-List-Received-Date: Wed, 22 Jul 2009 17:51:17 -0000

On Tue, Jul 21, 2009 at 11:50:12PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >
> > Obviously, the zfs part shouldn't go in yet.
> >
> We discussed with Robert Millan the issue and decided that zfs.mod
> will go to grub-extras. Just I had no time to upload it yet. As zfs
> part of osdetect.lua is harmless and effectless if no zfs.mod is
> present I see no reason for it not to be in mainstream

Well, this gets a bit more complicated.  grub-extras is not part of GNU GRUB,
but osdetect.lua is (currently).  I'm not sure if we should make GRUB
components depend on grub-extras this way (I think this is Pavel's point).

I think we should contemplate to put LUA scripting in grub-extras too.  Like
other components of grub-extras, we don't have copyright assignment for it,
so it would fit well the purpose of grub-extras.  This would render the
question about zfs moot.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


