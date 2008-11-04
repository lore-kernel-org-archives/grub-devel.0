Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxO2V-0005Mq-6A
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 10:41:55 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxO2T-0005Mf-NT
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:41:53 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxO2S-0005Ls-5Y
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:41:53 -0500
Received: from [199.232.76.173] (port=47456 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxO2R-0005Lp-Vq
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:41:52 -0500
Received: from aybabtu.com ([69.60.117.155]:52199)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KxO2R-0001rq-Se
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:41:52 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1KxNzS-00084G-64; Tue, 04 Nov 2008 16:38:46 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1KxNxx-0002LG-FW; Tue, 04 Nov 2008 16:37:13 +0100
Date: Tue, 4 Nov 2008 16:37:13 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081104153713.GA8894@thorin>
References: <275075.22310.qm@web31604.mail.mud.yahoo.com>
	<1225812099.3975.3.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1225812099.3975.3.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: 
Subject: Re: USB support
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
X-List-Received-Date: Tue, 04 Nov 2008 15:41:53 -0000

On Tue, Nov 04, 2008 at 04:21:39PM +0100, Felix Zielcke wrote:
> Am Dienstag, den 04.11.2008, 06:17 -0800 schrieb Viswesh S:
> > Hi,
> > 
> > Is the USB support for grub2 completed or still in progress ?
> > 
> > Is it possible to know,if incomplete, till what level we have reached ?
> 
> Hello,
> 
> Only UHCI controllers are supported, OHCI not.

OHCI is supported, although not as mature as UHCI (it's listed in the wiki).

One of the blockers for USB support was the terminal split.  Now that I
implemented it (see my last patch about this), I think integration can
proceed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


