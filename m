Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mmzi6-0004eM-9k
	for mharc-grub-devel@gnu.org; Sun, 13 Sep 2009 20:46:26 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mmzi4-0004a5-Fe
	for grub-devel@gnu.org; Sun, 13 Sep 2009 20:46:24 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mmzhz-0004WW-IC
	for grub-devel@gnu.org; Sun, 13 Sep 2009 20:46:23 -0400
Received: from [199.232.76.173] (port=42175 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mmzhz-0004WM-9W
	for grub-devel@gnu.org; Sun, 13 Sep 2009 20:46:19 -0400
Received: from mail.nebonet.com ([69.168.69.3]:42436)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <omniflux+lists@omniflux.com>) id 1Mmzhy-0004Eo-Tb
	for grub-devel@gnu.org; Sun, 13 Sep 2009 20:46:19 -0400
Received: from localhost (scanner.noc.nebonet.com [10.255.255.4])
	by mail.nebonet.com (Postfix) with ESMTP id 58F5919D99E
	for <grub-devel@gnu.org>; Sun, 13 Sep 2009 18:46:15 -0600 (MDT)
Received: from [69.168.72.100] (virtualuplink.omniflux.com [69.168.72.100])
	(using TLSv1 with cipher DHE-RSA-AES256-SHA (256/256 bits))
	(No client certificate requested)
	(Authenticated sender: josh@mail.nebonet.com)
	by mail.nebonet.com (Postfix) with ESMTPSA id 3488C19D98F
	for <grub-devel@gnu.org>; Sun, 13 Sep 2009 18:46:14 -0600 (MDT)
Message-ID: <4AAD921A.20707@omniflux.com>
Date: Sun, 13 Sep 2009 18:45:14 -0600
From: Omni Flux <omniflux+lists@omniflux.com>
User-Agent: Thunderbird 2.0.0.23 (Windows/20090812)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: PXE info gateway is 0.0.0.0?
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
X-List-Received-Date: Mon, 14 Sep 2009 00:46:25 -0000

When I issue the command "pxe -i" my gateway is reported as 0.0.0.0, 
however I am still able to talk to my tftp server on a different subnet.

The PXE client reports the correct gateway immediately before loading 
grub2. Is this a display bug, or is there a second gateway field 
involved in PXE booting that I am not aware of?

I am running 1.97~beta3.

-- 
Omni Flux


