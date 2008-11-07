Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KyWeN-0008V0-Lf
	for mharc-grub-devel@gnu.org; Fri, 07 Nov 2008 14:05:43 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KyWeL-0008UB-QE
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:05:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KyWeK-0008Sl-2q
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:05:41 -0500
Received: from [199.232.76.173] (port=52458 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KyWeJ-0008Sa-JI
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:05:39 -0500
Received: from mx20.gnu.org ([199.232.41.8]:46080)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KyWeJ-0000ul-0I
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:05:39 -0500
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1KyWeI-00024I-97
	for grub-devel@gnu.org; Fri, 07 Nov 2008 14:05:38 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KyWdT-0002Wi-Gv
	for grub-devel@gnu.org; Fri, 07 Nov 2008 20:04:47 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KyWdv-0002Is-Lg
	for grub-devel@gnu.org; Fri, 07 Nov 2008 20:05:15 +0100
Date: Fri, 7 Nov 2008 20:05:15 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081107190515.GB8625@thorin>
References: <20081101190204.GB4639@thorin> <49109AB8.4010509@nic.fi>
	<20081104190751.GA25519@thorin> <49109EE7.6050406@nic.fi>
	<20081104193911.GA26419@thorin> <491143E2.4040705@t-online.de>
	<20081105094240.GA12201@thorin> <49121300.2050506@t-online.de>
	<20081106145431.GB24460@thorin> <491356DD.4090808@t-online.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <491356DD.4090808@t-online.de>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by mx20.gnu.org: Genre and OS details not recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] framework for building modules externally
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
X-List-Received-Date: Fri, 07 Nov 2008 19:05:42 -0000

On Thu, Nov 06, 2008 at 09:43:09PM +0100, Christian Franke wrote:
> 
> Here a first proof-of-concept patch, uses hello.c as the external module.
> 
> If kernel is compiled with other GRUB_ABI_VER_SYM, insmod fails with:
> "error: the symbol 'grub_abi_ver_1_96' not found"

Ah, I thought it'd be more complex.  Seems fine to me.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


