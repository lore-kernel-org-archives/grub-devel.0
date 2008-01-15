Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEmQt-0000n5-Qt
	for mharc-grub-devel@gnu.org; Tue, 15 Jan 2008 09:06:27 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEmQr-0000mr-UT
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:06:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEmQq-0000ma-GO
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:06:25 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEmQq-0000mX-BE
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:06:24 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEmQq-000164-2f
	for grub-devel@gnu.org; Tue, 15 Jan 2008 09:06:24 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEmQo-0004zu-PQ
	for grub-devel@gnu.org; Tue, 15 Jan 2008 15:06:23 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEmPS-0002h4-5C
	for grub-devel@gnu.org; Tue, 15 Jan 2008 15:04:58 +0100
Date: Tue, 15 Jan 2008 15:04:58 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080115140458.GA10206@thorin>
References: <20080114141015.GA27293@thorin>
	<200801142132.39086.okuji@enbug.org>
	<20080114204751.GA6888@thorin> <87prw31dje.fsf@xs4all.nl>
	<20080115124115.GC924@thorin> <87wsqbz1ys.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87wsqbz1ys.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] fix flickering timeout message for slow terminals
	(gfxterm)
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
X-List-Received-Date: Tue, 15 Jan 2008 14:06:26 -0000

On Tue, Jan 15, 2008 at 01:51:23PM +0100, Marco Gerards wrote:
> > +void
> > +print_timeout (int timeout, int offset, int second_stage)
> 
> please make this function static.
> 
> Otherwise, I do not see any problems.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


