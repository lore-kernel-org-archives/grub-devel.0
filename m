Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KwxsQ-000745-Fh
	for mharc-grub-devel@gnu.org; Mon, 03 Nov 2008 06:45:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KwxsO-00073D-9w
	for grub-devel@gnu.org; Mon, 03 Nov 2008 06:45:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwxsM-00071L-02
	for grub-devel@gnu.org; Mon, 03 Nov 2008 06:45:43 -0500
Received: from [199.232.76.173] (port=49995 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwxsL-000714-RM
	for grub-devel@gnu.org; Mon, 03 Nov 2008 06:45:41 -0500
Received: from aybabtu.com ([69.60.117.155]:36567)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KwxsL-0002gz-BH
	for grub-devel@gnu.org; Mon, 03 Nov 2008 06:45:41 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1Kwxrm-0003bQ-Ju
	for grub-devel@gnu.org; Mon, 03 Nov 2008 12:45:06 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Kwxrp-0004M4-LW
	for grub-devel@gnu.org; Mon, 03 Nov 2008 12:45:09 +0100
Date: Mon, 3 Nov 2008 12:45:09 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081103114509.GA16670@thorin>
References: <87y711o7z5.fsf@jidanni.org> <20081101124610.GB14721@thorin>
	<20081102170730.GA20848@nubol.oskuro.net>
	<c56587950811030101l128b46d3l66438ba81493487e@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c56587950811030101l128b46d3l66438ba81493487e@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: too many commands, "help" output rolls of screen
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
X-List-Received-Date: Mon, 03 Nov 2008 11:45:44 -0000

On Mon, Nov 03, 2008 at 09:01:28AM +0000, Matt Sturgeon wrote:
> y don't we just ad a scroll bar, like on the menu?

This would require buffering first, which we don't have (but it could be a
nice feature.  anyone wants to hack it?).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


