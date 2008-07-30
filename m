Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KO9B2-0003f6-Q8
	for mharc-grub-devel@gnu.org; Wed, 30 Jul 2008 06:45:04 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KO9Az-0003bs-Ab
	for grub-devel@gnu.org; Wed, 30 Jul 2008 06:45:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KO9Ay-0003aZ-Gw
	for grub-devel@gnu.org; Wed, 30 Jul 2008 06:45:00 -0400
Received: from [199.232.76.173] (port=43112 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KO9Ay-0003a2-56
	for grub-devel@gnu.org; Wed, 30 Jul 2008 06:45:00 -0400
Received: from aybabtu.com ([69.60.117.155]:44415)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KO9Ay-0001E3-4P
	for grub-devel@gnu.org; Wed, 30 Jul 2008 06:45:00 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KO94I-0008CH-2y
	for grub-devel@gnu.org; Wed, 30 Jul 2008 12:38:06 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KO99z-0004i0-S7
	for grub-devel@gnu.org; Wed, 30 Jul 2008 12:43:59 +0200
Date: Wed, 30 Jul 2008 12:43:59 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080730104359.GC17771@thorin>
References: <20080722133416.GB5524@archvile>
	<20080722095021.p15u40gtyc88csco-cebfxv@webmail.spamcop.net>
	<3FA357AE49694559941A663191155DE2@fz>
	<5A50C2D990914B3F8A73A02D520E8DED@fz>
	<1216918145.22586.14.camel@dv> <20080725210840.GA19505@thorin>
	<1217022420.3957.3.camel@dv> <20080725221050.GA31179@thorin>
	<20080727182753.GA16393@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080727182753.GA16393@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use UUIDs for cross-disk installs (Re: Issue with boot
	!= root and chainloading)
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
X-List-Received-Date: Wed, 30 Jul 2008 10:45:02 -0000

On Sun, Jul 27, 2008 at 08:27:53PM +0200, Robert Millan wrote:
> 
> Aside from the discussion about removing / refurbishing make_install_device(),
> is everybody ok with what this patch does?
> 
> If I don't hear any objections I'll commit it soon.

Committed.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


