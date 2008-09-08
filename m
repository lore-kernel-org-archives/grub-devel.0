Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KchAf-0004NC-BB
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 09:52:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KchAe-0004MS-2B
	for grub-devel@gnu.org; Mon, 08 Sep 2008 09:52:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KchAc-0004LB-AB
	for grub-devel@gnu.org; Mon, 08 Sep 2008 09:52:47 -0400
Received: from [199.232.76.173] (port=53683 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KchAc-0004L4-13
	for grub-devel@gnu.org; Mon, 08 Sep 2008 09:52:46 -0400
Received: from aybabtu.com ([69.60.117.155]:38307)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KchAb-0005Jc-BH
	for grub-devel@gnu.org; Mon, 08 Sep 2008 09:52:45 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Kcgzn-0000XZ-67
	for grub-devel@gnu.org; Mon, 08 Sep 2008 15:41:35 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Kch93-0005pA-O7
	for grub-devel@gnu.org; Mon, 08 Sep 2008 15:51:09 +0200
Date: Mon, 8 Sep 2008 15:51:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080908135109.GB21754@thorin>
References: <20080831164947.GA23030@thorin> <1220206028.13973.3.camel@dv>
	<20080831183741.GA8807@thorin> <48BAEBC0.6090102@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48BAEBC0.6090102@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: renaming util/biosdisk.c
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
X-List-Received-Date: Mon, 08 Sep 2008 13:52:48 -0000

On Sun, Aug 31, 2008 at 10:06:40PM +0300, Vesa Jääskeläinen wrote:
> Robert Millan wrote:
> > On Sun, Aug 31, 2008 at 02:07:08PM -0400, Pavel Roskin wrote:
> >> On Sun, 2008-08-31 at 18:49 +0200, Robert Millan wrote:
> >>> Hi,
> >>>
> >>> I think we discussed before about util/biosdisk.c being a confusing name,
> >>> but I can't find that thread.  Did we agree on renaming it to something
> >>> else?  If so, what to?
> >> My preference:
> >> util/hostdisk.c
> > 
> > I like hostdisk too, as it's consistent with hostfs.  Any objections to the
> > proposed rename?
> 
> Nope.

Ok, done.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


