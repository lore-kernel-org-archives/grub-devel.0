Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1J75oT-0008IE-Vk
	for mharc-grub-devel@gnu.org; Tue, 25 Dec 2007 04:11:01 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1J75oS-0008GN-K1
	for grub-devel@gnu.org; Tue, 25 Dec 2007 04:11:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1J75oQ-0008Do-Rt
	for grub-devel@gnu.org; Tue, 25 Dec 2007 04:11:00 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1J75oQ-0008Dj-Pl
	for grub-devel@gnu.org; Tue, 25 Dec 2007 04:10:58 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1J75oQ-0007AE-Mj
	for grub-devel@gnu.org; Tue, 25 Dec 2007 04:10:58 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1J75oO-0005dN-Mq
	for grub-devel@gnu.org; Tue, 25 Dec 2007 10:10:57 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1J75o9-0002wl-4H
	for grub-devel@gnu.org; Tue, 25 Dec 2007 10:10:41 +0100
Date: Tue, 25 Dec 2007 10:10:41 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071225091041.GA10985@thorin>
References: <20071223191115.GA9991@thorin> <200712242041.07626.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200712242041.07626.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] unifont.hex processing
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
X-List-Received-Date: Tue, 25 Dec 2007 09:11:00 -0000

On Mon, Dec 24, 2007 at 08:41:07PM +0100, Yoshinori K. Okuji wrote:
> On Sunday 23 December 2007 20:11, Robert Millan wrote:
> > This adds unifont.hex processing to the build system, when ever that file
> > is found, and generates/installs common pff files as detailed in
> > http://grub.enbug.org/gfxterm
> 
> This looks good to me. Please go ahead.

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


