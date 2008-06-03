Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3doi-0006El-RE
	for mharc-grub-devel@gnu.org; Tue, 03 Jun 2008 17:13:16 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3doh-0006ED-8M
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:13:15 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3doe-0006D1-Hr
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:13:14 -0400
Received: from [199.232.76.173] (port=55270 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3doe-0006Cy-F9
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:13:12 -0400
Received: from aybabtu.com ([69.60.117.155]:36625)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K3doe-0007M6-5N
	for grub-devel@gnu.org; Tue, 03 Jun 2008 17:13:12 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K3dnl-0006io-MQ
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:12:18 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K3doP-0002rZ-JR
	for grub-devel@gnu.org; Tue, 03 Jun 2008 23:12:57 +0200
Date: Tue, 3 Jun 2008 23:12:57 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080603211257.GB10712@thorin>
References: <20080602135014.GA4563@thorin> <1212415910.3659.0.camel@rd>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1212415910.3659.0.camel@rd>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] register dummy drive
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
X-List-Received-Date: Tue, 03 Jun 2008 21:13:15 -0000

On Mon, Jun 02, 2008 at 10:11:50AM -0400, Pavel Roskin wrote:
> On Mon, 2008-06-02 at 15:50 +0200, Robert Millan wrote:
> > There's no reason grub-probe should fail if it can't resolve drive, when we
> > just asked for -t fs, -t fs_uuid or -t partmap.
> > 
> > This patch solves the problem by spliting device/drive map[] entry registration
> > into a separate function, and using that from grub-probe.c to register a dummy
> > drive that will last during the current execution.
> 
> Cannot hostfs be used by default for all userspace utilities?

Part of what makes grub-probe interesting is that it shares a lot of code with
the freestanding GRUB you will run later, so when it is used during
grub-install & update-grub, it is very useful to catch possible problems.  I
think hostfs would defeat that purpose.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


