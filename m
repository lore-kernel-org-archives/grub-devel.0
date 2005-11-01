Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EWyG3-0003nw-1T
	for mharc-grub-devel@gnu.org; Tue, 01 Nov 2005 10:41:07 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EWyG1-0003ne-Q9
	for grub-devel@gnu.org; Tue, 01 Nov 2005 10:41:06 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EWyFz-0003ms-Sg
	for grub-devel@gnu.org; Tue, 01 Nov 2005 10:41:05 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EWyFz-0003mo-JH
	for grub-devel@gnu.org; Tue, 01 Nov 2005 10:41:03 -0500
Received: from [212.247.154.140] (helo=swip.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EWyFz-0007rY-Mj
	for grub-devel@gnu.org; Tue, 01 Nov 2005 10:41:03 -0500
X-T2-Posting-ID: dCnToGxhL58ot4EWY8b+QGwMembwLoz1X2yB7MdtIiA=
Received: from [213.103.7.253] (HELO bouh.famille.thibault.fr)
	by mailfe05.swip.net (CommuniGate Pro SMTP 4.3.8)
	with ESMTPS id 387583 for grub-devel@gnu.org;
	Tue, 01 Nov 2005 16:41:02 +0100
Received: from samy by bouh.famille.thibault.fr with local (Exim 4.54)
	id 1EWyFw-0006gn-O3
	for grub-devel@gnu.org; Tue, 01 Nov 2005 16:41:00 +0100
Resent-From: Samuel Thibault <samuel.thibault@ens-lyon.org>
Resent-Date: Tue, 1 Nov 2005 16:41:00 +0100
Resent-Message-ID: <20051101154100.GD9525@bouh.residence.ens-lyon.fr>
Resent-To: grub-devel@gnu.org
Date: Tue, 1 Nov 2005 15:12:32 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: grub-devel@gnu.org
Message-ID: <20051101141232.GH9525@bouh.residence.ens-lyon.fr>
Mime-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/1.5.9i-nntp
Resent-Date: Tue, 01 Nov 2005 16:41:00 +0100
Subject: [GRUB1] Accessibility: Add beep support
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
X-List-Received-Date: Tue, 01 Nov 2005 15:41:06 -0000

Hi,

I know that no new feature are added to grub1, but this really small
feature (it can be just implemented as "echo ^G") would be _much_ useful
for blind people. Please see details on
https://savannah.gnu.org/bugs/?func=detailitem&item_id=14661
I proposed a patch adding an "echo" command:
https://savannah.gnu.org/bugs/download.php?item_id=14661&item_file_id=3077

Could this be commited?

Regards,
Samuel


