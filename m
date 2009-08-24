Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MfaWs-0000L8-22
	for mharc-grub-devel@gnu.org; Mon, 24 Aug 2009 10:28:14 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MfaWq-0000Jb-G3
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:28:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MfaWl-0000GB-JO
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:28:12 -0400
Received: from [199.232.76.173] (port=36113 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MfaWl-0000FZ-3C
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:28:07 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:42644 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MfaWk-0002DT-7U
	for grub-devel@gnu.org; Mon, 24 Aug 2009 10:28:06 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfaWf-0003bS-45
	for grub-devel@gnu.org; Mon, 24 Aug 2009 16:28:01 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MfaWe-0005W7-8u
	for grub-devel@gnu.org; Mon, 24 Aug 2009 16:28:00 +0200
Date: Mon, 24 Aug 2009 16:28:00 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090824142800.GA21147@thorin>
References: <20090812153520.GA11691@riva.ucam.org>
	<d7ead6de0908120910u3b68dd76l39bf17a973b71d79@mail.gmail.com>
	<20090812221431.GD11691@riva.ucam.org>
	<d7ead6de0908231546t75088e82v7d15df0feabf8705@mail.gmail.com>
	<20090824092406.GE11691@riva.ucam.org>
	<20090824122352.GB18956@thorin>
	<20090824132705.GG11691@riva.ucam.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090824132705.GG11691@riva.ucam.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Detect key modifier status in 'sleep --interruptible'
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
X-List-Received-Date: Mon, 24 Aug 2009 14:28:12 -0000

On Mon, Aug 24, 2009 at 02:27:07PM +0100, Colin Watson wrote:
> 
> Perhaps we can apply the following patch first, then? I was following
> existing style, so the other code should be updated too.

Ah, sorry I didn't know that.  But thanks for fixing anyway :-)

Please go ahead (I assume you've tested it, at least with QEMU's USB
keyboard).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


