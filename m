Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KZpnW-0007lo-07
	for mharc-grub-devel@gnu.org; Sun, 31 Aug 2008 12:29:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KZpnT-0007k5-QO
	for grub-devel@gnu.org; Sun, 31 Aug 2008 12:29:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KZpnQ-0007h4-Bx
	for grub-devel@gnu.org; Sun, 31 Aug 2008 12:29:03 -0400
Received: from [199.232.76.173] (port=54339 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KZpnP-0007gr-W7
	for grub-devel@gnu.org; Sun, 31 Aug 2008 12:29:00 -0400
Received: from aybabtu.com ([69.60.117.155]:33284)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KZpnQ-0002Oa-0I
	for grub-devel@gnu.org; Sun, 31 Aug 2008 12:29:00 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KZpdS-0006zW-Ax
	for grub-devel@gnu.org; Sun, 31 Aug 2008 18:18:42 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KZpm1-0000OS-Bm
	for grub-devel@gnu.org; Sun, 31 Aug 2008 18:27:33 +0200
Date: Sun, 31 Aug 2008 18:27:33 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080831162733.GA16029@thorin>
References: <20080830234341.662e6132@gamma.lan> <20080831134945.GE2688@thorin>
	<20080831090740.205b76a0@gamma.lan>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080831090740.205b76a0@gamma.lan>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] GSoC #01 grub-mkrescue i386-pc multiple overlays (v2)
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
X-List-Received-Date: Sun, 31 Aug 2008 16:29:04 -0000

On Sun, Aug 31, 2008 at 09:07:40AM -0700, Colin D Bennett wrote:
> On Sun, 31 Aug 2008 15:49:45 +0200
> Robert Millan <rmh@aybabtu.com> wrote:
> 
> > Hi,
> > 
> > I'd suggest mentioning in --help that --overlay can be specified
> > multiple times.
> 
> It is so.  New patch attached.

Thanks!  I checked this in.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


