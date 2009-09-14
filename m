Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MnDar-0005ln-Vv
	for mharc-grub-devel@gnu.org; Mon, 14 Sep 2009 11:35:54 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MnDan-0005jJ-AI
	for grub-devel@gnu.org; Mon, 14 Sep 2009 11:35:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MnDaf-0005dn-2L
	for grub-devel@gnu.org; Mon, 14 Sep 2009 11:35:46 -0400
Received: from [199.232.76.173] (port=32951 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MnDae-0005db-Qw
	for grub-devel@gnu.org; Mon, 14 Sep 2009 11:35:40 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:45741 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MnDae-00051M-AN
	for grub-devel@gnu.org; Mon, 14 Sep 2009 11:35:40 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MnDac-00085p-Hh
	for grub-devel@gnu.org; Mon, 14 Sep 2009 17:35:38 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MnDab-0006cr-Rv
	for grub-devel@gnu.org; Mon, 14 Sep 2009 17:35:37 +0200
Date: Mon, 14 Sep 2009 17:35:37 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090914153537.GB25403@thorin>
References: <c202cdf80909120705u58aff93x7215a2eb5252b044@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c202cdf80909120705u58aff93x7215a2eb5252b044@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH]: Save boot record before writing to the dest_drive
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
X-List-Received-Date: Mon, 14 Sep 2009 15:35:52 -0000

On Sat, Sep 12, 2009 at 07:35:45PM +0530, kashyap garimella wrote:
> Greetings!
> 
> I have added the following new features:
> 
> 1) when grub-setup runs, it automatically stores the areas of (mbr + embed)
> region, which are overwritten, into the file (in the following specified
> format) in root directory.
> 
> 2) grub-setup can restore the stored mbr in the following format back to
> destination drive:

Thanks for your interest, but I really think this is overkill.  Users would
still need dd(1) to restore those images, so if they know dd(1), why can't
they just use that to back them up in first place?

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


