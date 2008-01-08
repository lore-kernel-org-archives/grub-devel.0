Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JCFSI-0002UY-B2
	for mharc-grub-devel@gnu.org; Tue, 08 Jan 2008 09:29:26 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JCFSF-0002S2-Tn
	for grub-devel@gnu.org; Tue, 08 Jan 2008 09:29:23 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JCFSF-0002Qo-6s
	for grub-devel@gnu.org; Tue, 08 Jan 2008 09:29:23 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JCFSF-0002Qc-3T
	for grub-devel@gnu.org; Tue, 08 Jan 2008 09:29:23 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JCFSE-0005fL-QM
	for grub-devel@gnu.org; Tue, 08 Jan 2008 09:29:23 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JCFSD-00022k-Gc
	for grub-devel@gnu.org; Tue, 08 Jan 2008 15:29:21 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JCFQe-0008HW-9o
	for grub-devel@gnu.org; Tue, 08 Jan 2008 15:27:44 +0100
Date: Tue, 8 Jan 2008 15:27:44 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080108142744.GB31373@thorin>
References: <1199736618.7025.9.camel@localhost.localdomain>
	<20080107220751.GB23660@thorin>
	<1199745077.7025.38.camel@localhost.localdomain>
	<20080108092431.GB4044@thorin>
	<1199787703.7671.18.camel@localhost.localdomain>
	<20080108121314.GC4270@thorin>
	<1199797210.7601.3.camel@localhost.localdomain>
	<ca0f59980801080506q4ee27717vbd44ecc23dbe7227@mail.gmail.com>
	<20080108131433.GB12216@thorin>
	<ca0f59980801080518r4836d7fahee1d610726a323a4@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ca0f59980801080518r4836d7fahee1d610726a323a4@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: LVM on debian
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
X-List-Received-Date: Tue, 08 Jan 2008 14:29:24 -0000

On Tue, Jan 08, 2008 at 09:18:47PM +0800, Bean wrote:
> On Jan 8, 2008 9:14 PM, Robert Millan <rmh@aybabtu.com> wrote:
> >
> > On Tue, Jan 08, 2008 at 09:06:41PM +0800, Bean wrote:
> > > On Jan 8, 2008 9:00 PM, Martin Braure de Calignon <braurede@free.fr> wrote:
> > > >
> > > > On mar, 2008-01-08 at 13:13 +0100, Robert Millan wrote:
> > > > > Ok, so you have fonts.  What are the color settings?  (run "set" and check
> > > > > for menu_color_* variables)
> > > > set gives the following output :
> > > > ?=1
> > >
> > > Here is the problem ! Some command return error code, then the script
> > > is not parsed correctly. this problem can be fixed by my parser patch.
> >
> > Ugh.. I forgot about that one.  Will you check it in soon?
> 
> should i wait for macro to check it first ?

I don't know.  You can try mailing him directly.

Anyway, if you did something wrong we can always revert it.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


