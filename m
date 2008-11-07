Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KyWm1-0003v0-Ux
	for mharc-grub-devel@gnu.org; Fri, 07 Nov 2008 14:13:37 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KyWlz-0003uN-HN
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:13:35 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KyWlx-0003u5-6x
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:13:33 -0500
Received: from [199.232.76.173] (port=47267 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KyWlw-0003tx-WA
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:13:33 -0500
Received: from mx20.gnu.org ([199.232.41.8]:46982)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KyWlw-0000ot-No
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:13:32 -0500
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1KyWlv-0002ea-VO
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:13:32 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KyWl6-0002XL-S3
	for grub-devel@gnu.org; Fri, 07 Nov 2008 20:12:41 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KyWlT-0002s0-PH
	for grub-devel@gnu.org; Fri, 07 Nov 2008 20:13:03 +0100
Date: Fri, 7 Nov 2008 20:13:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081107191303.GD8625@thorin>
References: <20081102181132.GA24737@thorin>
	<200811041652.21150.okuji@enbug.org>
	<20081104171417.GA12675@thorin>
	<200811061805.21769.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200811061805.21769.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] terminal split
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
X-List-Received-Date: Fri, 07 Nov 2008 19:13:36 -0000

On Thu, Nov 06, 2008 at 06:05:21PM +0100, Yoshinori K. Okuji wrote:
> On Tuesday 04 November 2008 18:14:17 Robert Millan wrote:
> > On Tue, Nov 04, 2008 at 04:52:20PM +0100, Yoshinori K. Okuji wrote:
> > > No ChangeLog?
> >
> > Here.  I ommitted it because I wanted to see if it would need big
> > adjustments first.
> 
> OK. The patch looks perfect for me.

Ok, I just committed it.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


