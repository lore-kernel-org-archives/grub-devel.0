Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F3WiO-0003BW-1q
	for mharc-grub-devel@gnu.org; Mon, 30 Jan 2006 05:56:56 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F3WiK-0003Ac-Gb
	for grub-devel@gnu.org; Mon, 30 Jan 2006 05:56:52 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F3WiH-00039U-97
	for grub-devel@gnu.org; Mon, 30 Jan 2006 05:56:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F3WfF-0001zB-6k
	for grub-devel@gnu.org; Mon, 30 Jan 2006 05:53:43 -0500
Received: from [194.109.24.25] (helo=smtp-vbr5.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F3WdX-0000Bg-1K
	for grub-devel@gnu.org; Mon, 30 Jan 2006 05:51:55 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr5.xs4all.nl (8.13.3/8.13.3) with ESMTP id k0UAoX1u077684
	for <grub-devel@gnu.org>; Mon, 30 Jan 2006 11:50:33 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200601301046.39387.haakon@nhn.no>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Mon, 30 Jan 2006 11:50:33 +0100
In-Reply-To: <200601301046.39387.haakon@nhn.no> (Haakon Meland Eriksen's
	message of "Mon, 30 Jan 2006 10:46:39 +0100")
Message-ID: <8764o29eh2.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Curious about GRUB and EFI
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
X-List-Received-Date: Mon, 30 Jan 2006 10:56:53 -0000

Haakon Meland Eriksen <haakon@nhn.no> writes:

Hi,

> It shows that HP has developed ELILO - EFI Linux Loader, a native EFI 
> application. The home page is http://elilo.sourceforge.net/, and it is 
> licensed under the GNU GPL. 
>
> Is the GRUB2 development team implementing/planning to do make GRUB2 EFI 
> compatible? If so, what is your current status and future plans? Is EFI an 
> Intel proprietary solution, or is it an open standard?

There is support for GPT in GRUB 2.  This is the partitioning scheme
used by EFI.  The EFI standard seems to be open and there is even a
reference implementation for the PC you can download from the Intel
website.

I really want to implement EFI support for GRUB 2.  But I do not have
a box that natively supports EFI.  And I couldn't get the Intel
implementation to work properly (readying stuff from fat).  If you can
get the Intel implementation to load ELILO, I am certainly willing to
look into this when I have the time.

--
Marco



