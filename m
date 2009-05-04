Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M12Wp-0001xo-3C
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 14:04:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M12Wn-0001wX-PL
	for grub-devel@gnu.org; Mon, 04 May 2009 14:04:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M12Wi-0001sW-RW
	for grub-devel@gnu.org; Mon, 04 May 2009 14:04:33 -0400
Received: from [199.232.76.173] (port=51338 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M12Wi-0001sM-Mi
	for grub-devel@gnu.org; Mon, 04 May 2009 14:04:28 -0400
Received: from aybabtu.com ([69.60.117.155]:35448)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M12Wh-0004Z5-Uu
	for grub-devel@gnu.org; Mon, 04 May 2009 14:04:28 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M12JE-0000Ne-9Q
	for grub-devel@gnu.org; Mon, 04 May 2009 19:50:32 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M12We-0004nZ-Oe
	for grub-devel@gnu.org; Mon, 04 May 2009 20:04:24 +0200
Date: Mon, 4 May 2009 20:04:24 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090504180424.GC18301@thorin>
References: <1239032043.8986.27.camel@mj> <20090413141657.GE12170@thorin>
	<20090413144558.GA22165@thorin> <1239637296.3549.9.camel@mj>
	<20090413190546.GB24072@thorin> <1239664820.13208.50.camel@mj>
	<20090502113114.GA28362@thorin> <20090502153201.GI28362@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090502153201.GI28362@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Video mode fixes in linux loader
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
X-List-Received-Date: Mon, 04 May 2009 18:04:34 -0000

On Sat, May 02, 2009 at 05:32:01PM +0200, Robert Millan wrote:
> 
> See also this new patch.  It restructures the checks so that
> "vid_mode == 0" indicates lack of "vga=" parameter.  For user requesting
> text mode (vga=normal or vga=0) we already have GRUB_LINUX_VID_MODE_NORMAL
> so there's no need to handle both values in GRUB.
> 
> It also introduces the GRUB_ASSUME_LINUX_HAS_FB_SUPPORT macro, which allows
> easy override of the "fallback to text mode" setting.

Committed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


