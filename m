Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKIQU-000866-1R
	for mharc-grub-devel@gnu.org; Wed, 30 Jan 2008 14:16:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKIQS-00085r-Ka
	for grub-devel@gnu.org; Wed, 30 Jan 2008 14:16:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKIQO-00085N-2C
	for grub-devel@gnu.org; Wed, 30 Jan 2008 14:16:48 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKIQN-00085K-Vh
	for grub-devel@gnu.org; Wed, 30 Jan 2008 14:16:44 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKIQN-0004bg-Kn
	for grub-devel@gnu.org; Wed, 30 Jan 2008 14:16:43 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKIQK-0004eJ-C3
	for grub-devel@gnu.org; Wed, 30 Jan 2008 20:16:42 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKIOY-0000NV-N6
	for grub-devel@gnu.org; Wed, 30 Jan 2008 20:14:50 +0100
Date: Wed, 30 Jan 2008 20:14:50 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080130191450.GA1393@thorin>
References: <1201378308.10461.10.camel@k9.localnet>
	<20080127085650.GB11381@thorin>
	<20080129053051.GY1341@kirkkit.kollasch.net>
	<20080129134707.GF27435@thorin>
	<20080130003750.GB1341@kirkkit.kollasch.net>
	<20080130132314.GA15277@thorin>
	<1201701103.17791.9.camel@k9.localnet>
	<20080130140017.GA16576@thorin> <fnq94r$9fc$1@ger.gmane.org>
	<1201720010.27623.26.camel@k9.localnet>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201720010.27623.26.camel@k9.localnet>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Compiling grub2 on *BSD?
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
X-List-Received-Date: Wed, 30 Jan 2008 19:16:49 -0000

On Wed, Jan 30, 2008 at 11:06:50AM -0800, walt wrote:
> 
> > Anyway, your suggestion helps, but not quite enough.  The c code now
> > compiles and links okay into *.mod files, but now __enable_execute_stack
> > shows up in several und-*.lst files...
> 
> I've been hacking the various flags for elf.mod just to get *any* module
> to link properly but no luck.  Here is the actual text printed by gcc 
> as it links elf.mod:

You don't need any of that.  Just make __enable_execute_stack appear in
def-kernel.lst.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


