Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KR2eF-0005Z9-2c
	for mharc-grub-devel@gnu.org; Thu, 07 Aug 2008 06:23:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KR2eB-0005YD-2c
	for grub-devel@gnu.org; Thu, 07 Aug 2008 06:23:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KR2e6-0005XA-FH
	for grub-devel@gnu.org; Thu, 07 Aug 2008 06:23:04 -0400
Received: from [199.232.76.173] (port=49461 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KR2e6-0005X0-55
	for grub-devel@gnu.org; Thu, 07 Aug 2008 06:23:02 -0400
Received: from aybabtu.com ([69.60.117.155]:43412)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KR2e5-0007P7-ST
	for grub-devel@gnu.org; Thu, 07 Aug 2008 06:23:02 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KR2Wc-0003OU-38
	for grub-devel@gnu.org; Thu, 07 Aug 2008 12:15:18 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KR2cw-00069i-3U
	for grub-devel@gnu.org; Thu, 07 Aug 2008 12:21:50 +0200
Date: Thu, 7 Aug 2008 12:21:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080807102150.GB23424@thorin>
References: <ca0f59980808060402g475bc8feha5c13c1d5a8d73bb@mail.gmail.com>
	<20080806113530.GA2718@thorin>
	<ca0f59980808060809q795e484arb8b1181fcc717ac4@mail.gmail.com>
	<20080806195736.GA30755@thorin>
	<ca0f59980808070105w56c4fd23uc0345c6bc2b6f8f5@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980808070105w56c4fd23uc0345c6bc2b6f8f5@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] New command checktime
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
X-List-Received-Date: Thu, 07 Aug 2008 10:23:07 -0000

On Thu, Aug 07, 2008 at 04:05:04PM +0800, Bean wrote:
> 	* conf/i386-ieee1275.rmk (pkglib_MODULES): Add chktime.mod.
> 	(chktime_mod_SOURCES): New macro.
> 	(chktime_mod_CFLAGS): Likewise.
> 	(chktime_mod_LDFLAGS): Likewise.

Uhm I'm not sure those have a PC-compatible CMOS ...

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


