Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NSxoP-0005qi-7P
	for mharc-grub-devel@gnu.org; Thu, 07 Jan 2010 14:14:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NSxoN-0005oC-5c
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:14:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NSxoI-0005iz-8D
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:14:22 -0500
Received: from [199.232.76.173] (port=53205 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NSxoI-0005io-26
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:14:18 -0500
Received: from mx20.gnu.org ([199.232.41.8]:20973)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NSxoH-0006H2-SV
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:14:17 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8] helo=aybabtu.com)
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NSxoH-0000Pb-9p
	for grub-devel@gnu.org; Thu, 07 Jan 2010 14:14:17 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NSxoG-000118-71; Thu, 07 Jan 2010 20:14:16 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>)
	id 1NSxoF-0003Kd-Ml; Thu, 07 Jan 2010 20:14:15 +0100
Date: Thu, 7 Jan 2010 20:14:15 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100107191415.GH12029@thorin>
References: <4B1D3D7E.5000909@gmail.com> <4B1D5C89.8080104@gmail.com>
	<4B1D6AB9.8070105@gmail.com> <4B1D8664.4070403@gmail.com>
	<20091207235455.GL6439@riva.ucam.org>
	<4B1D9758.1020303@gmail.com> <4B1D9A2D.6000802@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B1D9A2D.6000802@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by mx20.gnu.org: GNU/Linux 2.6 (newer, 3)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Bruce Dubbs <bruce.dubbs@gmail.com>
Subject: Re: autogen.sh warnings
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
X-List-Received-Date: Thu, 07 Jan 2010 19:14:23 -0000

On Mon, Dec 07, 2009 at 06:13:33PM -0600, Bruce Dubbs wrote:
> Vladimir 'φ-coder/phcoder' Serbinenko wrote:
>
>> Why can't Makefile.in moved to Makefile.am and then just let automake
>> mostly copy Makefile.am to Makefile.in ? (I'm automake newbie), just an idea
>
> I've been invoking automake for years, but not writing for it.  I'll  
> volunteer to try to make a proper Makefile.am.  No guarantees.

Excellent.  I've just added a task for this:

  https://savannah.gnu.org/task/index.php?10063

If you're still interested, could you assign it to yourself?

Thanks!

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


