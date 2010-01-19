Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXN8c-0003vZ-MJ
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 18:05:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXN8b-0003uP-51
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:05:29 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXN8W-0003r0-J0
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:05:28 -0500
Received: from [199.232.76.173] (port=56727 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXN8V-0003qr-OD
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:05:23 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:43439 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NXN8S-0008IX-7u
	for grub-devel@gnu.org; Tue, 19 Jan 2010 18:05:23 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXN8M-0000Ei-4A
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:05:14 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NXN8K-0002Mc-LQ
	for grub-devel@gnu.org; Wed, 20 Jan 2010 00:05:12 +0100
Date: Wed, 20 Jan 2010 00:05:12 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100119230512.GH8599@thorin>
References: <d019d53c1001082127q43e7064cgc639fda1089f7275@mail.gmail.com>
	<d019d53c1001142012g1bbd8b73we637f9d3853e0f1f@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <d019d53c1001142012g1bbd8b73we637f9d3853e0f1f@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] Some tests using unit-testing-framework
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 19 Jan 2010 23:05:29 -0000

On Fri, Jan 15, 2010 at 09:42:29AM +0530, BVK Chaitanya wrote:
> An updated patch for the same is attached.  Its been updated to the
> latest trunk (with unit-testing-framework).

New files (except trivial ones like tests/grub_script_echo_keywords.in)
should have the GRUB GPLv3+ copyright/license header.

Btw, feel free to commit this and also add new tests directly into trunk,
as long as they can run succesfuly in any sane build environment.

Thanks

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


