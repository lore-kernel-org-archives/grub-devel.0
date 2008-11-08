Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kylx8-00073n-0v
	for mharc-grub-devel@gnu.org; Sat, 08 Nov 2008 06:26:06 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kylx5-00073g-Jy
	for grub-devel@gnu.org; Sat, 08 Nov 2008 06:26:03 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kylx5-00073U-03
	for grub-devel@gnu.org; Sat, 08 Nov 2008 06:26:03 -0500
Received: from [199.232.76.173] (port=58505 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kylx4-00073R-TD
	for grub-devel@gnu.org; Sat, 08 Nov 2008 06:26:02 -0500
Received: from aybabtu.com ([69.60.117.155]:54139)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Kylx4-000852-Ii
	for grub-devel@gnu.org; Sat, 08 Nov 2008 06:26:02 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Kylw8-0005b7-E2
	for grub-devel@gnu.org; Sat, 08 Nov 2008 12:25:04 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Kylwe-000329-57
	for grub-devel@gnu.org; Sat, 08 Nov 2008 12:25:36 +0100
Date: Sat, 8 Nov 2008 12:25:36 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081108112536.GA11583@thorin>
References: <B27EBC40D200ED48A3F4CC2EBEABAE0B23048085@orsmsx501.amr.corp.intel.com>
	<20081105095850.GB12677@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B231B721E@orsmsx501.amr.corp.intel.com>
	<20081106150212.GC24460@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C08F@orsmsx501.amr.corp.intel.com>
	<20081106160641.GA26883@thorin>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C1AF@orsmsx501.amr.corp.intel.com>
	<B27EBC40D200ED48A3F4CC2EBEABAE0B2331C29D@orsmsx501.amr.corp.intel.com>
	<20081107160725.GD17223@xolotl.n0ano.com> <49147245.6080105@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <49147245.6080105@nic.fi>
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
X-List-Received-Date: Sat, 08 Nov 2008 11:26:03 -0000

On Fri, Nov 07, 2008 at 06:52:21PM +0200, Vesa Jääskeläinen wrote:
> n0ano@n0ano.com wrote:
> > Bad news, I heard back from the two people who wrote the PCI serial
> > code for Linux (Russell King & Ted Tso) and they both agree that,
> > no matter how the ambiguity got into the Linux source files, their
> > intent was that the code was GPL v2 only.
> > 
> > That being the case, we can't use the code and I don't want to try
> > and re-write it from scratch so we're back to having the user manually
> > specify the I/O port address but at least I can create a PCI ID table
> > to map the base baud.
> 
> Ok. Then I would suggest that only simple change is made at this time to
> support it. So we start from scratch on that implementation. Anyway...
> it can be improved later on.

Why not use PCI ID to support this particular card?  This way Donald doesn't
have to support all cards, but the base is laid out so more cards can be added
in the future.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


