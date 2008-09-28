Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kjy7M-0006lF-3I
	for mharc-grub-devel@gnu.org; Sun, 28 Sep 2008 11:23:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kjy7K-0006l8-Od
	for grub-devel@gnu.org; Sun, 28 Sep 2008 11:23:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Kjy7K-0006kt-4V
	for grub-devel@gnu.org; Sun, 28 Sep 2008 11:23:26 -0400
Received: from [199.232.76.173] (port=53455 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Kjy7J-0006kq-Uw
	for grub-devel@gnu.org; Sun, 28 Sep 2008 11:23:25 -0400
Received: from aybabtu.com ([69.60.117.155]:43703)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Kjy7J-0004Im-MF
	for grub-devel@gnu.org; Sun, 28 Sep 2008 11:23:25 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KjxuT-0007tH-Ky
	for grub-devel@gnu.org; Sun, 28 Sep 2008 17:10:11 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Kjy5K-00078u-Ac
	for grub-devel@gnu.org; Sun, 28 Sep 2008 17:21:22 +0200
Date: Sun, 28 Sep 2008 17:21:22 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20080928152122.GA27432@thorin>
References: <20080928125623.GA21669@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20080928125623.GA21669@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] iso uuid created vs modified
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
X-List-Received-Date: Sun, 28 Sep 2008 15:23:27 -0000

On Sun, Sep 28, 2008 at 02:56:24PM +0200, Robert Millan wrote:
> 
> Hi,
> 
> It seems our ISO UUID code was checking for modified date rather than created
> date as the source suggests.  I believe this is the right thing to do (since
> theoretically two different images could share creation date), so my patch
> just renames it (and adds the real field for creation date while at it).

Committed (after ack from Felix)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


