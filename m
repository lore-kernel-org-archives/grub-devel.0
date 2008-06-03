Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3dlT-0005NB-Vt
	for mharc-grub-devel@gnu.org; Tue, 03 Jun 2008 17:09:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3dlS-0005MX-4Y
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:09:54 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3dlQ-0005Ly-Kt
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:09:53 -0400
Received: from [199.232.76.173] (port=33820 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3dlQ-0005Lu-Ei
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:09:52 -0400
Received: from aybabtu.com ([69.60.117.155]:36623)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K3dlQ-0006iX-7L
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:09:52 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K3dkM-0006iU-Mz
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:08:47 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K3dkz-0002p4-FL
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:09:25 +0200
Date: Tue, 3 Jun 2008 23:09:25 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080603210925.GA10712@thorin>
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Environment block support for grub2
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
X-List-Received-Date: Tue, 03 Jun 2008 21:09:54 -0000


I've been thinking a bit more about this, and I think it should be
possible to solve the problem at hand without extending the existing
framework.  I'm concerned about finding a solution that is as simple
(and small) as possible.

Do you mind waiting a few days?  I'll send a proposal tomorrow or so.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


