Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxRLi-0004ck-CF
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 14:13:58 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxRLg-0004bN-8L
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:13:56 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxRLc-0004Yn-2b
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:13:54 -0500
Received: from [199.232.76.173] (port=51024 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxRLb-0004Yf-UG
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:13:51 -0500
Received: from aybabtu.com ([69.60.117.155]:54852)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KxRLc-00088f-4O
	for grub-devel@gnu.org; Tue, 04 Nov 2008 14:13:52 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KxRKk-00007Z-80
	for grub-devel@gnu.org; Tue, 04 Nov 2008 20:12:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KxRKi-0006hs-Ou
	for grub-devel@gnu.org; Tue, 04 Nov 2008 20:12:56 +0100
Date: Tue, 4 Nov 2008 20:12:56 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081104191256.GB25519@thorin>
References: <20081102181132.GA24737@thorin> <49109A22.6040501@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <49109A22.6040501@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] terminal split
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
X-List-Received-Date: Tue, 04 Nov 2008 19:13:57 -0000

On Tue, Nov 04, 2008 at 08:53:22PM +0200, Vesa Jääskeläinen wrote:
> 
> I think multipath would be nice feature. Eg. you can have serial/other
> remote connected and then have local terminal at same time.

In fact we need that if we ever want to support reading from AT keyboards
and USB keyboards at the same time (we don't know which one is there, so
whenever using hardware access for one of them, we need to try both).

I was thinking that after terminal split is merged, we could either:

  - Turn the grub_cur_term_{input,output} pointers into lists, so that
    multiple terminals can be "current" at the same time.

  - Implement a "magic" input (or output) terminal that can be attached to
    other terminals and reads from (or writes to) more than one of them.
    The advantage of this is that the code doesn't have to be in kernel.

But I suppose we agree that the change I'm currently proposing is in the
right direction?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


