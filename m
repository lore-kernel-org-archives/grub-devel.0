Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K8dCj-00044S-TJ
	for mharc-grub-devel@gnu.org; Tue, 17 Jun 2008 11:34:41 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K8dCh-00044B-ID
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:34:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K8dCg-00043z-LT
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:34:38 -0400
Received: from [199.232.76.173] (port=44741 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K8dCg-00043w-HT
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:34:38 -0400
Received: from aybabtu.com ([69.60.117.155]:54512)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1K8dCg-0006tA-4C
	for grub-devel@gnu.org; Tue, 17 Jun 2008 11:34:38 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1K8dAO-0004eN-JW
	for grub-devel@gnu.org; Tue, 17 Jun 2008 17:32:17 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1K8dCJ-00027L-8e
	for grub-devel@gnu.org; Tue, 17 Jun 2008 17:34:15 +0200
Date: Tue, 17 Jun 2008 17:34:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080617153415.GA8035@thorin>
References: <ca0f59980806020841u348a74b7h2455c8af4cc29e75@mail.gmail.com>
	<ca0f59980806130008j1e64b42em2d383f3b827aabc0@mail.gmail.com>
	<20080614113703.GA5636@thorin>
	<ca0f59980806140931wbfa825fw39c1e396d0ca5e8d@mail.gmail.com>
	<1213594807.5323.8.camel@dv>
	<ca0f59980806160725w641afa7cpecd1f428ef1840dc@mail.gmail.com>
	<20080616103345.z8afx71pssscs4oo-cebfxv@webmail.spamcop.net>
	<ca0f59980806170721t61ce9ceep3c262efe2d693250@mail.gmail.com>
	<20080617151708.GA7284@thorin> <1213716735.11567.6.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1213716735.11567.6.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] Move ELF program header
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
X-List-Received-Date: Tue, 17 Jun 2008 15:34:39 -0000

On Tue, Jun 17, 2008 at 11:32:15AM -0400, Pavel Roskin wrote:
> 
> The real OpenFirmware fails to recognize modules embedded into the image
> by grub-mkimage.  I remember I spent some time fixing it, but it's
> broken again.

That's strange, it does work on i386 with the "real" OpenFirmware (I think
you're referring to the same implementation)

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


