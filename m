Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MqoN3-0005NY-R2
	for mharc-grub-devel@gnu.org; Thu, 24 Sep 2009 09:28:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MqoN2-0005NT-O0
	for grub-devel@gnu.org; Thu, 24 Sep 2009 09:28:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MqoMy-0005Mx-CK
	for grub-devel@gnu.org; Thu, 24 Sep 2009 09:28:28 -0400
Received: from [199.232.76.173] (port=52729 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MqoMy-0005Mu-42
	for grub-devel@gnu.org; Thu, 24 Sep 2009 09:28:24 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:41214 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MqoMx-0002Jw-P3
	for grub-devel@gnu.org; Thu, 24 Sep 2009 09:28:23 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MqoMu-0006Mw-SH
	for grub-devel@gnu.org; Thu, 24 Sep 2009 15:28:20 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MqoMt-0002nj-Es
	for grub-devel@gnu.org; Thu, 24 Sep 2009 15:28:19 +0200
Date: Thu, 24 Sep 2009 15:28:19 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20090924132819.GA10760@thorin>
References: <20090921201949.GA4485@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20090921201949.GA4485@thorin>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: at_keyboard and checkkey()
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
X-List-Received-Date: Thu, 24 Sep 2009 13:28:28 -0000


I opted for committing a smaller fix.  It's not completely satisfactory, but
it's less intrusive and hence more suitable for the 1.97 release.

After 1.97 is out, this will probably need some restructuring (e.g.
implementing queues and/or an interrupt handler).

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


