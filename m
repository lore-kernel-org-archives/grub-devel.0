Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KxSZe-0006sC-HR
	for mharc-grub-devel@gnu.org; Tue, 04 Nov 2008 15:32:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KxSZd-0006s7-0W
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:32:25 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KxSZb-0006rs-3O
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:32:24 -0500
Received: from [199.232.76.173] (port=50501 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KxSZa-0006rp-Vv
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:32:23 -0500
Received: from aybabtu.com ([69.60.117.155]:56157)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KxSZb-0004j4-D3
	for grub-devel@gnu.org; Tue, 04 Nov 2008 15:32:23 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KxSYr-0000Pq-U3
	for grub-devel@gnu.org; Tue, 04 Nov 2008 21:31:38 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KxSYs-0007Q4-8E
	for grub-devel@gnu.org; Tue, 04 Nov 2008 21:31:38 +0100
Date: Tue, 4 Nov 2008 21:31:38 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081104203138.GA28476@thorin>
References: <20080901092753.3918cf73@gamma.lan>
	<20081004214640.5ab21f53@gibibit.com> <48E87FB9.8070603@nic.fi>
	<20081030121106.4efffecc@gibibit.com>
	<20081030205736.7e080a5e@gibibit.com>
	<c56587950810311131w29365e5cp7c6bc7c27c38edc2@mail.gmail.com>
	<20081031125032.13ab8b06@gibibit.com> <4910AE5A.8050004@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4910AE5A.8050004@nic.fi>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] GSoC #10 new font engine (UTF-8 support+bugfix)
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
X-List-Received-Date: Tue, 04 Nov 2008 20:32:25 -0000

On Tue, Nov 04, 2008 at 10:19:38PM +0200, Vesa Jääskeläinen wrote:
> 
> Font issue is actually a bit problematic. At least there has to be some
> font somewhere that we can give to users so they can actually use
> graphical terminal :)
> 
> Are there any free fonts that we can use ?

Isn't unifont good enough?  The Debian packages have been using that for
ages.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


