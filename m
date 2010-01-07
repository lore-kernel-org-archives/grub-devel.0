Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSxcC-0004UK-Ug
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 14:01:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSxcB-0004SY-06
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:01:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSxc6-0004Mz-EZ
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:01:46 -0500
Received: from [199.232.76.173] (port=39673 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSxc6-0004MZ-5p
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:01:42 -0500
Received: from mx20.gnu.org ([199.232.41.8]:20531)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NSxc5-0001jA-LJ
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:01:41 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxc4-000830-SZ
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:01:41 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxbx-0000zs-O7
	for grub-devel@gnu.org; Thu, 07 Jan 2010 20:01:33 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxbx-0003Gl-7n
	for grub-devel@gnu.org; Thu, 07 Jan 2010 20:01:33 +0100
Date: Thu, 7 Jan 2010 20:01:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107190133.GF12029@thorin>
References: <4B139A02.7040303@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B139A02.7040303@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-Greylist: delayed 105062 seconds by postgrey-1.27 at nadesico;
	Thu, 07 Jan 2010 14:01:34 EST
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
Subject: Re: [PATCH] Optimise scrolling by avoiding function calls and
	aligned memory copy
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
X-List-Received-Date: Thu, 07 Jan 2010 19:01:47 -0000

On Mon, Nov 30, 2009 at 11:10:10AM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Available in experimental. In QEMU benchmark scrolling 1000 lines
> decreased from 72s to 32s.

Please can you merge this in trunk?

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


