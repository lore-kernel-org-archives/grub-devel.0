Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KcpIr-00029a-Df
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 18:33:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KcpIp-000293-8F
	for grub-devel@gnu.org; Mon, 08 Sep 2008 18:33:47 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KcpIn-00028A-Hu
	for grub-devel@gnu.org; Mon, 08 Sep 2008 18:33:46 -0400
Received: from [199.232.76.173] (port=44832 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KcpIn-00027p-CQ
	for grub-devel@gnu.org; Mon, 08 Sep 2008 18:33:45 -0400
Received: from aybabtu.com ([69.60.117.155]:60129)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KcpIn-0000uH-GA
	for grub-devel@gnu.org; Mon, 08 Sep 2008 18:33:45 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Kcp7y-0002QT-S2
	for grub-devel@gnu.org; Tue, 09 Sep 2008 00:22:35 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KcpHH-00052S-8Y
	for grub-devel@gnu.org; Tue, 09 Sep 2008 00:32:11 +0200
Date: Tue, 9 Sep 2008 00:32:11 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080908223211.GA19076@thorin>
References: <20080822125823.GC20330@thorin> <1219410801.4450.56.camel@fz.local>
	<1220050444.11557.11.camel@fz.local> <1220051014.7979.6.camel@dv>
	<1220088538.10913.9.camel@fz.local> <1220148681.7450.14.camel@dv>
	<1220353928.4101.26.camel@fz.local> <1220355051.5555.9.camel@dv>
	<1220552460.18782.43.camel@fz.local>
	<1220911350.4142.4.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1220911350.4142.4.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [RFC] DISTLIST and gendistlist.sh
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
X-List-Received-Date: Mon, 08 Sep 2008 22:33:47 -0000

On Tue, Sep 09, 2008 at 12:02:30AM +0200, Felix Zielcke wrote:
> There seems to be now a increased git interest floating around ;)

Gah, no that was just me porting a program to Multiboot, which happened to
be hosted on git ;-)

> So I think just ditching the old method completely and just depending on
> SVN wouldn't be that great for the long term future.

I don't mind either way myself.  But it'd be cool if we can settle on
something so we can start auto-generating DISTLIST via autogen.sh ;-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


