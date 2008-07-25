Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KMU2N-0000Ex-AA
	for mharc-grub-devel@gnu.org; Fri, 25 Jul 2008 16:37:15 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KMU2K-0000B2-Dz
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:37:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KMU2I-000097-TH
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:37:12 -0400
Received: from [199.232.76.173] (port=36555 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KMU2I-000090-Pe
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:37:10 -0400
Received: from aybabtu.com ([69.60.117.155]:33359)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KMU2I-0008FX-9O
	for grub-devel@gnu.org; Fri, 25 Jul 2008 16:37:10 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KMTw6-0005SN-Hj
	for grub-devel@gnu.org; Fri, 25 Jul 2008 22:30:46 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KMU1P-0004o7-9h
	for grub-devel@gnu.org; Fri, 25 Jul 2008 22:36:15 +0200
Date: Fri, 25 Jul 2008 22:36:15 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080725203615.GB18149@thorin>
References: <1216488291.23098.37.camel@sycorax>
	<1216566394.8334.10.camel@localhost>
	<1216631588.10092.20.camel@sycorax> <20080722214749.GE15111@thorin>
	<1216806027.3133.23.camel@sycorax>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1216806027.3133.23.camel@sycorax>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Putting core.img anywhere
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
X-List-Received-Date: Fri, 25 Jul 2008 20:37:13 -0000

On Wed, Jul 23, 2008 at 11:40:27AM +0200, Jean-Christophe Haessig wrote:
> > Furthermore, the scheme you propose looks overly complicated [1]
> 
> Complicated ?? You must be kidding me ! A ten-year old would understand
> it. It is way more complicated to include filesystem support in a
> bootloader.
> In fact I thought about this scheme because one of the features of GRUB
> (compared to LILO) was to work without having to reinstall each time a
> kernel is altered. I included the random number chain scheme to keep the
> thing woking even if the core.img file was moved by accident. Random
> numbers were just here to minimize the risk of using a wrong block that
> just happens to have the correct value. 
> But using a simple blocklist (just as LILO does) to locate the core.img
> would also work (and is quite less complicated), just a little less
> robust. I wonder why this isn't alredady possible, BTW.

Block lists aren't reliable, and a random number chain scheme looks overly
complex for solving a trivial problem (i.e. reserve enough raw space for
GRUB).

Please propose a scheme that is simple and robust.  It's not much to ask,
since we have that already by using partition tables.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What good is a phone call… if you are unable to speak?
(as seen on /.)


