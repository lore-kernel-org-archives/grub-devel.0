Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JKaYg-0001PQ-CS
	for mharc-grub-devel@gnu.org; Thu, 31 Jan 2008 09:38:30 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JKaYd-0001Nt-E4
	for grub-devel@gnu.org; Thu, 31 Jan 2008 09:38:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JKaYb-0001Mo-Uq
	for grub-devel@gnu.org; Thu, 31 Jan 2008 09:38:26 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JKaYb-0001Me-OO
	for grub-devel@gnu.org; Thu, 31 Jan 2008 09:38:25 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JKaYb-0007R0-FW
	for grub-devel@gnu.org; Thu, 31 Jan 2008 09:38:25 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JKaWa-0006KK-K0
	for grub-devel@gnu.org; Thu, 31 Jan 2008 15:36:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JKaUU-0004u9-UI
	for grub-devel@gnu.org; Thu, 31 Jan 2008 15:34:10 +0100
Date: Thu, 31 Jan 2008 15:34:10 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080131143410.GA18526@thorin>
References: <1201769188.10303.21.camel@solid.paris.klabs.be>
	<200801311228.51594.okuji@enbug.org>
	<20080131125000.GC15484@thorin>
	<200801311443.59316.okuji@enbug.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <200801311443.59316.okuji@enbug.org>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Docs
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
X-List-Received-Date: Thu, 31 Jan 2008 14:38:27 -0000

On Thu, Jan 31, 2008 at 02:43:59PM +0100, Yoshinori K. Okuji wrote:
> On Thursday 31 January 2008 13:50, Robert Millan wrote:
> > On Thu, Jan 31, 2008 at 12:28:50PM +0100, Yoshinori K. Okuji wrote:
> > > Anyway, the best way of using texinfo is to start from examples. In our
> > > case, you can copy the manual from GRUB Legacy, and tweak it. FYI, Emacs
> > > supports texinfo very well.
> >
> > If the manual from GRUB Legacy (or a derived version under the same
> > license) is in GFDL with invariant sections or front/back cover texts, I
> > won't be able to add this in the Debian package.
> >
> > Is there a way we can get around this?  GFDL is fine as far as Debian is
> > concerned, only invariant sections and front/back cover texts are a
> > problem.
> 
> The GRUB manual is licensed under the traditional "as-is" term. It was only 
> because GFDL hadn't been born yet when I wrote the manual, and I stopped 
> working on GRUB Legacy when the FSF urged me to change the license.
> 
> As the manual is not so long, and the FSF hasn't published a paper version, we 
> can omit Invariant Sections. However, we must change the license to GFDL in 
> GRUB 2, anyway. You can see more info here:
> 
> http://www.gnu.org/prep/maintain/html_node/License-Notices-for-Documentation.html
> 
> If the FSF wants to print it out, I will not hesitate to add Invariant 
> Sections. Actually, there was a chance that a printed version would be 
> published, but it was not done, because I pointed out that it had some 
> incomplete chapters, so not tolerable for the payment, and I didn't make 
> effort on finishing them.

We can continue to work together in documentation untill that happens.  When it
happens, I'll have to remove the docs in Debian, and will only add them back if
someone forks the documentation (I don't have the motivation to do this myself,
but maybe someone else will).  This doesn't preclude that someone else adds them
to the non-free repository, but again I don't have the motivation to do this
myself.

Please note that I don't necessarily agree with this policy;  in fact I think
both sides have been overzealous on this, but it is nevertheless the policy that
I have to abide to.

If you think we can avoid this situation by providing documentation as part
of a non-GNU package (e.g. grub-doc), or just put it in the wiki, I'd welcome
that.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


