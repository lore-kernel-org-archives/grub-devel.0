Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg6Db-0000yF-OH
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 20:18:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg6DZ-0000xy-Ux
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:18:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg6DU-0000xm-Hz
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:18:24 -0400
Received: from [199.232.76.173] (port=40624 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg6DU-0000xj-Bp
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:18:20 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:54138 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mg6DT-0006Qx-R7
	for grub-devel@gnu.org; Tue, 25 Aug 2009 20:18:20 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg6DR-0000k4-JR
	for grub-devel@gnu.org; Wed, 26 Aug 2009 02:18:17 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg6DR-0006ZY-1Z
	for grub-devel@gnu.org; Wed, 26 Aug 2009 02:18:17 +0200
Date: Wed, 26 Aug 2009 02:18:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090826001817.GA25183@thorin>
References: <ca0f59980908161246l6323fda0v66dcbf824c7cf367@mail.gmail.com>
	<d7ead6de0908241214o232d7330t1cda04c1d3ae3b7b@mail.gmail.com>
	<20090824223006.GA25093@thorin>
	<d7ead6de0908241641t713bda3bt4c47397b0548fd14@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908241641t713bda3bt4c47397b0548fd14@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Large disk support for XFS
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
X-List-Received-Date: Wed, 26 Aug 2009 00:18:26 -0000

On Tue, Aug 25, 2009 at 01:41:29AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> On Tue, Aug 25, 2009 at 12:30 AM, Robert Millan<rmh@aybabtu.com> wrote:
> > On Mon, Aug 24, 2009 at 09:14:48PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> >> On Sun, Aug 16, 2009 at 9:46 PM, Bean<bean123ch@gmail.com> wrote:
> >> > Hi,
> >> >
> >> > This patch fixes a few size limits of xfs fs.
> >> Ping
> >
> > Isn't this already in SVN ?
> >
> No.

Sorry, I confused it with another fix.

Bean, for obvious fixes like this one feel free to commit them right away
after waiting a short while, specially if it's been reviewed/okayed by
someone else.

Please go ahead with it, and next time please include a ChangeLog entry
when submitting patches.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


