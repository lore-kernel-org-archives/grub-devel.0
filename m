Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfM4p-0001ng-Cp
	for mharc-grub-devel@gnu.org; Sun, 23 Aug 2009 19:02:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfM4n-0001lM-Kl
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:02:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfM4i-0001gr-6F
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:02:16 -0400
Received: from [199.232.76.173] (port=48863 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfM4i-0001go-2x
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:02:12 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:42047 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfM4h-0002NZ-NA
	for grub-devel@gnu.org; Sun, 23 Aug 2009 19:02:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfM4f-0001KR-Us
	for grub-devel@gnu.org; Mon, 24 Aug 2009 01:02:10 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfM4f-0006mg-A5
	for grub-devel@gnu.org; Mon, 24 Aug 2009 01:02:09 +0200
Date: Mon, 24 Aug 2009 01:02:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090823230209.GA26040@thorin>
References: <ca0f59980907020148l2028fb3fl706fecc7d8d00f4d@mail.gmail.com>
	<20090823125631.GB22272@thorin> <4A915ED2.1000500@gmail.com>
	<d7ead6de0908230958w29cb2d39m7f10381b6fed4f68@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <d7ead6de0908230958w29cb2d39m7f10381b6fed4f68@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: Some ideas about new features of grub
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
X-List-Received-Date: Sun, 23 Aug 2009 23:02:18 -0000

On Sun, Aug 23, 2009 at 06:58:43PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> But I know both Marco and Pavel feel strongly about this.  Please can you
> >> comment?
> >>
> >
> > I am against a configure flag (if configure is the one from configure, make,
> > make install) but a configure flag (as something specified in grub.cfg) is
> > ok.
> 
> Writing to filesystems is dangerous. [...]

I was talking about LUA (I sent another mail about filesystems).  I admit
it's a bit confusing cause they're both in the same thread and I didn't
update the subject.  Please bear with me :-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


