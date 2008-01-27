Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJ4Xt-0007SG-AV
	for mharc-grub-devel@gnu.org; Sun, 27 Jan 2008 05:15:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJ4Xr-0007S7-QI
	for grub-devel@gnu.org; Sun, 27 Jan 2008 05:15:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJ4Xn-0007Ri-Vh
	for grub-devel@gnu.org; Sun, 27 Jan 2008 05:15:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJ4Xn-0007Rf-Py
	for grub-devel@gnu.org; Sun, 27 Jan 2008 05:15:19 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>)
	id 1JJ4Xj-00089p-No; Sun, 27 Jan 2008 05:15:15 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1JJ4Xi-00058W-1x; Sun, 27 Jan 2008 11:15:14 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1JJ4WD-00042O-M7; Sun, 27 Jan 2008 11:13:41 +0100
Date: Sun, 27 Jan 2008 11:13:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: Pavel Roskin <proski@gnu.org>
Message-ID: <20080127101341.GA15445@thorin>
References: <20080126232811.19279.49191.stgit@dv.roinet.com>
	<20080126232823.19279.25498.stgit@dv.roinet.com>
	<20080127090233.GC11381@thorin>
	<20080127042731.4y2181hfk04so848@webmail.spamcop.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20080127042731.4y2181hfk04so848@webmail.spamcop.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH 3/3] Work around "CLAIM failed" on PowerMac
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
X-List-Received-Date: Sun, 27 Jan 2008 10:15:24 -0000

On Sun, Jan 27, 2008 at 04:27:31AM -0500, Pavel Roskin wrote:
> Quoting Robert Millan <rmh@aybabtu.com>:
> 
> >On Sat, Jan 26, 2008 at 06:28:23PM -0500, Pavel Roskin wrote:
> >>-  return ALIGN_UP(_end, GRUB_MOD_ALIGN);
> >>+  return ALIGN_UP(_end + GRUB_MOD_GAP, GRUB_MOD_ALIGN);
> >
> >Did you check if the requirement is just a bigger alignment rather than
> >a gap?
> 
> Yes, I checked that.  I wish it would be bigger alignment, but it's not.

Ah, ok.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


