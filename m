Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NXMkD-0004ZL-7J
	for mharc-grub-devel@gnu.org; Tue, 19 Jan 2010 17:40:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NXMk9-0004Yc-Bd
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:40:13 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NXMk4-0004Xw-Qs
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:40:12 -0500
Received: from [199.232.76.173] (port=43486 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NXMk4-0004Xt-Ie
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:40:08 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47664 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NXMk3-0004t4-K5
	for grub-devel@gnu.org; Tue, 19 Jan 2010 17:40:08 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NXMk1-0008NL-5b; Tue, 19 Jan 2010 23:40:06 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NXMjz-0002H6-E3; Tue, 19 Jan 2010 23:40:03 +0100
Date: Tue, 19 Jan 2010 23:40:03 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100119224003.GD8599@thorin>
References: <d019d53c1001140131v7c451e56o9f21e3cd2d2eb3ea@mail.gmail.com>
	<20100118094915.342a0469@svelte>
	<20100118181536.GV5847@riva.ucam.org>
	<20100118124856.56ddd786@svelte>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20100118124856.56ddd786@svelte>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Cc: cjwatson@ubuntu.com
Subject: Re: Bazaar workflow for GRUB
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
X-List-Received-Date: Tue, 19 Jan 2010 22:40:13 -0000

On Mon, Jan 18, 2010 at 12:48:56PM -0800, Colin D Bennett wrote:
> 
> I mainly afraid of trunk checkouts because it tempts people to
> actually make code changes directly in the checkout,

I think this is fine for small changes.  Bigger efforts can easily use a
branch (either local or published) and then merge it into trunk.

We had worse problems with the situation Colin Watson described.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


