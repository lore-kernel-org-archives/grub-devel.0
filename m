Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KciSM-0004WY-BT
	for mharc-grub-devel@gnu.org; Mon, 08 Sep 2008 11:15:10 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KciSJ-0004UR-OL
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:15:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KciSH-0004U0-Rq
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:15:06 -0400
Received: from [199.232.76.173] (port=42867 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KciSH-0004Tx-NL
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:15:05 -0400
Received: from aybabtu.com ([69.60.117.155]:53842)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KciSH-0005Av-AO
	for grub-devel@gnu.org; Mon, 08 Sep 2008 11:15:05 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KciHQ-0000jq-BS
	for grub-devel@gnu.org; Mon, 08 Sep 2008 17:03:52 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KciQh-0006Zl-7f
	for grub-devel@gnu.org; Mon, 08 Sep 2008 17:13:27 +0200
Date: Mon, 8 Sep 2008 17:13:27 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080908151327.GB24943@thorin>
References: <48C40B62.7040408@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <48C40B62.7040408@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Release Plan update...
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
X-List-Received-Date: Mon, 08 Sep 2008 15:15:08 -0000

On Sun, Sep 07, 2008 at 08:12:02PM +0300, Vesa Jääskeläinen wrote:
> Hi All,
> 
> As our release plan is rotting a bit, I zapped current plan on Wiki and
> here is my proposal for plan targetting 2.0 gold release.
> 
> == 1.97 ==
> 
>   Estimate Date:: 2008-??-?? (ASAP)
> 
>   Release Focus:: General release. Improving usability and stability.
> 
> == 1.98 ==
> 
>   Estimate Date:: 2009-??-?? (2009 new years release :) ?)
> 
>   Release Focus:: Integrating USB and Graphical Menu to baseline.
> Improving usability and stability.

Where do we put the "handlers" patch, and the "move code off startup.S" one?

My opinion is that whereever we put them, we should avoid delaying them
because of the release.  Distributors have their own release cycles, which
aren't synced with GRUB's, so release dates are not so important yet IMO.

>   Note:: We would like to claim that GRUB 2 is ''beta'' at this stage.
> ''beta'' means that GRUB 2 has the same usability as GRUB Legacy.

I think we surpassed GRUB Legacy in usability already ;-)

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


