Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JHPSW-0002R1-U2
	for mharc-grub-devel@gnu.org; Tue, 22 Jan 2008 15:11:00 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JHPSW-0002Qw-39
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:11:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JHPSS-0002Pn-QI
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:10:59 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JHPSS-0002Pb-N7
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:10:56 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JHPSS-0000e4-B5
	for grub-devel@gnu.org; Tue, 22 Jan 2008 15:10:56 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JHPSR-0003GQ-0y
	for grub-devel@gnu.org; Tue, 22 Jan 2008 21:10:55 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JHPQz-0005pa-Pt
	for grub-devel@gnu.org; Tue, 22 Jan 2008 21:09:25 +0100
Date: Tue, 22 Jan 2008 21:09:25 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080122200925.GD21526@thorin>
References: <20080120142238.GA11485@thorin> <878x2j832u.fsf@xs4all.nl>
	<20080121210112.GB15119@thorin> <874pd6994h.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <874pd6994h.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] safety check in claim_heap()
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
X-List-Received-Date: Tue, 22 Jan 2008 20:11:00 -0000

On Mon, Jan 21, 2008 at 10:11:42PM +0100, Marco Gerards wrote:
> > My question is whether it makes sense as a general safety check.
> 
> Well, if it isn't going to occur with the current firmware
> implementations, I do not see the use.  But it will not hurt either.
> Simply, I do not care either way...  I leave this up to you ;-)

Ok, I checked that in.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


