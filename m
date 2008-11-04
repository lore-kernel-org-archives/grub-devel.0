Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxO32-0005bZ-Pw
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 10:42:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxO30-0005aV-EX
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:42:26 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxO2y-0005ZU-Mr
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:42:25 -0500
Received: from [199.232.76.173] (port=47474 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxO2y-0005ZM-EF
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:42:24 -0500
Received: from aybabtu.com ([69.60.117.155]:43306)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KxO2y-00024G-79
	for grub-devel@gnu.org; Tue, 04 Nov 2008 10:42:24 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KxO19-00084V-Nm
	for grub-devel@gnu.org; Tue, 04 Nov 2008 16:40:32 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KxO0U-0002N8-NP
	for grub-devel@gnu.org; Tue, 04 Nov 2008 16:39:50 +0100
Date: Tue, 4 Nov 2008 16:39:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081104153950.GB8894@thorin>
References: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200811040038.mA40c2ew022770@los-vmm.sc.intel.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] PCI serial card support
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
X-List-Received-Date: Tue, 04 Nov 2008 15:42:26 -0000

On Mon, Nov 03, 2008 at 04:38:02PM -0800, donald.d.dugger@intel.com wrote:
> The problem with using a PCI serial card for the console is that many
> PCI cards use a different crystal than the IBM PC standard.  This means
> that serial drivers wind up computing the wrong divisor when trying to
> set the baud rate.  This patch solves this problem by adding the `--base'
> parameter to the `serial' command.  The allows you to set the base baud
> (typically the highest baud rate supported by the device) so that PCI
> cards with non-standard crystal frequencies can be supported.  For example,
> the option I use with my PCI serial card is:
> 
> 	serial --port=0xe880 --speed=115200 --base=921600

Hi!

Is there no better way to do this than queriing the user?  Can you read this
info from the device itself, or from its PCI id?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


