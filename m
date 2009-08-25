Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mg5AI-0006Mj-J2
	for mharc-grub-devel@gnu.org; Tue, 25 Aug 2009 19:10:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mg5AH-0006Me-1d
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:10:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mg5AB-0006LZ-Jd
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:10:55 -0400
Received: from [199.232.76.173] (port=41686 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mg5AB-0006LS-EL
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:10:51 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:36611 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Mg5AB-0003C1-20
	for grub-devel@gnu.org; Tue, 25 Aug 2009 19:10:51 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg5A4-0000YS-J5
	for grub-devel@gnu.org; Wed, 26 Aug 2009 01:10:44 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1Mg5A4-0006OR-0u
	for grub-devel@gnu.org; Wed, 26 Aug 2009 01:10:44 +0200
Date: Wed, 26 Aug 2009 01:10:44 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090825231044.GB24477@thorin>
References: <d7ead6de0908251555o46128a9cp10f72a1abcbb0811@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0908251555o46128a9cp10f72a1abcbb0811@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Enable bsd.mod on coreboot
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
X-List-Received-Date: Tue, 25 Aug 2009 23:10:57 -0000

On Wed, Aug 26, 2009 at 12:55:11AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> Tested with grub-qemu. Testers on real hw are welcome. FreeBSD64,
> NetBSD64, OpenBSD64 and OpenBSD32 work (with 2 previous patches).
> FreeBSD32 and NetBSD32 try to do BIOS calls and crash.

Please commit.

Thanks

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


