Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJRSW-000660-KF
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 05:43:24 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJRST-00064z-G3
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:43:21 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJRSR-00064F-2z
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:43:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJRSP-000641-Hi
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:43:18 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJRSP-00020P-2t
	for grub-devel@gnu.org; Mon, 28 Jan 2008 05:43:17 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJRSL-0007UL-I2
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:43:15 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJRQa-000063-4v
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:41:24 +0100
Date: Mon, 28 Jan 2008 11:41:24 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080128104124.GA32702@thorin>
References: <fna6pi$jlr$1@ger.gmane.org> <20080124143306.GB8248@thorin>
	<20080124145317.GA9385@thorin> <1201193272.334.2.camel@k9.localnet>
	<20080124171206.GA1515@thorin>
	<ca0f59980801260701t33fa019ct1a0175c9a63a8462@mail.gmail.com>
	<1201382697.541.11.camel@k9.localnet>
	<20080127085329.GA11381@thorin> <87bq76xr7w.fsf@xs4all.nl>
	<ca0f59980801280206r2395d173kae2360f8c79d3f4d@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ca0f59980801280206r2395d173kae2360f8c79d3f4d@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: booting kernel of NetBSD (Re: UFS (FFS) support seems broken in
	grub2)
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
X-List-Received-Date: Mon, 28 Jan 2008 10:43:22 -0000

On Mon, Jan 28, 2008 at 06:06:51PM +0800, Bean wrote:
> 
> grub-probe is nice, but i normally use grub-fstest to debug fs
> problem, because it have more options.

Ah, I noticed grub-fstest is not in CVS yet.  I'll comment on your patch now..

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


