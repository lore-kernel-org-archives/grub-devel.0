Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JIA7L-0000wW-Q2
	for mharc-grub-devel@gnu.org; Thu, 24 Jan 2008 17:00:15 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JIA7K-0000vp-0Q
	for grub-devel@gnu.org; Thu, 24 Jan 2008 17:00:14 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JIA7I-0000uk-17
	for grub-devel@gnu.org; Thu, 24 Jan 2008 17:00:13 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JIA7H-0000ub-Nv
	for grub-devel@gnu.org; Thu, 24 Jan 2008 17:00:11 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JIA7H-0003yv-A5
	for grub-devel@gnu.org; Thu, 24 Jan 2008 17:00:11 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JIA5B-0008PX-PY
	for grub-devel@gnu.org; Thu, 24 Jan 2008 22:58:03 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JIA2n-0007N9-3u
	for grub-devel@gnu.org; Thu, 24 Jan 2008 22:55:33 +0100
Date: Thu, 24 Jan 2008 22:55:33 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080124215533.GA28302@thorin>
References: <20080123104737.GA24943@thorin>
	<200801240940.31521.okuji@enbug.org> <20080124123909.GF2249@thorin>
	<200801242226.48948.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200801242226.48948.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] use at_keyboard.c on i386-ieee1275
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
X-List-Received-Date: Thu, 24 Jan 2008 22:00:14 -0000

On Thu, Jan 24, 2008 at 10:26:48PM +0100, Yoshinori K. Okuji wrote:
> On Thursday 24 January 2008 13:39, Robert Millan wrote:
> > So perhaps it's a good idea to release 1.96 with known regressions after
> > all.
> 
> I think that would be a nicer approach at this stage. Anyway, nobody expects 
> that GRUB 2 is rock-solid (am I wrong?),

Not yet.  But in Debian, we plan to start stabilizing on March (we expect to
make GRUB 2 the default in unstable by then).

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


