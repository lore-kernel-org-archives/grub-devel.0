Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jbi6Q-0004hT-EO
	for mharc-grub-devel@gnu.org; Tue, 18 Mar 2008 16:08:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jbi6O-0004fC-LL
	for grub-devel@gnu.org; Tue, 18 Mar 2008 16:08:04 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jbi6K-0004bD-9f
	for grub-devel@gnu.org; Tue, 18 Mar 2008 16:08:03 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jbi6J-0004an-S1
	for grub-devel@gnu.org; Tue, 18 Mar 2008 16:07:59 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1Jbi6J-0007ZF-Ew
	for grub-devel@gnu.org; Tue, 18 Mar 2008 16:07:59 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1Jbi6I-0006Ci-1p
	for grub-devel@gnu.org; Tue, 18 Mar 2008 21:07:58 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1Jbi67-0003Af-QE
	for grub-devel@gnu.org; Tue, 18 Mar 2008 21:07:47 +0100
Date: Tue, 18 Mar 2008 21:07:47 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080318200747.GA13944@thorin>
References: <200803162241.25560.bhyoram@zahav.net.il>
	<1205700552.10969.15.camel@dv> <20080318120213.GA13822@thorin>
	<200803182131.29217.bhyoram@zahav.net.il>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200803182131.29217.bhyoram@zahav.net.il>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: whereis grub shell ?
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
X-List-Received-Date: Tue, 18 Mar 2008 20:08:05 -0000

On Tue, Mar 18, 2008 at 09:31:28PM +0200, yoram bar haim wrote:
> On Tuesday 18 March 2008 14:02:13 Robert Millan wrote:
> > But it isn't the "grub shell" any
> 
> So a real grub-hsell functionality does not exist anymore ?
> I work on grub2 support in the restart menu of kde4 everything (parsing 
> grub.cfg and letting the user choose boot option) works except of really 
> settings the defualt option for next boot... I can modify grub.cfg but is 
> ugly. is there a good way to do this ?

I don't understand what you want to do.  But the usual way to generate
grub.cfg is with update-grub.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


