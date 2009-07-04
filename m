Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MNBps-000120-9o
	for mharc-grub-devel@gnu.org; Sat, 04 Jul 2009 16:27:48 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MNBpq-0000y3-Dz
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:27:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MNBpl-0000mb-OT
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:27:45 -0400
Received: from [199.232.76.173] (port=39558 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MNBpl-0000mM-H4
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:27:41 -0400
Received: from aybabtu.com ([69.60.117.155]:40247)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MNBpl-0000qI-50
	for grub-devel@gnu.org; Sat, 04 Jul 2009 16:27:41 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MNAlc-0006G5-PQ
	for grub-devel@gnu.org; Sat, 04 Jul 2009 21:19:21 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MNBph-0006kU-Sv
	for grub-devel@gnu.org; Sat, 04 Jul 2009 22:27:37 +0200
Date: Sat, 4 Jul 2009 22:27:37 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090704202737.GE27480@thorin>
References: <d7ead6de0907021402w47d48021w13e72fa59d8ecd2f@mail.gmail.com>
	<1246572485.20370.77.camel@mj>
	<d7ead6de0907021629x770402f1pf55472581bc42049@mail.gmail.com>
	<1246641749.29642.21.camel@mj>
	<d7ead6de0907031035o5a0f88e8o77912c7d8ead50d9@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0907031035o5a0f88e8o77912c7d8ead50d9@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: Absence notice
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
X-List-Received-Date: Sat, 04 Jul 2009 20:27:46 -0000

On Fri, Jul 03, 2009 at 07:35:15PM +0200, Vladimir 'phcoder' Serbinenko wrote:
> If worst-case scenarios don't fit into mbr gap we may consider another
> approaches
> 1) progressive loading (e.g. FS-parsing bootsectors in worst case
> bring some kind of stage1.5 back)
> 2) replace lzma with xz
> 3) use another embedding areas. E.g. lvm has to divide PV in PE of
> equal length. This often results in last block of space being smaller
> then PE. This space is reported by pvdisplay as unusable and we may
> use it w/o problems. I'm not an lvm expert though so don't rely on my
> word

Please, strive for simplicity.  We're not compelled to engineer such kind
of complicated solutions (except for changing our compressor) just because
some of our users insist in giving us crappy disk layouts and want us to
support them.

We don't have to support everything at all cost.  Some problems are much
more easily solved by just saying no.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


