Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Kwanh-0000Zw-28
	for mharc-grub-devel@gnu.org; Sun, 02 Nov 2008 06:07:21 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Kwand-0000Wg-PV
	for grub-devel@gnu.org; Sun, 02 Nov 2008 06:07:17 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwanY-0000St-GH
	for grub-devel@gnu.org; Sun, 02 Nov 2008 06:07:16 -0500
Received: from [199.232.76.173] (port=42259 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwanY-0000Sg-86
	for grub-devel@gnu.org; Sun, 02 Nov 2008 06:07:12 -0500
Received: from aybabtu.com ([69.60.117.155]:48469)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KwanX-0006M5-PH
	for grub-devel@gnu.org; Sun, 02 Nov 2008 06:07:11 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>)
	id 1Kwamz-00082y-0f; Sun, 02 Nov 2008 12:06:37 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1Kwamv-0007Xz-SR; Sun, 02 Nov 2008 12:06:33 +0100
Date: Sun, 2 Nov 2008 12:06:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081102110633.GA28968@thorin>
References: <48f46e890809280742r5d30324ei4f5ce3f0b4de11b3@mail.gmail.com>
	<20080928144648.GB26133@thorin>
	<48f46e890809300026mc0b8febn9d1d349216c3f48a@mail.gmail.com>
	<ca0f59980809300114u71ba41f6pd2b9bd1e8d153b5d@mail.gmail.com>
	<48f46e890811020222l33004d66sf31597b3a2aee568@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <48f46e890811020222l33004d66sf31597b3a2aee568@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Bean <bean123ch@gmail.com>
Subject: Re: Bug-fix elf.c powerpc ieee1275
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
X-List-Received-Date: Sun, 02 Nov 2008 11:07:18 -0000

On Sun, Nov 02, 2008 at 09:22:18PM +1100, peter cros wrote:
> Thanks for the explanation, but the bug has been a show stopper for
> powerpc GNU-linux users trying to evaluate grub-ieee1275 since 1509,
> and is still there in rev 1891.
> 
> Please can someone apply the reversion now?

Bean, will you commit your patch soon?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


