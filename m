Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JOefD-0001Mb-Pl
	for mharc-grub-devel@gnu.org; Mon, 11 Feb 2008 14:50:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JOefC-0001MW-Qy
	for grub-devel@gnu.org; Mon, 11 Feb 2008 14:50:02 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JOef9-0001MH-US
	for grub-devel@gnu.org; Mon, 11 Feb 2008 14:50:02 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JOef9-0001ME-Ow
	for grub-devel@gnu.org; Mon, 11 Feb 2008 14:49:59 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JOef9-0001dR-BF
	for grub-devel@gnu.org; Mon, 11 Feb 2008 14:49:59 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JOef6-0000yW-LL
	for grub-devel@gnu.org; Mon, 11 Feb 2008 20:49:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JOedP-0007y8-DI
	for grub-devel@gnu.org; Mon, 11 Feb 2008 20:48:11 +0100
Date: Mon, 11 Feb 2008 20:48:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080211194811.GB30364@thorin>
References: <20080211160152.GA7448@thorin>
	<1202755197.24963.17.camel@peder.flower>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1202755197.24963.17.camel@peder.flower>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] improve error handling in util/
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
X-List-Received-Date: Mon, 11 Feb 2008 19:50:03 -0000

On Mon, Feb 11, 2008 at 07:39:56PM +0100, Jan Nieuwenhuizen wrote:
> Robert Millan:
> > This improves error handling notably in util/.  For example, from:
> > 
> > $ ./grub-probe -t fs /
> > grub-probe: error: cannot find a GRUB drive for /dev/sda1.
> 
> Sorry, still get the constant error message.
> 
> $ ./grub-probe -t partmap /boot
> error: unknown device
> grub-probe: error: unknown device

And with -vv ?

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


