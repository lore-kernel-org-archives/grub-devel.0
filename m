Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KclR9-0001ko-I9
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 14:26:07 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KclR5-0001k8-Sp
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:26:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KclR3-0001js-Kx
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:26:02 -0400
Received: from [199.232.76.173] (port=39438 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KclR3-0001jp-Ep
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:26:01 -0400
Received: from aybabtu.com ([69.60.117.155]:38416)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KclR2-00077m-ID
	for grub-devel@gnu.org; Mon, 08 Sep 2008 14:26:01 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KclG2-0001G2-GA
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:14:39 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KclPF-00086S-Fz
	for grub-devel@gnu.org; Mon, 08 Sep 2008 20:24:09 +0200
Date: Mon, 8 Sep 2008 20:24:09 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080908182409.GA31031@thorin>
References: <20080908134723.GA22051@thorin>
	<20080908104902.o5gbh1bm2o8cssgs-cebfxv@webmail.spamcop.net>
	<20080908150920.GA24943@thorin> <48C5420E.8030805@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48C5420E.8030805@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Move normal, serial & pci to i386.rmk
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
X-List-Received-Date: Mon, 08 Sep 2008 18:26:04 -0000

On Mon, Sep 08, 2008 at 06:17:34PM +0300, Vesa Jääskeläinen wrote:
> Robert Millan wrote:
> > On Mon, Sep 08, 2008 at 10:49:02AM -0400, Pavel Roskin wrote:
> >> Quoting Robert Millan <rmh@aybabtu.com>:
> >>
> >>> This patch moves normal, serial and pci to conf/i386.rmk.
> >> Why i386?  That code is not i386 specific.
> > 
> > It is.  Notice it's being moved from conf/i386-*.rmk, not common.rmk.
> > 
> > normal:  Includes normal/i386/setjmp.S
> 
> Should we move this out of normal.mod ?

You mean as a standalone module, or to kernel?  In a standalone module, we'd
still want to have that module in i386.rmk?  Then it's basicaly the same
issue.  And in kernel there's the problem about size...

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


