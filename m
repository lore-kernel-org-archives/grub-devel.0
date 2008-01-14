Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JEWFJ-0006rj-1R
	for mharc-grub-devel@gnu.org; Mon, 14 Jan 2008 15:49:25 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JEWFH-0006r6-6l
	for grub-devel@gnu.org; Mon, 14 Jan 2008 15:49:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JEWFE-0006qu-Ry
	for grub-devel@gnu.org; Mon, 14 Jan 2008 15:49:21 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JEWFE-0006qr-LS
	for grub-devel@gnu.org; Mon, 14 Jan 2008 15:49:20 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JEWFE-00042e-JY
	for grub-devel@gnu.org; Mon, 14 Jan 2008 15:49:20 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JEWFC-0003Pf-Qe
	for grub-devel@gnu.org; Mon, 14 Jan 2008 21:49:19 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JEWDn-0001pU-4w
	for grub-devel@gnu.org; Mon, 14 Jan 2008 21:47:51 +0100
Date: Mon, 14 Jan 2008 21:47:51 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080114204751.GA6888@thorin>
References: <20080114141015.GA27293@thorin>
	<200801142132.39086.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <200801142132.39086.okuji@enbug.org>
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
X-List-Received-Date: Mon, 14 Jan 2008 20:49:23 -0000

On Mon, Jan 14, 2008 at 09:32:39PM +0100, Yoshinori K. Okuji wrote:
> On Monday 14 January 2008 15:10, Robert Millan wrote:
> > As subject says.  Based on suggestions from Vesa.
> 
> Why do you want to use a nested function?

No special reason;  just to restrict the namespace use to the scope where
it'll be needed, and avoid passing of parameters (offset, timeout).

I'm fine with moving it out if that's preferred.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


