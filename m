Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUjtD-0002q6-5r
	for mharc-grub-devel@gnu.org; Sat, 25 Jul 2009 12:14:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUjtB-0002q1-FB
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:14:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUjt6-0002nT-DD
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:14:25 -0400
Received: from [199.232.76.173] (port=45751 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUjt6-0002nO-B5
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:14:20 -0400
Received: from aybabtu.com ([69.60.117.155]:56011)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MUjt5-0002Ly-Uj
	for grub-devel@gnu.org; Sat, 25 Jul 2009 12:14:20 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUin2-00028A-JN
	for grub-devel@gnu.org; Sat, 25 Jul 2009 17:04:01 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MUjt3-0003EV-Dj
	for grub-devel@gnu.org; Sat, 25 Jul 2009 18:14:17 +0200
Date: Sat, 25 Jul 2009 18:14:17 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090725161417.GE12326@thorin>
References: <4A674145.9040200@redhat.com> <1248282253.3517.28.camel@fz.local>
	<d7ead6de0907221012h6909ba16u6fa301da142028fe@mail.gmail.com>
	<4A675D2F.3080707@redhat.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4A675D2F.3080707@redhat.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 1)
Subject: Re: grub-0.97/btrfs: the files fsys_btrfs.c, btrfs.h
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
X-List-Received-Date: Sat, 25 Jul 2009 16:14:25 -0000

On Wed, Jul 22, 2009 at 08:40:47PM +0200, Edward Shishkin wrote:
>>> Anyway, nice to see that you work on btrfs for grub.
>>> But grub-legacy is totally dead now, it would be better if you would put
>>> your efforts into grub2.
>>>     
>
> Mm.. I am not an individual contributor.
> I work for RHEL and Fedora, which is on grub-0.97 for now..

Hi Edward,

GRUB Legacy is free software, and we're glad that it is useful to RHEL and
Fedora, but please understand that it is not currently supported by us.  It'd
be in Red Hat's best interest to contemplate a transition to GRUB 2, which is
where the development effort is moving towards nowadays.

Debian and Ubuntu have already committed to this goal.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


