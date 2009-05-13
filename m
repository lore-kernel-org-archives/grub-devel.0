Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M4LTz-0000ZX-84
	for mharc-grub-devel@gnu.org; Wed, 13 May 2009 16:55:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M4LTx-0000Ys-RE
	for grub-devel@gnu.org; Wed, 13 May 2009 16:55:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M4LTt-0000YN-AT
	for grub-devel@gnu.org; Wed, 13 May 2009 16:55:17 -0400
Received: from [199.232.76.173] (port=48754 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M4LTt-0000YK-5W
	for grub-devel@gnu.org; Wed, 13 May 2009 16:55:13 -0400
Received: from mx20.gnu.org ([199.232.41.8]:12644)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1M4LTs-0008KL-MT
	for grub-devel@gnu.org; Wed, 13 May 2009 16:55:12 -0400
Received: from aybabtu.com ([69.60.117.155])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh@aybabtu.com>) id 1M4LTr-0003a1-Rr
	for grub-devel@gnu.org; Wed, 13 May 2009 16:55:11 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M4LFP-0001St-F5
	for grub-devel@gnu.org; Wed, 13 May 2009 22:40:16 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1M4LTV-00039r-JN
	for grub-devel@gnu.org; Wed, 13 May 2009 22:54:49 +0200
Date: Wed, 13 May 2009 22:54:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090513205449.GC12098@thorin>
References: <d7ead6de0905090240x3fdb4729x22b78aca7604c061@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d7ead6de0905090240x3fdb4729x22b78aca7604c061@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-Detected-Operating-System: by mx20.gnu.org: Genre and OS details not
	recognized.
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] trampoline for linux on 64-bit systems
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
X-List-Received-Date: Wed, 13 May 2009 20:55:18 -0000

On Sat, May 09, 2009 at 11:40:13AM +0200, Vladimir 'phcoder' Serbinenko wrote:
> +++ b/loader/i386/efi/linux_trampoline.S

Since this file is also used on loader/i386/linux.c, shouldn't it be moved
above from efi/ ?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


