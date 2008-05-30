Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K22Rz-0003db-KS
	for mharc-grub-devel@gnu.org; Fri, 30 May 2008 07:07:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K22Rx-0003d0-IB
	for grub-devel@gnu.org; Fri, 30 May 2008 07:07:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K22Rv-0003cX-GJ
	for grub-devel@gnu.org; Fri, 30 May 2008 07:07:08 -0400
Received: from [199.232.76.173] (port=38401 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K22Rv-0003cS-BI
	for grub-devel@gnu.org; Fri, 30 May 2008 07:07:07 -0400
Received: from aybabtu.com ([69.60.117.155]:40353)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K22Ru-0001ly-SA
	for grub-devel@gnu.org; Fri, 30 May 2008 07:07:07 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1K22RU-00033I-Cc; Fri, 30 May 2008 13:06:40 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1K22Rk-0007oD-EG; Fri, 30 May 2008 13:06:56 +0200
Date: Fri, 30 May 2008 13:06:56 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080530110656.GA29946@thorin>
References: <alpine.LRH.1.10.0805301224580.27348@horsea.3ti.be>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <alpine.LRH.1.10.0805301224580.27348@horsea.3ti.be>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Cc: Tim Verhoeven <tim.verhoeven.be@gmail.com>,
	Alasdair Kergon <agk@redhat.com>
Subject: Re: LVM and LVM2 support in Grub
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
X-List-Received-Date: Fri, 30 May 2008 11:07:09 -0000

On Fri, May 30, 2008 at 12:52:24PM +0200, Dag Wieers wrote:
> Hi guys,
> 
> Today I met Alasdair Kergon again and Tim brought up the question when we 
> can expect LVM support in Grub. This is a feature that is now missing for 
> some time and a lot of people are waiting for this.

LVM is already supported, although it's a bit buggy and some rare use cases
don't work well yet.

If you find bugs, reports are welcome.  As for unsupported use case, it doesn't
work if you're booting from the LVM device itself.  We already know why this
happens, but nobody had time to fix it (help is welcome, I can give more
details if desired).

Thanks

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


